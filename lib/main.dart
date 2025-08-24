import 'package:flutter/material.dart';

void main() {
  runApp(SnapChatUI());
}

class SnapChatUI extends StatefulWidget {
  @override
  _SnapChatUI createState() => _SnapChatUI();
}

class _SnapChatUI extends State<SnapChatUI> {
  int _selectedIndex = 1; // Chat tab

  final List<Map<String, dynamic>> chats = [
    {"name": "Noodi", "time": "44m", "snap": false, "image": "images/rrr.jpg"},
    {"name": "Ruba", "time": "1h", "snap": false, "image": "images/sc.jpg"},
    {"name": "Abood", "time": "5h", "snap": false, "image": "images/sc.jpg"},
    {"name": "خلود", "time": "2h", "snap": true, "image": "images/see.jpg"},
    {"name": "weam", "time": "4h", "snap": false, "image": "images/ye.jpg"},
    {"name": "RETAL", "time": "5h", "snap": true, "image": "images/ret.jpg"},
    {"name": "رهف", "time": "3d", "snap": true, "image": "images/sna.jpg"},
    {"name": "T E M A", "time": "7h", "snap": false, "image": "images/get.jpg"},
    {"name": "noodi", "time": "7h", "snap": true, "image": "images/rrr.jpg"},
    {"name": "Wed♡", "time": "8h", "snap": true, "image": "images/rrr.jpg"},
    {"name": "Raghad", "time": "12h", "snap": false, "image": "images/rrr.jpg"},
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DefaultTabController(
        length: 6,
        child: Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(
            backgroundColor: Colors.black,
            centerTitle: true,
            title: Text("Chat", style: TextStyle(color: Colors.white)),
            leading: IconButton(
              icon: Icon(Icons.search, color: Colors.white),
              onPressed: () {},
            ),
            actions: [
              IconButton(
                icon: Icon(Icons.person_add, color: Colors.white),
                onPressed: () {},
              ),
              IconButton(
                icon: Icon(Icons.more_vert, color: Colors.white),
                onPressed: () {},
              ),
            ],
            bottom: TabBar(
              isScrollable: true,
              indicatorColor: Colors.grey,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.grey,
              tabs: [
                Tab(text: "All"),
                Tab(text: "Unread"),
                Tab(text: "Stories"),
                Tab(text: "Calls"),
                Tab(text: "Groups"),
                Tab(text: "Unreplied"),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              _chatList(),
              _chatList(),
              Center(child: Text("Stories", style: TextStyle(color: Colors.white))),
              Center(child: Text("Calls", style: TextStyle(color: Colors.white))),
              Center(child: Text("Groups", style: TextStyle(color: Colors.white))),
              Center(child: Text("Unreplied", style: TextStyle(color: Colors.white))),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {},
            backgroundColor: Colors.blue[700],
            child: Icon(Icons.edit, color: Colors.white),
          ),
          bottomNavigationBar: BottomNavigationBar(
            backgroundColor: Colors.black,
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.white,
            currentIndex: _selectedIndex,
            type: BottomNavigationBarType.fixed,
            onTap: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
            items: [
              BottomNavigationBarItem(icon: Icon(Icons.map), label: "Map"),
              BottomNavigationBarItem(icon: Icon(Icons.chat_bubble), label: "Chat"),
              BottomNavigationBarItem(icon: Icon(Icons.camera_alt), label: "Camera"),
              BottomNavigationBarItem(icon: Icon(Icons.group), label: "Friends"),
              BottomNavigationBarItem(icon: Icon(Icons.play_circle), label: "Spotlight"),
            ],
          ),
        ),
      ),
    );
  }

  Widget _chatList() {
    return ListView.builder(
      itemCount: chats.length,
      itemBuilder: (context, index) {
        final chat = chats[index];
        return ListTile(
          leading: CircleAvatar(
            backgroundImage: AssetImage(chat["image"]),
            radius: 25,
          ),
          title: Text(
            chat["name"],
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          subtitle: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: chat["snap"]
                      ? "New Snap" : "Received",
                  style: TextStyle( color: chat["snap"]
                        ? Colors.red  // لون New Snap
                        : Colors.purple,  // لون Received
                    fontSize: 13,
                  ),
                ),
                TextSpan(
                  text: " • ${chat["time"]}",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),


          trailing: chat["snap"]
              ? Stack(
            alignment: Alignment.topRight,
            children: [
              Icon(Icons.camera_alt, color: Colors.white70),
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          )
              : Icon(Icons.chat_bubble_outline, color: Colors.white70),
        );
      },
    );
  }
}
