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

        $payload = [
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
        ];

        // 4. إرسال الطلب مع إجبار Guzzle على IPv4 لتجنب تعليق الشبكة على ويندوز
        //$models = ['gemini-4-hydrogen', 'gemini-3.8-flash-lite', 'gemini-3.8-flash'];
        $models = ['gemini-3.5-flash-lite'];
        $successfulResponse = null;
        $details = [];

        foreach ($models as $model) {
            $url = "https://generativelanguage.googleapis.com/v1beta/models/{$model}:generateContent?key={$apiKey}";

            try {
                $response = Http::withOptions([
                    'force_ip_resolve' => 'v4',
                ])
                ->connectTimeout(10)
                ->timeout(30)
                ->post($url, $payload);

                if ($response->successful()) {
                    $successfulResponse = $response;
                    break;
                }

                $details[$model] = [
                    'status' => $response->status(),
                    'error' => $response->json('error.message') ?? $response->body(),
                ];
            } catch (\Exception $e) {
                $details[$model] = [
                    'exception' => $e->getMessage(),
                ];
            }
        }

        if (! $successfulResponse) {
            return response()->json([
                'message' => 'Failed to process image with Gemini AI.',
                'details' => $details,
            ], 502);
        }

        $rawText = $successfulResponse->json('candidates.0.content.parts.0.text');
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