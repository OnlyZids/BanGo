<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use App\Models\Mechanic;

class MechanicSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        // Mekanik 1
        Mechanic::create([
            'name' => 'Ahmad Saputra',
            'phone' => '+6281234567890',
            'rating' => 4.8,
            'reviews_count' => 234,
            'plate_number' => 'B 1234 XYZ',
            'latitude' => -8.1565,
            'longitude' => 113.7210,
            'is_available' => true,
        ]);

        // Mekanik 2
        Mechanic::create([
            'name' => 'Budi Santoso',
            'phone' => '+6289876543210',
            'rating' => 4.9,
            'reviews_count' => 156,
            'plate_number' => 'P 9999 ABC',
            'latitude' => -8.1605,
            'longitude' => 113.7200,
            'is_available' => true,
        ]);

        // Mekanik 3
        Mechanic::create([
            'name' => 'Cak Nono',
            'phone' => '+628111222333',
            'rating' => 4.7,
            'reviews_count' => 89,
            'plate_number' => 'P 1234 ZZ',
            'latitude' => -8.1625,
            'longitude' =>113.7245,
            'is_available' => true,
        ]);

         // Mekanik 4
         Mechanic::create([
            'name' => 'Aji Prasetyo',
            'phone' => '+628444555666',
            'rating' => 4.6,
            'reviews_count' => 45,
            'plate_number' => 'B 5678 XYZ',
            'latitude' => -8.1645,
            'longitude' => 113.7250,
            'is_available' => true,
        ]);
    }
}
