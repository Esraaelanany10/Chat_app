    import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ChatScreen(),
    );
  }
}

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  final List<String> filters = const [
    "All",
    "Unread",
    "Groups",
    "Friends",
    "College",
    "Family",
    "Community"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("WhatsApp"),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
        actions: [

          // 🔍 
          IconButton(
            onPressed: () {
            },
            icon: const Icon(Icons.search),
          ),

          // ⋮ (Menu)
          PopupMenuButton<String>(
            onSelected: (value) {
          },
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: "New Group",
              child: Text("New Group"),
            ),
            const PopupMenuItem(
              value: "Settings",
              child: Text("Settings"),
            ),
            const PopupMenuItem(
              value: "Logout",
            child: Text("Logout"),
            ),
          ],
        ),
      ],
    ),
      body: Column(
        children: [

          /// Filters
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: filters.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 8),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16),
                  decoration: BoxDecoration(
                    color: index == 0
                        ? Colors.blue
                        : Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    filters[index],
                    style: TextStyle(
                      color: index == 0
                          ? Colors.white
                          : Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              },
            ),
          ),

          /// Chat List
          Expanded(
            child: ListView.builder(
              itemCount: 15,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: SizedBox(
                    width: 50, 
                    height: 50, 
                    child: ClipOval(
                      child: Image.asset(
                        "assets/Images/Image1.png",
                        fit: BoxFit.cover, 
                      ),
                     ),
                    ),
      
                    title: const Text(
                      "Sou Burcu",
                      style: TextStyle(
                          fontWeight: FontWeight.bold),
                    ),
                    subtitle: const Text(
                      "Hello, how are you?",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: Column(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: const [
                        Text(
                          "2:30 PM",
                          style: TextStyle(
                              fontSize: 12),
                        ),
                      ],
                    ),
                  );
               },
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
          },
          backgroundColor: Colors.blue,
          child: const Icon(
            Icons.message,
            color: Colors.white,
          ),
        ),
      );
    }
  }
