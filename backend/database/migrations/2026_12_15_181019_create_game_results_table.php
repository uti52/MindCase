<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('game_results', function (Blueprint $table) {
            $table->id();

            $table->foreignId('user_id')
                ->constrained('users')
                ->cascadeOnDelete();

            $table->uuid('attempt_id');

            $table->string('case_id');
            $table->string('case_title');
            $table->string('difficulty');

            $table->unsignedInteger('score')->default(0);
            $table->boolean('is_correct')->default(false);

            $table->string('suspect')->nullable();
            $table->string('motif')->nullable();

            $table->json('evidence')->nullable();

            $table->enum('game_mode', [
                'solo',
                'team'
            ])->default('solo');

            $table->timestamp('completed_at');

            $table->timestamps();

            $table->unique(['user_id', 'attempt_id']);
            $table->index(['user_id', 'case_id']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('game_results');
    }
};