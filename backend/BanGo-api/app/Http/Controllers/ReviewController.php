<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Review;

class ReviewController extends Controller
{
    public function store(Request $request)
    {
        $request->validate([
            'mechanic_name' => 'required|string',
            'rating' => 'required|integer|min:1|max:5',
            'feedback' => 'nullable|string'
        ]);

        $review = Review::create([
            'user_id' => $request->user()->id,
            'mechanic_name' => $request->mechanic_name,
            'rating' => $request->rating,
            'feedback' => $request->feedback,
        ]);

        return response()->json([
            'status' => 'success',
            'message' => 'Review berhasil disimpan!',
            'data' => $review
        ], 201);
    }
}