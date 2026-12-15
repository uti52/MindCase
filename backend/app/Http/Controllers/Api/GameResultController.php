<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;

class GameResultController extends Controller
{
    public function index(Request $request)
    {
        $results = $request->user()
            ->gameResults()
            ->latest('completed_at')
            ->orderByDesc('id')
            ->get();

        return response()->json([
            'success' => true,
            'data' => $results->values(),
        ]);
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'attempt_id' => 'required|uuid',
            'case_id' => 'required|string|max:100',
            'case_title' => 'required|string|max:255',
            'difficulty' => 'required|string|max:50',
            'score' => 'required|integer|min:0|max:100',
            'is_correct' => 'required|boolean',
            'suspect' => 'nullable|string|max:255',
            'motif' => 'nullable|string|max:255',
            'evidence' => 'nullable|array',
            'evidence.*' => 'string|max:255',
            'game_mode' => 'required|in:solo,team',
        ]);

        $result = $request->user()
            ->gameResults()
            ->firstOrCreate(
                [
                    'attempt_id' => $validated['attempt_id'],
                ],
                array_merge($validated, [
                    'completed_at' => now(),
                ])
            );

        return response()->json([
            'success' => true,
            'message' => 'Hasil investigasi berhasil disimpan.',
            'data' => $result,
        ], $result->wasRecentlyCreated ? 201 : 200);
    }

    public function show(Request $request, $id)
    {
        $result = $request->user()
            ->gameResults()
            ->findOrFail($id);

        return response()->json([
            'success' => true,
            'data' => $result,
        ]);
    }

    public function statistics(Request $request)
    {
        $user = $request->user();

        $bestScores = $user->gameResults()
            ->selectRaw('case_id, MAX(score) AS best_score')
            ->groupBy('case_id')
            ->pluck('best_score', 'case_id')
            ->map(fn ($score) => (int) $score);

        $solvedIds = $user->gameResults()
            ->where('is_correct', true)
            ->distinct()
            ->pluck('case_id')
            ->values();

        $completedCases = $user->gameResults()
            ->distinct()
            ->count('case_id');

        $totalAttempts = $user->gameResults()
            ->count();

        return response()->json([
            'success' => true,
            'data' => [
                'completed_cases' => (int) $completedCases,
                'solved_cases' => $solvedIds->count(),
                'solved_ids' => $solvedIds,
                'best_scores' => (object) $bestScores->all(),
                'total_score' => (int) $bestScores->sum(),
                'total_attempts' => (int) $totalAttempts,
            ],
        ]);
    }
}