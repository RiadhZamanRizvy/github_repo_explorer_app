import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../data/models/repository_model.dart';

class RepositoryDetailsPage extends StatelessWidget {
  RepositoryDetailsPage({super.key});

  final RepositoryModel repository = Get.arguments;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(repository.name),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Repository Name and Description
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      repository.name,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    if (repository.description != null) ...[
                      Text(
                        repository.description!,
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 16),
                    ],
                    Chip(
                      label: Text(
                        repository.fork ? 'Forked' : 'Original',
                        style: const TextStyle(color: Colors.white),
                      ),
                      backgroundColor: repository.fork ? Colors.orange : Colors.green,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Stats Row
            Row(
              children: [
                _buildStatCard('Stars', repository.stargazersCount, Icons.star),
                _buildStatCard('Forks', repository.forksCount, Icons.call_split),
                _buildStatCard('Watchers', repository.watchersCount, Icons.visibility),
                _buildStatCard('Issues', repository.openIssuesCount, Icons.bug_report),
              ],
            ),

            const SizedBox(height: 16),

            // Additional Information
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Repository Information',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildInfoRow('Language', repository.language ?? 'Not specified'),
                    _buildInfoRow('Size', '${repository.size} KB'),
                    _buildInfoRow(
                        'Created',
                        DateFormat('MMM dd, yyyy').format(repository.createdAt)
                    ),
                    _buildInfoRow(
                        'Last Updated',
                        DateFormat('MMM dd, yyyy').format(repository.updatedAt)
                    ),
                    if (repository.license != null)
                      _buildInfoRow('License', repository.license!),
                    if (repository.homepage != null)
                      _buildInfoRow('Homepage', repository.homepage!),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Actions
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Actions',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () => _openInBrowser(repository.htmlUrl),
                        icon: const Icon(Icons.open_in_new),
                        label: const Text('Open in GitHub'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, int count, IconData icon) {
    return Expanded(
      child: Card(
        color: Colors.blue.shade50,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Icon(icon, color: Colors.blue),
              const SizedBox(height: 4),
              Text(
                count.toString(),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                title,
                style: const TextStyle(fontSize: 12),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  void _openInBrowser(String url) {
    // You can use url_launcher package for this
    Get.snackbar(
      'Open in Browser',
      'Would open: $url',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}