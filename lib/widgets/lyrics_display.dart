import 'package:flutter/material.dart';

class LyricsDisplay extends StatelessWidget {
  final String lyrics;
  final double fontSize;

  const LyricsDisplay({
    Key? key,
    required this.lyrics,
    this.fontSize = 16.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: TextStyle(
          fontSize: fontSize,
          height: 1.5,
          fontFamily: 'monospace',
          color: Colors.black,
        ),
        children: _parseChords(lyrics),
      ),
    );
  }

  List<TextSpan> _parseChords(String text) {
    final List<TextSpan> spans = [];
    final lines = text.split('\n');

    for (String line in lines) {
      spans.addAll(_parseLine(line));
      spans.add(const TextSpan(text: '\n'));
    }

    return spans;
  }

  List<TextSpan> _parseLine(String line) {
    final List<TextSpan> spans = [];
    
    // French solfège notation with word boundaries to avoid matching inside words
    // (?<!\w) = negative lookbehind (not preceded by word character)
    // (?!\w) = negative lookahead (not followed by word character)
    final chordPattern = RegExp(r'(?<!\w)(Do|Re|Mi|Fa|Sol|La|Si|do|re|mi|fa|sol|la|si|mi-|la-|re-|sol-|do-|fa-|si-|Do7|Re7|Mi7|Fa7|Sol7|La7|Si7|Dob|Reb|Mib|Fab|Solb|Lab|Sib|dob|reb|mib|fab|solb|lab|sib|M\.|K\.)(?!\w)');
    
    int lastEnd = 0;
    
    for (final match in chordPattern.allMatches(line)) {
      // Add text before chord
      if (match.start > lastEnd) {
        spans.add(TextSpan(
          text: line.substring(lastEnd, match.start),
          style: const TextStyle(color: Colors.black),
        ));
      }
      
      // Add chord with different colors based on type
      Color chordColor;
      if (match.group(0) == 'M.' || match.group(0) == 'K.') {
        chordColor = Colors.blue; // Minister/Congregation markers
      } else {
        chordColor = Colors.red; // Musical chords
      }
      
      spans.add(TextSpan(
        text: match.group(0),
        style: TextStyle(
          color: chordColor,
          fontWeight: FontWeight.bold,
        ),
      ));
      
      lastEnd = match.end;
    }
    
    // Add remaining text
    if (lastEnd < line.length) {
      spans.add(TextSpan(
        text: line.substring(lastEnd),
        style: const TextStyle(color: Colors.black),
      ));
    }
    
    return spans;
  }
}
