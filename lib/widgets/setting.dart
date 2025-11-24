import 'package:flutter/material.dart';

class Setting extends StatelessWidget {
  const Setting({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10.0, top: 20.0),
      child: Column(
        children: [
          Container(
            margin: EdgeInsets.only(bottom: 10.0, left: 8.0, right: 8.0),
            padding: EdgeInsets.all(10.0),
            decoration: BoxDecoration(
              color: Colors.grey,
              border: Border.all(
                color: Colors.blue,
                style: BorderStyle.solid,
                width: 2.0,
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.settings, color: Colors.white),
                SizedBox(width: 20),
                Text(
                  'Settings',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                ListTile(
                  leading: Icon(Icons.settings),
                  title: Text('Settings'),
                ),
                ListTile(
                  leading: Icon(Icons.ring_volume),
                  title: Text('Volume'),
                ),
                ListTile(leading: Icon(Icons.person), title: Text('Accounts')),
                ListTile(leading: Icon(Icons.security), title: Text('Privacy')),
                ListTile(
                  leading: Icon(Icons.text_format),
                  title: Text('Display'),
                ),
                ListTile(
                  leading: Icon(Icons.language),
                  title: Text('Language'),
                ),
                ListTile(
                  leading: Icon(Icons.storage),
                  title: Text('Data & Storage'),
                ),
                ListTile(
                  leading: Icon(Icons.notifications_active),
                  title: Text('Notification'),
                ),
                ListTile(
                  leading: Icon(Icons.info_outline),
                  title: Text('About'),
                ),
                ListTile(
                  leading: Icon(Icons.help_outline),
                  title: Text('Help/FAQ'),
                ),
                ListTile(
                  leading: Icon(Icons.policy),
                  title: Text('Terms / Policy'),
                ),
                ListTile(
                  leading: Icon(Icons.brightness_4),
                  title: Text('Theme'),
                ),
                ListTile(leading: Icon(Icons.palette), title: Text('Display')),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
