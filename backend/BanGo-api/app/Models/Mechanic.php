<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Mechanic extends Model
{
    use HasFactory;

    protected $fillable = [
        'name', 'phone', 'rating', 'reviews_count', 
        'plate_number', 'latitude', 'longitude', 'is_available'
    ];
}