<?php

namespace App\Http\Controllers;

use App\Models\Song;
use App\Models\Comment;
use Illuminate\Http\Request;

class SongController extends Controller
{
    // Public APIs
    public function index() { return Song::all(); }
    public function show($id) { return Song::findOrFail($id); }
    public function byArtist($artist) { return Song::where('artist', $artist)->get(); }
    public function byGenre($genre) { return Song::where('genre', $genre)->get(); }
    public function byTitle($title) { return Song::where('title', $title)->get(); }
    public function addComment(Request $request, $id) {
        $song = Song::findOrFail($id);
        $data = $request->validate(['comment' => 'required|string']);
        $comment = new Comment($data);
        $song->comments()->save($comment);
        return $comment;
    }

    // Protected APIs (require Sanctum token)
    public function store(Request $request) {
        $data = $request->validate([
            'title' => 'required|string',
            'artist' => 'required|string',
            'genre' => 'required|string',
            'file' => 'nullable|file'
        ]);

        if ($request->hasFile('file')) {
            $data['filename'] = $request->file('file')->store('uploads', 'public');
        }

        return Song::create($data);
    }

    public function update(Request $request, $id) {
        $song = Song::findOrFail($id);
        $data = $request->only(['title', 'artist', 'genre']);
        $song->update($data);
        return $song;
    }

    public function destroy($id) {
        $song = Song::findOrFail($id);
        $song->delete();
        return response()->json(['message' => 'Song deleted']);
    }
}
