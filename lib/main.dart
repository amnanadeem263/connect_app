import 'package:flutter/material.dart';

void main() {
  runApp(const WhatsAppUI());
}

class WhatsAppUI extends StatelessWidget {
  const WhatsAppUI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "WhatsApp Clone",
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        primaryColor: const Color(0xFF128C7E),
        scaffoldBackgroundColor: Colors.black,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          elevation: 0,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

// ------------------------- HOME SCREEN -------------------------
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 3; // Default "Chats"

  final List<Widget> _pages = [
    const UpdatesScreen(),
    const CallsScreen(),
    const CommunitiesScreen(),
    const ChatsTab(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [

          BottomNavigationBarItem(icon: Icon(Icons.update), label: "Updates"),
          BottomNavigationBarItem(icon: Icon(Icons.call), label: "Calls"),
          BottomNavigationBarItem(
            icon: Icon(Icons.group),
            label: "Communities",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Chats"),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
      ),

    );
  }
}

// ------------------------- CHATS TAB -------------------------
class ChatsTab extends StatefulWidget {
  const ChatsTab({super.key});

  @override
  State<ChatsTab> createState() => _ChatsTabState();
}

class _ChatsTabState extends State<ChatsTab> {
  List<Map<String, String>> contacts = [];
  List<Map<String, String>> filteredContacts = [];

  @override
  void initState() {
    super.initState();
    // Example contacts
    contacts = List.generate(
      15,
          (index) => {
        "name": "Contact ${index + 1}",
        "profile": "https://randomuser.me/api/portraits/women/${index + 1}.jpg",
      },
    );
    filteredContacts = contacts; // initially show all
  }

  void _filterContacts(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredContacts = contacts;
      } else {
        filteredContacts = contacts
            .where((c) =>
            c["name"]!.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Chats",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.camera_alt_outlined),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.add_circle_outline),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // 🔍 Search Bar
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              style: const TextStyle(color: Colors.white),
              onChanged: _filterContacts, // 🔹 filter contacts as you type
              decoration: InputDecoration(
                hintText: "Search contacts",
                hintStyle: const TextStyle(color: Colors.grey),
                filled: true,
                fillColor: Colors.grey[900],
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // 📌 Filter Tabs
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildFilterChip("All", true),
                _buildFilterChip("Unread", false),
                _buildFilterChip("Favorites", false),
                _buildFilterChip("Groups", false),
              ],
            ),
          ),

          const Divider(height: 1, color: Colors.grey),

          // 💬 Filtered Chats List
          Expanded(
            child: ListView.builder(
              itemCount: filteredContacts.length,
              itemBuilder: (context, index) {
                String contactName = filteredContacts[index]["name"]!;
                String profileUrl = filteredContacts[index]["profile"]!;

                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(profileUrl),
                  ),
                  title: Text(
                    contactName,
                    style: const TextStyle(color: Colors.white),
                  ),
                  subtitle: const Text(
                    "Hello! This is a message preview.",
                    style: TextStyle(color: Colors.grey),
                  ),
                  trailing: Text(
                    "7:${50 + index} PM",
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ChatScreen(
                          contactName: contactName,
                          profileUrl: profileUrl,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String text, bool selected) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: selected ? Colors.green : Colors.grey[900],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: selected ? Colors.white : Colors.grey,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}


// ------------------------- CHAT SCREEN -------------------------

class ChatScreen extends StatelessWidget {
  final String contactName;
  final String profileUrl;

  const ChatScreen({
    super.key,
    required this.contactName,
    required this.profileUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // dark theme background
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        titleSpacing: 0,
        title: Row(
          children: [
            CircleAvatar(backgroundImage: NetworkImage(profileUrl)),
            const SizedBox(width: 10),
            Text(
              contactName,
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.videocam)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.call)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
        ],
      ),

      // Chat body
      body: Column(
        children: [
          // Messages list
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/images/whatsapp_background.jpg"), // ✅ updated background
                  fit: BoxFit.cover,
                ),
              ),
              child: ListView(
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                children: const [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: ChatBubble(
                      message: "Hey, how are you?",
                      isMe: false,
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: ChatBubble(
                      message: "I’m good! What about you?",
                      isMe: true,
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: ChatBubble(
                      message: "All good here too 👍",
                      isMe: false,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Input bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            color: Colors.black,
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.emoji_emotions_outlined,
                      color: Colors.grey),
                  onPressed: () {},
                ),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.grey[900],
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: const TextField(
                      style: TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: "Message",
                        hintStyle: TextStyle(color: Colors.white54),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.attach_file, color: Colors.grey),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.camera_alt, color: Colors.grey),
                  onPressed: () {},
                ),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: const BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.mic, color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ChatBubble extends StatelessWidget {
  final String message;
  final bool isMe;

  const ChatBubble({super.key, required this.message, required this.isMe});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        vertical: 6, // more vertical space
        horizontal: isMe ? 50 : 12, // push bubbles inwards for smooth spacing
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      constraints: BoxConstraints(
        maxWidth: MediaQuery.of(context).size.width * 0.75,
      ),
      decoration: BoxDecoration(
        color: isMe ? const Color(0xFF075E54) : const Color(0xFF262D31),
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(18),
          topRight: const Radius.circular(18),
          bottomLeft:
          isMe ? const Radius.circular(18) : const Radius.circular(4),
          bottomRight:
          isMe ? const Radius.circular(4) : const Radius.circular(18),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 4,
            offset: const Offset(2, 2),
          )
        ],
      ),
      child: Text(
        message,
        style: const TextStyle(color: Colors.white, fontSize: 16, height: 1.3),
      ),
    );
  }
}


// ------------------------- UPDATES SCREEN -------------------------


class UpdatesScreen extends StatelessWidget {
  const UpdatesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Dark theme like WhatsApp
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text(
          "Updates",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.camera_alt_outlined, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),

      body: ListView(
        children: [
          // My Status
          ListTile(
            leading: Stack(
              children: [
                const CircleAvatar(
                  radius: 25,
                  backgroundImage: AssetImage("assets/images/profile.jpg"),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.add, color: Colors.white, size: 18),
                  ),
                ),
              ],
            ),
            title: const Text("My Status",
                style: TextStyle(color: Colors.white)),
            subtitle: const Text("Tap to add status update",
                style: TextStyle(color: Colors.grey)),
          ),

          const SizedBox(height: 10),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Text("Recent updates",
                style: TextStyle(
                    color: Colors.white70, fontWeight: FontWeight.bold)),
          ),

          // Unseen updates (green border)
          for (int i = 1; i <= 4; i++)
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.green, width: 3),
                ),
                child: CircleAvatar(
                  radius: 25,
                  backgroundImage: NetworkImage(
                      "https://randomuser.me/api/portraits/women/$i.jpg"),
                ),
              ),
              title: Text("Friend $i",
                  style: const TextStyle(color: Colors.white)),
              subtitle: Text("Today, ${i + 9}:30 AM",
                  style: const TextStyle(color: Colors.grey)),
            ),

          const SizedBox(height: 10),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Text("Viewed updates",
                style: TextStyle(
                    color: Colors.white70, fontWeight: FontWeight.bold)),
          ),

          // Seen updates (grey border)
          for (int i = 5; i <= 8; i++)
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.grey, width: 3),
                ),
                child: CircleAvatar(
                  radius: 25,
                  backgroundImage: NetworkImage(
                      "https://randomuser.me/api/portraits/men/$i.jpg"),
                ),
              ),
              title: Text("Friend $i",
                  style: const TextStyle(color: Colors.white)),
              subtitle: Text("Yesterday, ${i + 7}:45 PM",
                  style: const TextStyle(color: Colors.grey)),
            ),
        ],
      ),
    );
  }
}

// ------------------------- CALLS SCREEN -------------------------


class CallsScreen extends StatelessWidget {
  const CallsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // WhatsApp dark theme
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text(
          "Calls",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),

      body: ListView(
        children: [
          // ✅ Favourites Section
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Text(
              "Favourites",
              style: TextStyle(
                  fontWeight: FontWeight.bold, color: Colors.white70),
            ),
          ),
          ListTile(
            leading: const CircleAvatar(
              backgroundImage: AssetImage("assets/images/profile.jpg"),
              radius: 25,
            ),
            title: const Text("Best Friend",
                style: TextStyle(color: Colors.white)),
            subtitle: Row(
              children: const [
                Icon(Icons.call_made, size: 16, color: Colors.green),
                SizedBox(width: 5),
                Text("Today, 9:20 AM",
                    style: TextStyle(color: Colors.grey)),
              ],
            ),
            trailing: IconButton(
              icon: const Icon(Icons.call, color: Colors.green),
              onPressed: () {},
            ),
          ),

          const SizedBox(height: 10),
          // ✅ Recent Calls Section
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Text(
              "Recent",
              style: TextStyle(
                  fontWeight: FontWeight.bold, color: Colors.white70),
            ),
          ),

          // Generate recent call history
          for (int i = 1; i <= 10; i++)
            ListTile(
              leading: CircleAvatar(
                radius: 25,
                backgroundImage: NetworkImage(
                  "https://randomuser.me/api/portraits/men/${i + 20}.jpg",
                ),
              ),
              title: Text("Caller $i",
                  style: const TextStyle(color: Colors.white)),
              subtitle: Row(
                children: [
                  Icon(
                    i % 2 == 0 ? Icons.call_made : Icons.call_received,
                    size: 16,
                    color: i % 2 == 0 ? Colors.green : Colors.red,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    "Yesterday, ${i + 7}:0${i % 6} PM",
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
              trailing: IconButton(
                icon: Icon(
                  i % 3 == 0 ? Icons.videocam : Icons.call,
                  color: Colors.green,
                ),
                onPressed: () {},
              ),
            ),
        ],
      ),
    );
  }
}

// ------------------------- COMMUNITIES SCREEN -------------------------

class CommunitiesScreen extends StatelessWidget {
  const CommunitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            // ✅ Always navigate to HomeScreen instead of showing black screen
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const HomeScreen()),
            );
          },
          icon: const Icon(Icons.arrow_back, color: Colors.white),
        ),
        title: const Text(
          "Expository Writing SEM-2",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {
              debugPrint("More options clicked");
            },
            icon: const Icon(Icons.more_vert, color: Colors.white),
          ),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          // Announcements
          ListTile(
            leading: const CircleAvatar(
              radius: 25,
              backgroundColor: Colors.green,
              child: Icon(Icons.campaign, color: Colors.white),
            ),
            title: const Text(
              "Announcements",
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
            ),
            subtitle: const Text("Welcome to the community!",
                style: TextStyle(color: Colors.grey)),
            trailing: const Text("15/05/2025",
                style: TextStyle(color: Colors.grey, fontSize: 12)),
          ),

          const SizedBox(height: 12),

          // Groups you're in section
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 4),
            child: Text(
              "Groups you're in",
              style: TextStyle(
                  fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ),
          ListTile(
            leading: const CircleAvatar(
              radius: 25,
              backgroundColor: Colors.brown,
              child: Icon(Icons.group, color: Colors.white),
            ),
            title: const Text(
              "Expository writing FD(A) Sem 2",
              style: TextStyle(fontWeight: FontWeight.w500, color: Colors.white),
            ),
            subtitle: const Text(
              "+92 311 4288777: FD CR message me pe...",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: Colors.grey),
            ),
            trailing: const Text("17/06/2025",
                style: TextStyle(color: Colors.grey, fontSize: 12)),
          ),

          const SizedBox(height: 12),

          // Groups you can join section
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 4),
            child: Text(
              "Groups you can join",
              style: TextStyle(
                  fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ),
          ListTile(
            leading: const CircleAvatar(
              radius: 25,
              backgroundColor: Colors.orange,
              child: Icon(Icons.group, color: Colors.white),
            ),
            title: const Text("General",
                style: TextStyle(fontWeight: FontWeight.w500, color: Colors.white)),
            subtitle: const Text("23 members", style: TextStyle(color: Colors.grey)),
          ),
          ListTile(
            leading: const CircleAvatar(
              radius: 25,
              backgroundColor: Colors.teal,
              child: Icon(Icons.group, color: Colors.white),
            ),
            title: const Text("Expository Writing IM & MCS SEM-2",
                style: TextStyle(fontWeight: FontWeight.w500, color: Colors.white)),
            subtitle: const Text("Request to join",
                style: TextStyle(color: Colors.grey)),
          ),
        ],
      ),

      // Add Group button
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12),
        child: ElevatedButton.icon(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          icon: const Icon(Icons.add),
          label: const Text(
            "Add group",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}

// ------------------------- SETTINGS SCREEN -------------------------
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: ListView(
        children: [
          // Profile Section
          ListTile(
            contentPadding: EdgeInsets.symmetric(vertical: 20.0,horizontal: 10.0) ,
            leading: const CircleAvatar(
              backgroundImage: AssetImage("assets/images/profile.jpg"),
            ),
            title: const Text("Parishay"),
            subtitle: const Text("Be a little kinder than yesterday..."),
            trailing: const Icon(Icons.qr_code, color: Colors.grey),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProfileScreen()),
              );
            },
          ),
          const Divider(),

          // First Group
          _buildSettingsTile(context, Icons.list, "Lists", const ListsScreen()),
          _buildSettingsTile(context, Icons.campaign, "Broadcast messages", const BroadcastScreen()),
          _buildSettingsTile(context, Icons.star, "Starred", const StarredScreen()),
          _buildSettingsTile(context, Icons.laptop, "Linked devices", const LinkedDevicesScreen()),

          const Divider(),

          // Second Group
          _buildSettingsTile(context, Icons.key, "Account", const AccountScreen()),
          _buildSettingsTile(context, Icons.lock, "Privacy", const PrivacyScreen()),
          _buildSettingsTile(context, Icons.chat, "Chats", const ChatsScreen()),
          _buildSettingsTile(context, Icons.notifications, "Notifications", const NotificationsScreen()),
          _buildSettingsTile(context, Icons.storage, "Storage and data", const StorageScreen()),
          _buildSettingsTile(context, Icons.help, "Help", const HelpScreen()),
        ],
      ),
    );
  }

  // Helper for ListTile
  Widget _buildSettingsTile(
      BuildContext context, IconData icon, String title, Widget screen) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF121212), // dark background
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.grey),
        title: Text(title, style: const TextStyle(color: Colors.white)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
        },
      ),
    );
  }


}

// ---------------- Other Screens ----------------
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return _simpleScaffold("Profile Screen");
  }
}



class ListsScreen extends StatelessWidget {
  const ListsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Lists"),
        backgroundColor: Colors.black,
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text(
              "Reorder",
              style: TextStyle(color: Colors.green),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Top icons + description
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF1C1C1E),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.favorite, color: Colors.green, size: 30),
                    SizedBox(width: 16),
                    Icon(Icons.card_giftcard, color: Colors.green, size: 30),
                    SizedBox(width: 16),
                    Icon(Icons.work, color: Colors.green, size: 30),
                    SizedBox(width: 16),
                    Icon(Icons.add_circle, color: Colors.green, size: 30),
                  ],
                ),
                const SizedBox(height: 16),
                const Text(
                  "Any list you create becomes a filter at the top of your Chats tab.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    minimumSize: const Size(double.infinity, 48),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  icon: const Icon(Icons.add, color: Colors.white),
                  label: const Text("Create a custom list"),
                  onPressed: () {},
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Your lists section
          const Text(
            "Your lists",
            style: TextStyle(color: Colors.white70, fontSize: 16),
          ),
          const SizedBox(height: 8),
          Card(
            color: const Color(0xFF1C1C1E),
            child: Column(
              children: const [
                ListTile(
                  title: Text("Unread (preset)", style: TextStyle(color: Colors.white)),
                  trailing: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.white70),
                ),
                Divider(color: Colors.grey),
                ListTile(
                  title: Text("Favorites", style: TextStyle(color: Colors.white)),
                  trailing: Text("4", style: TextStyle(color: Colors.white)),
                ),
                Divider(color: Colors.grey),
                ListTile(
                  title: Text("Groups (preset)", style: TextStyle(color: Colors.white)),
                  trailing: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.white70),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Available presets
          const Text(
            "Available presets",
            style: TextStyle(color: Colors.white70, fontSize: 16),
          ),
          const SizedBox(height: 8),
          Card(
            color: const Color(0xFF1C1C1E),
            child: const ListTile(
              leading: Icon(Icons.add, color: Colors.green),
              title: Text("Communities (preset)", style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}

//------------------------------------Broadcast Screen ---------------------------
class BroadcastScreen extends StatelessWidget {
  const BroadcastScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Broadcast Messages")),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.info, color: Colors.orange),
            title: const Text("You can send a broadcast message to multiple contacts."),
            subtitle: const Text("Only contacts with your number saved will receive."),
          ),
          const Divider(),
          ListTile(
            leading: const CircleAvatar(child: Icon(Icons.person)),
            title: const Text("Family Broadcast"),
            subtitle: const Text("Sent today at 9:00 AM"),
          ),
        ],
      ),
    );
  }
}

//------------------------------------Starred Screen ---------------------------

class StarredScreen extends StatelessWidget {
  const StarredScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Example starred messages (with text + images)
    final List<Map<String, dynamic>> messages = [
      {
        "sender": "Cuzzo🥰 · Sweet hearts❤️💕",
        "date": "08/12/2024",
        "time": "12:59 AM",
        "text": """123 456 789
Hello! 
kesi ho 
Kb mill rahi ho
...""",
        "isMe": false,
      },
      {
        "sender": "You",
        "date": "23/04/2024",
        "time": "12:18 AM",
        "text":
        "https://youtube.com/playlist?list=PLOgcEyCAh4G4xPg-m8h0b4ZTs4aCKNMjBt&si=u9bUm7yZ74gWoaJe\n\nDE lectures playlist",
        "isMe": true,
      },
      {
        "sender": "Haraam ️💕",
        "date": "23/04/2024",
        "time": "12:18 AM",
        "text": """123 456 789
Exercise 2.2 Question no 1,2,3,10""",
        "isMe": true,
      },
      {
        "sender": "Pareeshay 💕",
        "date": "29/05/2023",
        "time": "12:13 AM",

        "image": "assets/images/bottles.png",
        "isMe": true,
      },
      {
        "sender": "Noor🥰 · Minal💕",
        "date": "08/12/2024",
        "time": "12:59 AM",
        "text": "123 456 789\nText me ",
        "isMe": false,
      },
      {
        "sender": "Ali",
        "date": "05/11/2024",
        "time": "09:45 PM",
        "text": "Don’t forget tomorrow’s meeting!",
        "isMe": false,
      },
      {
        "sender": "You",
        "date": "05/11/2024",
        "time": "09:46 PM",
        "text": "Yes! Thanks for reminding 😊",
        "isMe": true,
      },
      {
        "sender": "Sara",
        "date": "01/10/2024",
        "time": "11:20 AM",
        "image": "assets/images/profile.jpg", // ✅ Local asset
        "isMe": true,
      },
      {
        "sender": "Hassan",
        "date": "20/09/2024",
        "time": "06:30 PM",
        "text": "Exam results are out, check your email 📩",
        "isMe": false,
      },
      {
        "sender": "You",
        "date": "20/09/2024",
        "time": "06:35 PM",
        "text": "OMG thanks!!",
        "isMe": true,
      },
      {
        "sender": "Maryam",
        "date": "12/08/2024",
        "time": "08:10 AM",
        "text": "Happy Birthday 🎉🎂🥳",
        "isMe": false,
      },
      {
        "sender": "You",
        "date": "12/08/2024",
        "time": "08:15 AM",
        "text": "Thank you so much ❤️",
        "isMe": true,
      },
      {
        "sender": "Maham",
        "date": "15/07/2024",
        "time": "07:00 PM",
        "text": "Let’s plan the trip next week ✈️",
        "isMe": false,
      },
      {
        "sender": "You",
        "date": "15/07/2024",
        "time": "07:02 PM",
        "text": "Sure, I’m in! 🙌",
        "isMe": true,
      },
      {
        "sender": "Ayesha",
        "date": "01/06/2024",
        "time": "10:05 AM",
        "image":"assets/images/plants.jpg",
        "isMe": false,
      },
      {
        "sender": "You",
        "date": "01/06/2024",
        "time": "10:07 AM",
        "text": "Wow! Beautiful picture 😍",
        "isMe": true,
      },
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Starred", style: TextStyle(color: Colors.white)),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text("Edit", style: TextStyle(color: Colors.green)),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(8),
        children: [
          // 🔍 Search bar
          TextField(
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              filled: true,
              fillColor: const Color(0xFF1C1C1E),
              hintText: "Search",
              hintStyle: const TextStyle(color: Colors.white54),
              prefixIcon: const Icon(Icons.search, color: Colors.white54),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 10),

          // 📩 Messages
          ...messages.map((msg) {
            return Padding(
              padding:
              const EdgeInsets.symmetric(horizontal: 8.0, vertical: 6.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Sender + Date
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        msg["sender"] as String,
                        style: const TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        msg["date"] as String,
                        style: const TextStyle(
                            color: Colors.white54, fontSize: 12),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),

                  // Message bubble
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: (msg["isMe"] as bool)
                          ? const Color(0xFF075E54)
                          : const Color(0xFF1E1E1E),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Forwarded",
                            style: TextStyle(
                                color: Colors.white54, fontSize: 12)),
                        const SizedBox(height: 4),

                        // Text message
                        if (msg.containsKey("text") && msg["text"] != null)
                          Text(
                            msg["text"] as String,
                            style: const TextStyle(color: Colors.white),
                          ),

                        // ✅ Handle Image (network OR asset)
                        if (msg.containsKey("image") && msg["image"] != null)
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: msg["image"].toString().startsWith("http")
                                ? Image.network(
                              msg["image"] as String,
                              width: 200,
                              height: 200,
                              fit: BoxFit.cover,
                              errorBuilder:
                                  (context, error, stackTrace) =>
                              const Icon(Icons.error,
                                  color: Colors.red),
                            )
                                : Image.asset(
                              msg["image"] as String,
                              width: 200,
                              height: 200,
                              fit: BoxFit.cover,
                              errorBuilder:
                                  (context, error, stackTrace) =>
                              const Icon(Icons.error,
                                  color: Colors.red),
                            ),
                          ),

                        const SizedBox(height: 6),

                        // Time + Star Icon
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(msg["time"] as String,
                                style: const TextStyle(
                                    color: Colors.white70, fontSize: 11)),
                            const SizedBox(width: 4),
                            const Icon(Icons.star,
                                size: 14, color: Colors.white70),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}
//------------------------------------Linked Screen ---------------------------
class LinkedDevicesScreen extends StatelessWidget {
  const LinkedDevicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // dark theme background
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text(
          "Linked devices",
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Illustration (phone + heart + laptop)
            Center(
              child: Image.asset(
                "assets/images/linked.jpg", // add your illustration asset
                height: 200,
              ),
            ),
            const SizedBox(height: 20),

            // Description text
            const Text(
              "You can link other devices to this account.",
              style: TextStyle(color: Colors.white70, fontSize: 14),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),

            GestureDetector(
              onTap: () {},
              child: const Text(
                "Learn more",
                style: TextStyle(color: Colors.green, fontSize: 14),
              ),
            ),
            const SizedBox(height: 20),

            // Link device button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () {},
                child: const Text(
                  "Link device",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
            const SizedBox(height: 25),

            // Linked devices list
            Align(
              alignment: Alignment.centerLeft,
              child: const Text(
                "Linked devices",
                style: TextStyle(color: Colors.white, fontSize: 14),
              ),
            ),
            const SizedBox(height: 12),

            // Example device item
            Container(
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(8),
              ),
              child: ListTile(
                leading: const Icon(Icons.window, color: Colors.cyan),
                title: const Text(
                  "Windows",
                  style: TextStyle(color: Colors.white),
                ),
                subtitle: const Text(
                  "Last active today at 9:11 PM",
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
                onTap: () {
                  // log out option or details
                },
              ),
            ),

            const Spacer(),

            // Footer text
            const Text(
              "Your personal messages are end-to-end encrypted on all of your devices.",
              style: TextStyle(color: Colors.white54, fontSize: 12),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
//------------------------------------------Accounts Screen --------------------------------

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Dark background like in your screenshot
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text("Account"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        children: const [
          _AccountItem(
            icon: Icons.security,
            text: "Security notifications",
          ),
          _AccountItem(
            icon: Icons.vpn_key,
            text: "Passkeys",
          ),
          _AccountItem(
            icon: Icons.email_outlined,
            text: "Email address",
          ),
          _AccountItem(
            icon: Icons.verified_user_outlined,
            text: "Two-step verification",
          ),
          _AccountItem(
            icon: Icons.phone_android,
            text: "Change number",
          ),
          _AccountItem(
            icon: Icons.insert_drive_file_outlined,
            text: "Request account info",
          ),
          _AccountItem(
            icon: Icons.person_add_alt,
            text: "Add account",
          ),
          _AccountItem(
            icon: Icons.delete_outline,
            text: "Delete account",
          ),
        ],
      ),
    );
  }
}

class _AccountItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _AccountItem({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Colors.white70),
      title: Text(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 16),
      ),
      onTap: () {},
    );
  }
}
//------------------------------------Privacy Screen ---------------------------


class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text("Privacy"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        children: [
          // Who can see my personal info
          _buildSectionHeader("WHO CAN SEE MY PERSONAL INFO"),
          _buildOptionTile(Icons.access_time, "Last seen & online", "Everyone"),
          _buildOptionTile(Icons.person_outline, "Profile photo", "My contacts"),
          _buildOptionTile(Icons.info_outline, "About", "Everyone"),
          _buildOptionTile(Icons.camera_alt_outlined, "Status", "My contacts"),

          const Divider(color: Colors.white24),

          // Messaging
          _buildSectionHeader("MESSAGING"),
          SwitchListTile(
            title: const Text("Read receipts",
                style: TextStyle(color: Colors.white)),
            subtitle: const Text(
              "If turned off, you won't send or receive read receipts. Read receipts are always sent for group chats.",
              style: TextStyle(color: Colors.white54, fontSize: 13),
            ),
            value: true,
            onChanged: (val) {},
            activeColor: Colors.green,
          ),

          const Divider(color: Colors.white24),

          // Disappearing messages
          _buildSectionHeader(""),
          _buildOptionTile(Icons.timer, "Default message timer", "Off"),

          const Divider(color: Colors.white24),

          // Live Location
          _buildSectionHeader("LIVE LOCATION"),
          _buildOptionTile(Icons.location_on_outlined, "Live location", "None"),

          const Divider(color: Colors.white24),

          // Groups
          _buildSectionHeader("GROUPS"),
          _buildOptionTile(Icons.group_outlined, "Groups", "My contacts"),

          const Divider(color: Colors.white24),

          // Blocked Contacts
          _buildSectionHeader(""),
          _buildOptionTile(Icons.block, "Blocked contacts", "0 contacts"),

          const Divider(color: Colors.white24),

          // Fingerprint lock
          _buildSectionHeader(""),
          _buildOptionTile(Icons.fingerprint, "Fingerprint lock", "Disabled"),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    if (title.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.grey,
          fontWeight: FontWeight.bold,
          fontSize: 12,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildOptionTile(IconData icon, String title, String subtitle) {
    return ListTile(
      leading: Icon(icon, color: Colors.white70),
      title: Text(title, style: const TextStyle(color: Colors.white)),
      subtitle: Text(subtitle, style: const TextStyle(color: Colors.white54)),
      trailing: const Icon(Icons.chevron_right, color: Colors.white70),
      onTap: () {},
    );
  }
}

//----------------------- Chats Screen -----------------------------------------


class ChatsScreen extends StatefulWidget {
  const ChatsScreen({super.key});

  @override
  State<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends State<ChatsScreen> {
  bool saveToPhotos = false;
  bool keepChatsArchived = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text("Chats", style: TextStyle(color: Colors.white)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        elevation: 0,
      ),

      body: ListView(
        children: [
          // Default chat theme
          ListTile(
            title: const Text("Default chat theme", style: TextStyle(color: Colors.white)),
            trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white54, size: 16),
            onTap: () {},
          ),
          // Save to Photos
          SwitchListTile(
            value: saveToPhotos,
            onChanged: (val) {
              setState(() {
                saveToPhotos = val;
              });
            },
            title: const Text("Save to Photos", style: TextStyle(color: Colors.white)),
            subtitle: const Text(
              "Automatically save photos and videos you receive to Photos.",
              style: TextStyle(color: Colors.white54, fontSize: 13),
            ),
            activeColor: Colors.green,
          ),
          // Chat backup
          ListTile(
            title: const Text("Chat backup", style: TextStyle(color: Colors.white)),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.grey[800],
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text("1", style: TextStyle(color: Colors.white)),
            ),
            onTap: () {},
          ),
          // Export chat
          ListTile(
            title: const Text("Export chat", style: TextStyle(color: Colors.white)),
            trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white54, size: 16),
            onTap: () {},
          ),
          // Voice message transcripts
          ListTile(
            title: const Text("Voice message transcripts", style: TextStyle(color: Colors.white)),
            trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white54, size: 16),
            onTap: () {},
          ),
          // Keep chats archived
          SwitchListTile(
            value: keepChatsArchived,
            onChanged: (val) {
              setState(() {
                keepChatsArchived = val;
              });
            },
            title: const Text("Keep chats archived", style: TextStyle(color: Colors.white)),
            subtitle: const Text(
              "Archived chats will remain archived when you receive a new message.",
              style: TextStyle(color: Colors.white54, fontSize: 13),
            ),
            activeColor: Colors.green,
          ),
          const Divider(color: Colors.white24, height: 20),
          // Move chats to Android
          ListTile(
            title: const Text("Move chats to Android", style: TextStyle(color: Colors.green)),
            onTap: () {},
          ),
          // Transfer chats to iPhone
          ListTile(
            title: const Text("Transfer chats to iPhone", style: TextStyle(color: Colors.green)),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}


//---------------------------------Notification Screen--------------------------

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text("Notifications"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text(
              "Conversation tones",
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
            subtitle: const Text(
              "Play sounds for incoming and outgoing messages.",
              style: TextStyle(color: Colors.white54),
            ),
            value: true,
            activeColor: Colors.green,
            onChanged: (val) {},
          ),
          SwitchListTile(
            title: const Text(
              "Reminders",
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
            subtitle: const Text(
              "Get occasional reminders about messages, calls or status updates you haven't seen",
              style: TextStyle(color: Colors.white54),
            ),
            value: true,
            activeColor: Colors.green,
            onChanged: (val) {},
          ),
          const Divider(color: Colors.white24),
          const Padding(
            padding: EdgeInsets.all(12.0),
            child: Text(
              "Messages",
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ),
          ListTile(
            title: const Text(
              "Notification tone",
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
            subtitle: const Text(
              "Default",
              style: TextStyle(color: Colors.white54),
            ),
            onTap: () {},
          ),
          ListTile(
            title: const Text(
              "Vibrate",
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
            subtitle: const Text(
              "Default",
              style: TextStyle(color: Colors.white54),
            ),
            onTap: () {},
          ),
          ListTile(
            title: const Text(
              "Popup notification",
              style: TextStyle(color: Colors.white54, fontSize: 16),
            ),
            subtitle: const Text(
              "Not available",
              style: TextStyle(color: Colors.white38),
            ),
          ),
          ListTile(
            title: const Text(
              "Light",
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
            subtitle: const Text(
              "White",
              style: TextStyle(color: Colors.white54),
            ),
            onTap: () {},
          ),
          SwitchListTile(
            title: const Text(
              "Use high priority notifications",
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
            subtitle: const Text(
              "Show previews of notifications at the top of the screen",
              style: TextStyle(color: Colors.white54),
            ),
            value: true,
            activeColor: Colors.green,
            onChanged: (val) {},
          ),
        ],
      ),
    );
  }
}

//------------------Storage Screen---------------------------
class StorageScreen extends StatelessWidget {
  const StorageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Storage and Data")),
      body: ListView(
        children: [
          // Manage Storage button
          ListTile(
            title: const Text("Manage storage"),
            trailing: const Icon(Icons.chevron_right, color: Colors.white),
            onTap: () {
              // TODO: Navigate to detailed storage screen
            },
          ),

          const Divider(color: Colors.grey),

          // Network section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: const Text("NETWORK", style: TextStyle(color: Colors.grey)),
          ),

          ListTile(
            title: const Text("Network usage"),
            trailing: const Icon(Icons.chevron_right, color: Colors.white),
            onTap: () {},
          ),
          SwitchListTile(
            title: const Text("Use less data for calls"),
            value: false,
            onChanged: (val) {},
          ),

          const Divider(color: Colors.grey),

          // Media Auto-Download section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: const Text("MEDIA AUTO-DOWNLOAD", style: TextStyle(color: Colors.grey)),
          ),

          _buildAutoDownloadTile(context, "Photos", "Wi-Fi and Cellular"),
          _buildAutoDownloadTile(context, "Audio", "Wi-Fi"),
          _buildAutoDownloadTile(context, "Video", "Wi-Fi"),
          _buildAutoDownloadTile(context, "Documents", "Wi-Fi"),

          const Divider(color: Colors.grey),

          // Reset Settings
          ListTile(
            title: const Text("Reset Auto-Download Settings", style: TextStyle(color: Colors.green)),
            onTap: () {
              // TODO: Reset to default
            },
          ),

          const Divider(color: Colors.grey),

          // Media upload quality
          ListTile(
            title: const Text("Media upload quality"),
            subtitle: const Text("Standard (recommended)"),
            trailing: const Icon(Icons.chevron_right, color: Colors.white),
            onTap: () {
              // TODO: Let user select quality
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAutoDownloadTile(BuildContext context, String title, String subtitle) {
    return ListTile(
      title: Text(title, style: const TextStyle(color: Colors.white)),
      subtitle: Text(subtitle, style: const TextStyle(color: Colors.grey)),
      onTap: () {
        // TODO: Let user adjust media auto-download options
      },
    );
  }
}


// ---------------- Helper Scaffold ----------------
Widget _simpleScaffold(String title) {
  return Scaffold(
    appBar: AppBar(title: Text(title)),
    body: Center(child: Text(title, style: const TextStyle(fontSize: 20))),
  );
}

//-----------------helpScreen---------------------

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "WhatsApp",
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),

          // WhatsApp Logo Circle (custom image)
          Center(
            child: Container(
              height: 280,
              width: 280,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.black, // keep circle background black
              ),
              child: Center(
                child: Image.asset(
                  "assets/images/circle.png",
                  fit: BoxFit.contain,
                  height: 280,
                  width: 280,
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          // Version text
          const Text(
            "Version 2.25.21.80",
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),

          const SizedBox(height: 20),

          // Menu Options
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              children: [
                _menuItem("Help Center"),
                _menuItem("Terms and Privacy Policy"),
                _menuItem("Channel reports"),
                _menuItem("Licenses"),
              ],
            ),
          ),

          // Footer
          const Padding(
            padding: EdgeInsets.only(bottom: 15),
            child: Text(
              "© 2025 WhatsApp LLC",
              style: TextStyle(color: Colors.white54, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  Widget _menuItem(String title) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF121212),
        borderRadius: BorderRadius.circular(8),
      ),
      margin: const EdgeInsets.symmetric(vertical: 5),
      child: ListTile(
        title: Text(
          title,
          style: const TextStyle(color: Colors.green, fontSize: 16),
        ),
        onTap: () {},
      ),
    );
  }
}
