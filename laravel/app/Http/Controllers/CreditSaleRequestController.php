<?php

namespace App\Http\Controllers;

use App\Models\CreditSaleRequest;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Illuminate\Support\Facades\Storage;

class CreditSaleRequestController extends Controller
{
    public function store(Request $request): JsonResponse
    {
        $validated = $request->validate([
            'activity_type' => ['required','string','max:255'],
            'quantity' => ['required','numeric','min:0.0001'],
            'unit' => ['required','string','max:50'],
            'calculated_credits' => ['required','numeric','min:0'],
            'credits_to_sell' => ['required','numeric','min:0.0001'],
            'contact_details' => ['required','string'],
            'bank_details' => ['required','string'],
            'verification_image' => ['required','file','image','max:5120'],
        ]);

        $path = null;
        if ($request->hasFile('verification_image')) {
            $path = $request->file('verification_image')->store('verification_images', 'public');
        }

        $data = array_merge($validated, [
            'verification_image_path' => $path,
        ]);

        unset($data['verification_image']);

        $saleRequest = CreditSaleRequest::create($data);

        return response()->json([
            'message' => 'Credit sale request created successfully',
            'data' => $saleRequest,
        ], 201);
    }
}