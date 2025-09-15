import 'package:flutter/material.dart';
import '../services/song_service.dart';
import '../widgets/lyrics_display.dart';


class SongPage extends StatefulWidget {
  final String songName;
  final String? songLyrics;
  final String? txtPath;
  
  const SongPage({
    Key? key, 
    required this.songName, 
    this.songLyrics,
    this.txtPath,
  }) : super(key: key);

  @override
  State<SongPage> createState() => _SongPageState();
}

class _SongPageState extends State<SongPage> {
  final SongService _songService = SongService();
  String _lyrics = 'Loading...';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadLyrics();
  }

  Future<void> _loadLyrics() async {
    if (widget.txtPath != null) {
      try {
        final lyrics = await _songService.loadLyrics(widget.txtPath!);
        setState(() {
          _lyrics = lyrics;
          _isLoading = false;
        });
      } catch (e) {
        setState(() {
          _lyrics = 'Error loading lyrics: ${e.toString()}';
          _isLoading = false;
        });
      }
    } else {
      setState(() {
        _lyrics = widget.songLyrics ?? 'No lyrics available for this song.';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar( title
       :Text(
          widget.songName,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: LyricsDisplay(
                      lyrics: _lyrics,
                      fontSize: 16.0,
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}