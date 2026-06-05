<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\User;
use Illuminate\Support\Facades\Hash;

class AuthController extends Controller
{
    // =====================================
    // FUNGSI REGISTER
    // =====================================
    public function register(Request $request)
    {
        // 1. Validasi input dari Flutter
        $request->validate([
            'name' => 'required|string',
            'email' => 'required|string|email|unique:users',
            'password' => 'required|string|min:6'
        ]);

        // 2. Simpan user ke database
        $user = User::create([
            'name' => $request->name,
            'email' => $request->email,
            'password' => Hash::make($request->password)
        ]);

        // 3. Buat Token Rahasia
        $token = $user->createToken('bango_auth')->plainTextToken;

        // 4. Kirim balasan ke Flutter (Format JSON)
        return response()->json([
            'status' => 'success',
            'message' => 'Register berhasil bro!',
            'user' => $user,
            'token' => $token
        ], 201);
    }

    // =====================================
    // FUNGSI LOGIN
    // =====================================
    public function login(Request $request)
    {
        // 1. Validasi input
        $request->validate([
            'email' => 'required|string|email',
            'password' => 'required|string'
        ]);

        // 2. Cari user di database
        $user = User::where('email', $request->email)->first();

        // 3. Cek apakah user ada dan passwordnya bener
        if (!$user || !Hash::check($request->password, $user->password)) {
            return response()->json([
                'status' => 'failed',
                'message' => 'Email atau Password salah bro!'
            ], 401);
        }

        // 4. Buat Token baru buat sesi login ini
        $token = $user->createToken('bango_auth')->plainTextToken;

        return response()->json([
            'status' => 'success',
            'message' => 'Login sukses!',
            'user' => $user,
            'token' => $token
        ], 200);
    }
}