<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Http;

class AiQuizController extends Controller
{
    public function extractFromImage(Request $request)
    {
        // 1. استقبال وفحص الصورة (بديل Multer في Laravel)
        $request->validate([
            'image' => 'required|image|mimes:jpeg,png,jpg,webp|max:5120', // بحد أقصى 5 ميجا
        ]);

        $apiKey = config('services.gemini.api_key');

        if (! $apiKey) {
            return response()->json([
                'message' => 'Gemini API key is not configured on the server.',
            ], 500);
        }

        // 2. قراءة الصورة وتحويلها إلى Base64 لإرسالها لـ Gemini
        $image = $request->file('image');
        $mimeType = $image->getMimeType();
        $base64Image = base64_encode(file_get_contents($image->getRealPath()));

        // 3. صياغة الأمر (Prompt) للذكاء الاصطناعي
        $prompt = "Analyze this exam/quiz image carefully. Extract all multiple-choice questions and their options exactly as written (whether in Arabic or English). Solve each question automatically and mark the single correct option with is_correct: true (and all other options as false). If a question has fewer or more than 4 options, extract them accurately.";

        // 4. إرسال الطلب إلى Gemini API مع إجباره على إرجاع JSON منظم (Structured Output)
        $url = "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key={$apiKey}";

        $response = Http::timeout(60)->post($url, [
            'contents' => [
                [
                    'parts' => [
                        ['text' => $prompt],
                        [
                            'inline_data' => [
                                'mime_type' => $mimeType,
                                'data' => $base64Image,
                            ],
                        ],
                    ],
                ],
            ],
            'generationConfig' => [
                'responseMimeType' => 'application/json',
                'responseSchema' => [
                    'type' => 'OBJECT',
                    'properties' => [
                        'questions' => [
                            'type' => 'ARRAY',
                            'items' => [
                                'type' => 'OBJECT',
                                'properties' => [
                                    'question_text' => ['type' => 'STRING'],
                                    'options' => [
                                        'type' => 'ARRAY',
                                        'items' => [
                                            'type' => 'OBJECT',
                                            'properties' => [
                                                'option_text' => ['type' => 'STRING'],
                                                'is_correct' => ['type' => 'BOOLEAN'],
                                            ],
                                            'required' => ['option_text', 'is_correct'],
                                        ],
                                    ],
                                ],
                                'required' => ['question_text', 'options'],
                            ],
                        ],
                    ],
                    'required' => ['questions'],
                ],
            ],
        ]);

        // 5. التعامل مع أخطاء الاتصال بـ Gemini
        if ($response->failed()) {
            return response()->json([
                'message' => 'Failed to process image with Gemini AI.',
                'error' => $response->json('error.message') ?? $response->body(),
            ], 502);
        }

        // 6. استخراج الـ JSON النظيف وإرجاعه للدكتور للمراجعة قبل الحفظ
        $rawText = $response->json('candidates.0.content.parts.0.text');
        $parsedData = json_decode($rawText, true);

        if (! $parsedData || ! isset($parsedData['questions'])) {
            return response()->json([
                'message' => 'Could not extract structured questions from the image.',
            ], 422);
        }

        return response()->json([
            'message' => 'Questions extracted and solved successfully. Please review before saving.',
            'data' => $parsedData['questions'],
        ], 200);
    }
}