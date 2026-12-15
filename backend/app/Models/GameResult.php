<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class GameResult extends Model
{
    use HasFactory;

    protected $fillable = [
        'user_id',
        'attempt_id',
        'case_id',
        'case_title',
        'difficulty',
        'score',
        'is_correct',
        'suspect',
        'motif',
        'evidence',
        'game_mode',
        'completed_at',
    ];

    protected $casts = [
        'score' => 'integer',
        'is_correct' => 'boolean',
        'evidence' => 'array',
        'completed_at' => 'datetime',
    ];

    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }
}