<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class CarbonActivity extends Model
{
    use HasFactory;

    protected $fillable = [
        'activity_type',
        'quantity',
        'unit',
        'carbon_credits',
    ];
}
