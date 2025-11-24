import 'package:bottom_nav/widgets/favorite.dart';
import 'package:bottom_nav/widgets/home.dart';
import 'package:bottom_nav/widgets/setting.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  final ThemeMode currentThemeMode;
  final Function(bool) onToggleTheme;

  const HomeScreen({
    super.key,
    required this.currentThemeMode,
    required this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    return _HomeScreenContent(
      currentThemeMode: currentThemeMode,
      onToggleTheme: onToggleTheme,
    );
  }
}

class _HomeScreenContent extends StatefulWidget {
  final ThemeMode currentThemeMode;
  final Function(bool) onToggleTheme;

  const _HomeScreenContent({
    required this.currentThemeMode,
    required this.onToggleTheme,
  });

  @override
  State<_HomeScreenContent> createState() => _HomeScreenContentState();
}

class _HomeScreenContentState extends State<_HomeScreenContent> {
  int selectedIndex = 0;
  List<Widget> screenOptions = <Widget>[Home(), Favorite(), Setting()];

  void selectedScreen(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = widget.currentThemeMode == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Drawer App'),
        actions: [
          IconButton(
            icon: Icon(
              isDarkMode ? Icons.light_mode : Icons.dark_mode,
              color: isDarkMode ? Colors.yellow : null,
            ),
            onPressed: () {
              widget.onToggleTheme(!isDarkMode);
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              const CircleAvatar(
                radius: 60,
                backgroundImage: NetworkImage(
                  'https://icons.veryicon.com/png/o/miscellaneous/user-avatar/user-avatar-male-5.png',
                ),
              ),
              const Text('Username'),
              const SizedBox(height: 120),

              ListTile(
                leading: const Icon(Icons.home),
                title: const Text('Home'),
              ),
              ListTile(
                leading: const Icon(Icons.settings),
                title: const Text('Setting'),
              ),
              ListTile(
                leading: const Icon(Icons.favorite),
                title: const Text('Favorite'),
              ),
              ListTile(
                leading: const Icon(Icons.logout),
                title: const Text('Logout'),
              ),
            ],
          ),
        ),
      ),
      body: Center(child: screenOptions.elementAt(selectedIndex)),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorite',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Setting'),
        ],
        currentIndex: selectedIndex,
        onTap: selectedScreen,
      ),
    );
  }
}
