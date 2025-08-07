@extends('layouts.user')
@section('content')
<div class="max-w-4xl mx-auto p-6 bg-white rounded-xl shadow-md">
    <h2 class="text-2xl font-bold mb-4">Your Carbon Activities</h2>
    <table class="w-full border">
        <thead class="bg-gray-200">
            <tr>
                <th class="px-4 py-2">Activity</th>
                <th class="px-4 py-2">Amount</th>
                <th class="px-4 py-2">Credits</th>
                <th class="px-4 py-2">Date</th>
            </tr>
        </thead>
        <tbody>
        @foreach ($activities as $act)
            <tr class="text-center border-t">
                <td class="px-4 py-2">{{ ucfirst(str_replace('_', ' ', $act->activity_type)) }}</td>
                <td class="px-4 py-2">{{ $act->quantity }} {{ $act->unit }}</td>
                <td class="px-4 py-2">{{ number_format($act->carbon_credits, 2) }}</td>
                <td class="px-4 py-2">{{ \Carbon\Carbon::parse($act->created_at)->toDateString() }}</td>
            </tr>
        @endforeach
        </tbody>
    </table>
</div>
@endsection
