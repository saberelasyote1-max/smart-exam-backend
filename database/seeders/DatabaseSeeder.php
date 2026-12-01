<?php

namespace Database\Seeders;

use App\Models\Department;
use App\Models\Option;
use App\Models\Question;
use App\Models\Subject;
use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        $cs = Department::firstOrCreate(
            ['name' => 'Computer Science'],
            ['code' => 'CS']
        );

        // حساب دكتور / أدمن
        User::firstOrCreate(
            ['email' => 'admin@exam.com'],
            [
                'name' => 'Dr. Ahmed',
                'password' => Hash::make('123456'),
                'role' => 'admin',
            ]
        );

        // حساب طالب
        User::firstOrCreate(
            ['email' => 'saber@exam.com'],
            [
                'name' => 'Saber Mohamed',
                'password' => Hash::make('123456'),
                'role' => 'student',
                'department_id' => $cs->id,
                'level' => 3,
            ]
        );

        // مادة امتحان تجريبية (3 أسئلة عشوائية من أصل 5 في البنك)
        $subject = Subject::firstOrCreate(
            [
                'name' => 'Web Programming',
                'department_id' => $cs->id,
                'level' => 3,
            ],
            [
                'duration_minutes' => 30,
                'exam_questions_count' => 3,
            ]
        );

        if ($subject->questions()->count() === 0) {
            $questionsData = [
                [
                    'text' => 'What does HTTP stand for?',
                    'options' => [
                        ['text' => 'HyperText Transfer Protocol', 'is_correct' => true],
                        ['text' => 'HighText Transfer Process', 'is_correct' => false],
                        ['text' => 'HyperText Transmission Program', 'is_correct' => false],
                        ['text' => 'Hyper Transfer Text Protocol', 'is_correct' => false],
                    ],
                ],
                [
                    'text' => 'Which HTTP status code represents Unauthorized?',
                    'options' => [
                        ['text' => '401', 'is_correct' => true],
                        ['text' => '200', 'is_correct' => false],
                        ['text' => '404', 'is_correct' => false],
                        ['text' => '500', 'is_correct' => false],
                    ],
                ],
                [
                    'text' => 'Which Laravel command creates a new controller?',
                    'options' => [
                        ['text' => 'php artisan make:controller', 'is_correct' => true],
                        ['text' => 'php artisan new:controller', 'is_correct' => false],
                        ['text' => 'php artisan create:controller', 'is_correct' => false],
                        ['text' => 'php artisan generate:controller', 'is_correct' => false],
                    ],
                ],
                [
                    'text' => 'Which SQL keyword is used to sort results?',
                    'options' => [
                        ['text' => 'ORDER BY', 'is_correct' => true],
                        ['text' => 'SORT BY', 'is_correct' => false],
                        ['text' => 'GROUP BY', 'is_correct' => false],
                        ['text' => 'ALIGN BY', 'is_correct' => false],
                    ],
                ],
                [
                    'text' => 'What is the default port for MySQL?',
                    'options' => [
                        ['text' => '3306', 'is_correct' => true],
                        ['text' => '8080', 'is_correct' => false],
                        ['text' => '5432', 'is_correct' => false],
                        ['text' => '27017', 'is_correct' => false],
                    ],
                ],
            ];

            foreach ($questionsData as $qData) {
                $question = Question::create([
                    'subject_id' => $subject->id,
                    'question_text' => $qData['text'],
                    'difficulty' => 'medium',
                ]);

                foreach ($qData['options'] as $opt) {
                    Option::create([
                        'question_id' => $question->id,
                        'text' => $opt['text'],
                        'is_correct' => $opt['is_correct'],
                    ]);
                }
            }
        }
    }
}