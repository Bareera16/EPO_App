<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class CreditSaleRequest extends Model
{
    use HasFactory;

    protected $fillable = [
        'activity_type',
        'quantity',
        'unit',
        'calculated_credits',
        'credits_to_sell',
        'contact_details',
        'bank_details',
        'verification_image_path',
    ];
}