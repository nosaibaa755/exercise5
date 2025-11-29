import 'package:flutter/material.dart';

class Searchpage extends StatelessWidget {

  final list item1 = list('Home', 'This is a description for home.', Icons.home);
  final list item2 = list('Star', 'This is a description for star.', Icons.star);
  final list item3 = list('Setting', 'This is a description for setting.', Icons.settings);
  final list item4 = list('Person', 'This is a description for person data.', Icons.person);

  @override
  Widget build(BuildContext context) {
    return ListView(
        children: [
          ListTile(
            leading: Icon(item1.icon,color: Colors.teal[800],),
            title: Text(item1.title,style: TextStyle(color: Colors.teal[900],)),
            subtitle: Text(item1.subtitle,style: TextStyle(color: Colors.teal[800],)),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ListViewpage(item: item1),
                ),
              );
            },
          ),
          ListTile(
            leading: Icon(item2.icon ,color: Colors.teal[800],),
            title: Text(item2.title,style: TextStyle(color: Colors.teal[900],)),
            subtitle: Text(item2.subtitle,style: TextStyle(color: Colors.teal[800],)),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ListViewpage(item: item2),
                ),
              );
            },
          ),
          ListTile(
            leading: Icon(item3.icon, color: Colors.teal[800],),
            title: Text(item3.title,style: TextStyle(color: Colors.teal[900],)),
            subtitle: Text(item3.subtitle,style: TextStyle(color: Colors.teal[800],)),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ListViewpage(item: item3),
                ),
              );
            },
          ),
          ListTile(
            leading: Icon(item4.icon, color: Colors.teal[800],),
            title: Text(item4.title,style: TextStyle(color: Colors.teal[900],)),
            subtitle: Text(item4.subtitle,style: TextStyle(color: Colors.teal[800],)),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ListViewpage(item: item4),
                ),
              );
            },
          ),
        ],
      );

  }
}

class list {
  final String title;
  final String subtitle;
  final IconData icon;
  list(this.title,this.subtitle,this.icon);
}

class ListViewpage extends StatelessWidget{
  final list item;
  ListViewpage({required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(item.title),
         backgroundColor: Colors.teal[600],
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(item.icon,size: 80,color: Colors.teal[100],),
            SizedBox(height: 20,),
            Text(
              item.title,
              style: TextStyle(fontSize: 20, fontWeight:FontWeight.bold ,color: Colors.teal[100],),
            ),
            SizedBox(height: 20,),
            Text(
              item.subtitle,
              style: TextStyle(fontSize: 14,color: Colors.teal[100],),
              textAlign: TextAlign.center,
            )
          ],
        ),
      ),
    );
  }
}




