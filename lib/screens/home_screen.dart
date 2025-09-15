import 'package:flutter/material.dart';
import '../widgets/search_bar.dart';
import 'package:amefufuka/widgets/song_item.dart';
import '../models/song.dart';
import '../services/song_service.dart';

class HomeTab extends StatefulWidget{
  const HomeTab ({super.key});
  @override
  State<StatefulWidget>createState()=>_HomeTabState();
}

class _HomeTabState extends State<HomeTab>{
  final TextEditingController _searchController =TextEditingController();
  List<Song> _songs=[];
  final SongService _songService=SongService();
  String _searchQuery = "";
  @override
  void initState(){
    super.initState();
    _loadSongs();
  }
  Future <void> _loadSongs()async{
    final songs = await _songService.loadSongs();
    setState(() {
      _songs =songs;
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredSongs =_songs
    .where((song)=>
        song.title.toLowerCase().contains(_searchQuery.toLowerCase()))
    .toList();
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: AppSearchBar(
            controller: _searchController,
            onChanged: (value){
              setState(() {
                _searchQuery =value;
              });
            },
            hintText: "Search songs",
          ),
        ),
        _searchQuery.isEmpty
        ?SizedBox.shrink()
        :filteredSongs.isEmpty
        ?Center(child: Text("No result found"))
        :Expanded(
          child: ListView.builder(
            itemCount: filteredSongs.length,
            itemBuilder: (context,index){
              final song = filteredSongs[index];
              return SongItem(
                songNumber: song.number, 
                songName: song.title,
                txtPath: song.txtPath,
              );
            }
          )
        )
      ],
    );
  }
}

