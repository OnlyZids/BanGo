<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Order;
use Midtrans\Config;
use Midtrans\Snap;
use Illuminate\Support\Str;

class OrderController extends Controller
{
    // Fungsi buat Nambah Pesanan (Pas klik Confirm Payment)
    public function store(Request $request)
    {
        $request->validate([
            'vehicle_type' => 'required|string',
            'issue_title' => 'required|string',
            'total_cost' => 'required|integer',
            'payment_method' => 'required|string',
            'image' => 'nullable|image|mimes:jpeg,png,jpg|max:2048', // Validasi file gambar max 2MB
            'note' => 'nullable|string'
        ]);

        // Logika nyimpen gambar
        $imagePath = null;
        if ($request->hasFile('image')) {
            // Gambar bakal disimpen di folder storage/app/public/issues
            $imagePath = $request->file('image')->store('issues', 'public'); 
        }

        // Simpan ke database, ambil ID user dari token Sanctum yang lagi login
        // Statusnya kita buat 'Pending' dulu karena belum dibayar
        $order = Order::create([
            'user_id' => $request->user()->id, 
            'vehicle_type' => $request->vehicle_type,
            'issue_title' => $request->issue_title,
            'image' => $imagePath,
            'note' => $request->note,
            'total_cost' => $request->total_cost,
            'payment_method' => $request->payment_method,
            'status' => 'Pending' 
        ]);

        // ==========================================
        // 🚀 BAGIAN MIDTRANS SNAP API
        // ==========================================
        
        // 1. Setup Konfigurasi Midtrans dari file .env
        Config::$serverKey = env('MIDTRANS_SERVER_KEY');
        Config::$isProduction = env('MIDTRANS_IS_PRODUCTION', false);
        Config::$isSanitized = true;
        Config::$is3ds = true;

        // 2. Siapkan parameter pesanan buat Midtrans
        $params = array(
            'transaction_details' => array(
                // Bikin order_id unik gabungan ID database dan random string biar gak bentrok
                'order_id' => $order->id . '-' . Str::random(5), 
                'gross_amount' => $request->total_cost,
            ),
            'customer_details' => array(
                'first_name' => $request->user()->name, 
                'email' => $request->user()->email,
            ),
        );

        try {
            // 3. Minta Link Pembayaran (Snap Token/URL) ke Midtrans
            $paymentUrl = Snap::createTransaction($params)->redirect_url;
            
            // 4. Kirim URL ini balik ke Flutter
            return response()->json([
                'status' => 'success',
                'message' => 'Pesanan berhasil dibuat, silakan lakukan pembayaran.',
                'payment_url' => $paymentUrl,
                'data' => $order
            ], 201);

        } catch (\Exception $e) {
            return response()->json([
                'status' => 'error',
                'message' => 'Gagal generate link Midtrans: ' . $e->getMessage()
            ], 500);
        }
    }

    // Fungsi buat Narik Data Riwayat (Order History)
    public function index(Request $request)
    {
        // Tarik data pesanan HANYA milik user yang lagi login, urutkan dari yang terbaru
        $orders = Order::where('user_id', $request->user()->id)
                       ->orderBy('created_at', 'desc')
                       ->get();

        return response()->json([
            'status' => 'success',
            'data' => $orders
        ], 200);
    }
}