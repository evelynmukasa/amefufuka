import 'package:amefufuka/screens/home_screen.dart';
import 'package:flutter/material.dart';



class MainScreen extends StatefulWidget{
  const MainScreen({super.key});
  @override
  State<StatefulWidget> createState ()=> _MainScreenState();
}

class _MainScreenState extends State<MainScreen>{
  int _selectedIndex = 0;//index of the atual page 

  // list of pages 

  final List<Widget> _pages =[
    const HomeTab(),
    Center(child: Text("Favorites Page" , style : TextStyle (fontSize :22 ))),
    Center(child: Text("Contents  Page " , style : TextStyle (fontSize :22 ))),
    Center(child: Text("Settings Page " , style : TextStyle (fontSize :22 ))),
  ];
  // Onclick fonction 
  void _onItemTapped (int index){
    setState(() {
      _selectedIndex=index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Search'),),
      body: IndexedStack(
          index: _selectedIndex,
          children:_pages,
        ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        onTap: _onItemTapped,
          items: const[
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label:"Home"
              ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite),
              label:"Favorites"
              ),
            BottomNavigationBarItem(
              icon: Icon(Icons.menu_book),
              label:"Contents"
              ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label:"Settings"
              )
            ]     
          ),
      );
  }

}