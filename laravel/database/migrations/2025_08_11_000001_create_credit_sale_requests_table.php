<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('credit_sale_requests', function (Blueprint $table) {
            $table->id();
            $table->string('activity_type');
            $table->double('quantity');
            $table->string('unit', 50);
            $table->double('calculated_credits')->default(0);
            $table->double('credits_to_sell');
            $table->text('contact_details');
            $table->text('bank_details');
            $table->string('verification_image_path')->nullable();
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('credit_sale_requests');
    }
};