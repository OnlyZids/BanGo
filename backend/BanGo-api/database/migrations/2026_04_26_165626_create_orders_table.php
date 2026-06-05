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
        Schema::create('orders', function (Blueprint $table) {
            $table->id();
            // user_id ini buat nyambungin pesanan ke user yang lagi login
            $table->foreignId('user_id')->constrained()->onDelete('cascade');
            $table->string('vehicle_type'); // Motor / Mobil
            $table->string('issue_title'); // Bocor Halus, dll
            $table->string('image')->nullable(); 
            $table->text('note')->nullable();
            $table->integer('total_cost'); // Total Harga
            $table->string('payment_method'); // Cash, QRIS, E-Wallet
            $table->string('status')->default('Completed'); // Sesuai desain UI kamu
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('orders');
    }
};
