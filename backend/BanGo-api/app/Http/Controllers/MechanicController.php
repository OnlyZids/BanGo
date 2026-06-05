<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Mechanic;

class MechanicController extends Controller
{
    public function findRandom()
    {
        // Ngundi 1 mekanik secara acak yang statusnya lagi is_available = true
        $mechanic = Mechanic::where('is_available', true)->inRandomOrder()->first();

        if ($mechanic) {
            return response()->json([
                'status' => 'success',
                'data' => $mechanic
            ], 200);
        }

        // Kalau kebetulan mekanik lagi sibuk semua
        return response()->json([
            'status' => 'error',
            'message' => 'Semua mekanik sedang sibuk, coba lagi nanti.'
        ], 404);
    }
}