import 'package:flutter/material.dart';
import '../screens/song_page.dart';

class SongItem extends StatelessWidget {
  final int songNumber;
  final String songName;
  final String? songLyrics;
  final String? txtPath;

  const SongItem({
    Key? key,
    required this.songNumber,
    required this.songName,
    this.songLyrics,
    this.txtPath,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context)=>SongPage(
                songName: songName, 
                songLyrics: songLyrics,
                txtPath: txtPath,
              ),
            )
          );
        },
      child: Container(
        padding: EdgeInsets.symmetric(vertical:12,horizontal:16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("$songNumber",style: TextStyle(fontSize: 16 , color: Colors.red)),
            SizedBox(width: 16),
            Expanded(
              child: Text(songName,style: TextStyle(fontSize: 16)),
              ),
              Icon(Icons.navigate_next)
          ],
        ),
      ),
    );
  }
}