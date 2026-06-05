<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Order extends Model
{
    protected $fillable = [
        'user_id',
        'vehicle_type',
        'issue_title',
        'total_cost',
        'image',
        'note',
        'payment_method',
        'status'
    ];

    // Relasi balik ke tabel User (1 Order milik 1 User)
    public function user()
    {
        return $this->belongsTo(User::class);
    }
}
