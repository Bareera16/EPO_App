<?php

namespace App\Http\Controllers;

use App\Models\BuyRequest;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;

class BuyRequestController extends Controller
{
    public function store(Request $request): JsonResponse
    {
        $validated = $request->validate([
            'name' => ['required','string','max:255'],
            'email' => ['required','email','max:255'],
            'phone' => ['required','string','max:50'],
            'credits' => ['required','integer','min:1'],
            'organization' => ['nullable','string','max:255'],
            'reason' => ['required','string'],
        ]);

        $buyRequest = BuyRequest::create($validated);

        return response()->json([
            'message' => 'Buy request created successfully',
            'data' => $buyRequest,
        ], 201);
    }
}