<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('mechanics', function (Blueprint $table) {
            $table->id();
            $table->string('name'); // Nama mekanik
            $table->string('phone'); // No HP (buat fitur Call/WA)
            $table->double('rating')->default(5.0); // Bintang rating
            $table->integer('reviews_count')->default(0); // Jumlah ulasan
            $table->string('plate_number'); // Plat nomor kendaraan
            $table->double('latitude')->nullable(); // Kordinat lokasi mekanik
            $table->double('longitude')->nullable(); 
            $table->boolean('is_available')->default(true); // Lagi sibuk atau nganggur?
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('mechanics');
    }
};
