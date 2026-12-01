<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class AdminSeeder extends Seeder
{
    public function run(): void
    {
        User::firstOrCreate(
            ['email' => 'saber@admin.com'], // بيتأكد إن الإيميل مش موجود قبل ما يضيفه
            [
                'name' => 'Saber Mohamed',
                'password' => Hash::make('saber123'), // غير الباسورد للي يناسبك
                'role' => 'admin',
            ]
        );
    }
}