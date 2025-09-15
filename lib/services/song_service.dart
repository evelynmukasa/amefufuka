import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/song.dart';

class SongService {
  Future<List<Song>> loadSongs() async {
    final String response = await rootBundle.loadString('assets/data/songs.json');
    final data = json.decode(response) as List;
    return data
        .where((song) => song != null)  // Filter out null entries
        .map((song) => Song.fromJson(song as Map<String, dynamic>, null))
        .toList();
  }

  // Method to load lyrics from TXT files
  Future<String> loadLyrics(String txtPath) async {
    try {
      return await rootBundle.loadString(txtPath);
    } catch (e) {
      return 'Lyrics not available for this song.';
    }
  }
}