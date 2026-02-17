import 'package:flutter/material.dart';
import 'package:investers/chatenter.dart';
import 'package:investers/complaint.dart';
import 'package:investers/feebback.dart';
import 'package:investers/requst.dart';

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _currentIndex = 0;
  late final List<Widget> _pages;

  String profileImageUrl = '';

  static const List<NavigationDestination> _navDestinations = [
    NavigationDestination(
      icon: Icon(Icons.home_outlined),
      selectedIcon: Icon(Icons.home),
      label: 'Home',
    ),
    NavigationDestination(
      icon: Icon(Icons.report_gmailerrorred_outlined),
      selectedIcon: Icon(Icons.report),
      label: 'Complaint',
    ),
    NavigationDestination(
      icon: Icon(Icons.feedback_outlined),
      selectedIcon: Icon(Icons.feedback),
      label: 'Feedbk',
    ),
    NavigationDestination(
      icon: Icon(Icons.chat_bubble_outline),
      selectedIcon: Icon(Icons.chat),
      label: 'Chat',
    ),
    NavigationDestination(
      icon: Icon(Icons.request_page_outlined),
      selectedIcon: Icon(Icons.request_page),
      label: 'Requests',
    ),
    NavigationDestination(
      icon: Icon(Icons.view_agenda_outlined),
      selectedIcon: Icon(Icons.view_agenda),
      label: 'View',
    ),
  ];

  final List<String> _titles = [
    'Dashboard',
    'Complaint',
    'Feedback',
    'Chat',
    'Request View',
    'View Page',
  ];

  @override
  void initState() {
    super.initState();
    _initializePages();
    _loadProfilePicture();
  }

  void _initializePages() {
    _pages = [
      HomePage(profileImageUrl: profileImageUrl),
      const Cmt(),
      const fdbk(),
      const chaat(),
      const viewre(),
      const ViewPage(),
    ];
  }

  void _loadProfilePicture() {
    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        profileImageUrl = 'https://randomuser.me/api/portraits/men/32.jpg';
        _pages[0] = HomePage(profileImageUrl: profileImageUrl);
      });
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_currentIndex]),
        centerTitle: true,
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        destinations: _navDestinations,
        onDestinationSelected: _onItemTapped,
      ),
    );
  }
}

/// Updated HomePage widget with profile picture
class HomePage extends StatelessWidget {
  final String profileImageUrl;

  const HomePage({Key? key, required this.profileImageUrl}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Profile section with picture
          Container(
            margin: const EdgeInsets.all(20),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  spreadRadius: 2,
                  blurRadius: 5,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              children: [
                // Profile Picture
                profileImageUrl.isEmpty
                    ? const CircleAvatar(
                        radius: 60,
                        backgroundColor: Colors.grey,
                        child: Icon(
                          Icons.person,
                          size: 60,
                          color: Colors.white,
                        ),
                      )
                    : CircleAvatar(
                        radius: 60,
                        backgroundImage: NetworkImage(profileImageUrl),
                      ),
                
                const SizedBox(height: 20),
                
                // Welcome Text
                Text(
                  'Welcome Back!',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).primaryColor,
                  ),
                ),
                
                const SizedBox(height: 10),
                
                Text(
                  'John Doe', // You can replace this with actual user name
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          // Grid of features/actions
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            childAspectRatio: 1.2,
            padding: const EdgeInsets.all(20),
            mainAxisSpacing: 15,
            crossAxisSpacing: 15,
            children: [
              _buildFeatureCard(
                context,
                icon: Icons.report_problem,
                title: 'Complaint',
                color: Colors.orange,
                onTap: () {Navigator.push(context, MaterialPageRoute(builder:(context)=> Cmt(),));},
              ),
              _buildFeatureCard(
                context,
                icon: Icons.feedback,
                title: 'Feedback',
                color: Colors.green,
                onTap: () {Navigator.push(context, MaterialPageRoute(builder:(context)=> fdbk(),));},
              ),
              _buildFeatureCard(
                context,
                icon: Icons.chat,
                title: 'Chat',
                color: Colors.blue,
                onTap: () { Navigator.push(context, MaterialPageRoute(builder:(context)=> chaat(),));},
              ),
              _buildFeatureCard(
                context,
                icon: Icons.request_page,
                title: 'Requests',
                color: Colors.purple,
                onTap: () {Navigator.push(context, MaterialPageRoute(builder:(context)=>viewre (),));},
              ),
            ],
          ),

          // Statistics or quick info section
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.blue[50],
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    Text(
                      '5',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    Text(
                      'Active Requests',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Text(
                      '12',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    Text(
                      'Resolved Issues',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Text(
                      '3',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.orange,
                      ),
                    ),
                    Text(
                      'Pending',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 40,
              color: color,
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ViewPage extends StatelessWidget {
  const ViewPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'This is the 6th tab page',
        style: TextStyle(fontSize: 24),
      ),
    );
  }
}