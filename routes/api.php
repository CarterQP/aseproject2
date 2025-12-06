<?php
use App\Http\Controllers\SongController;
use Illuminate\Support\Facades\Route;

// Public routes
Route::get('songs', [SongController::class, 'index']);
Route::get('songs/{id}', [SongController::class, 'show']);
Route::get('songs/artist/{artist}', [SongController::class, 'byArtist']);
Route::get('songs/genre/{genre}', [SongController::class, 'byGenre']);
Route::get('songs/title/{title}', [SongController::class, 'byTitle']);
Route::post('songs/{id}/comment', [SongController::class, 'addComment']);

// Protected routes using Sanctum
Route::middleware('auth:sanctum')->group(function () {
    Route::post('songs', [SongController::class, 'store']);
    Route::put('songs/{id}', [SongController::class, 'update']);
    Route::delete('songs/{id}', [SongController::class, 'destroy']);
});
