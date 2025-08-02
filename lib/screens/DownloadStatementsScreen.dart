import 'package:flutter/material.dart';

class DownloadStatementsScreen extends StatelessWidget {
  const DownloadStatementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> months = [
      'January 2025',
      'February 2025',
      'March 2025',
      'April 2025',
      'May 2025'
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Download Statements'),
        backgroundColor: Colors.purple,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: months.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.file_download, color: Colors.purple),
            title: Text(months[index]),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Downloading ${months[index]}')),
              );
            },
          );
        },
      ),
    );
  }
}
