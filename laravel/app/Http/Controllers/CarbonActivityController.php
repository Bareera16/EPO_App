<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\CarbonActivity;

class CarbonActivityController extends Controller
{
    public function index()
    {
        $activities = CarbonActivity::latest()->paginate(20);
        return view('carbon_activities.index', compact('activities'));
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'activity_type' => 'required|string|max:255',
            'quantity' => 'required|numeric|min:0',
            'unit' => 'required|string|max:50',
            'carbon_credits' => 'required|numeric|min:0',
        ]);

        $activity = CarbonActivity::create($validated);

        return response()->json(['data' => $activity], 201);
    }
}
