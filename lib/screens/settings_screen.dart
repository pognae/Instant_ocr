import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  void _removeAds(BuildContext context) {
    // In-App Purchase mock
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Remove Ads In-App Purchase flow initiated...')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          ListTile(
            leading: const Icon(Icons.money_off, color: Colors.black),
            title: const Text('Remove Ads'),
            subtitle: const Text('Upgrade to remove all ads.'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _removeAds(context),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info_outline, color: Colors.black),
            title: const Text('About'),
            subtitle: const Text('QuickOCR v1.0.0'),
          ),
        ],
      ),
    );
  }
}
