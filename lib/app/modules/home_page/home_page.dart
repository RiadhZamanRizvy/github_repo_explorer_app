import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../../data/models/repository_model.dart';
import '../../controllers/user_controller.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final UserController userController = Get.find<UserController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text(userController.user.value?.name ?? 'GitHub Repos')),
        actions: [
          IconButton(
            icon: Obx(() => Icon(
              userController.isGridView.value ? Icons.list : Icons.grid_view,
            )),
            onPressed: userController.toggleViewMode,
            tooltip: 'Toggle View',
          ),
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFilterDialog,
            tooltip: 'Filter',
          ),
        ],
      ),
      body: Obx(() {
        if (userController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (userController.errorMessage.isNotEmpty) {
          return Center(
            child: Text('Error: ${userController.errorMessage.value}'),
          );
        }

        final user = userController.user.value;
        if (user == null) {
          return const Center(child: Text('No user data'));
        }

        return Column(
          children: [
            // User Info Card
            Card(
              margin: const EdgeInsets.all(16),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundImage: CachedNetworkImageProvider(user.avatarUrl),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user.name,
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                          if (user.bio.isNotEmpty) ...[
                            const SizedBox(height: 4),
                            Text(user.bio),
                          ],
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              _buildInfoItem(Icons.storage, '${user.publicRepos}'),
                              _buildInfoItem(Icons.people, '${user.followers}'),
                              _buildInfoItem(Icons.person_add, '${user.following}'),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Repositories Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Text(
                    'Repositories (${userController.filteredRepositories.length})',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            // Repository List/Grid
            Expanded(
              child: userController.isGridView.value
                  ? _buildGridView()
                  : _buildListView(),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildInfoItem(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16),
        const SizedBox(width: 4),
        Text(text),
        const SizedBox(width: 16),
      ],
    );
  }

  Widget _buildListView() {
    return Obx(() => ListView.builder(
      itemCount: userController.filteredRepositories.length,
      itemBuilder: (context, index) {
        final repo = userController.filteredRepositories[index];
        return _buildRepositoryItem(repo);
      },
    ));
  }

  Widget _buildGridView() {
    return Obx(() => GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 1.2,
      ),
      padding: const EdgeInsets.all(8),
      itemCount: userController.filteredRepositories.length,
      itemBuilder: (context, index) {
        final repo = userController.filteredRepositories[index];
        return _buildRepositoryGridItem(repo);
      },
    ));
  }

  Widget _buildRepositoryItem(RepositoryModel repo) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      color: Colors.blue.shade300,
      child: ListTile(
        title: Text(
          repo.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (repo.description != null) ...[
              Text(
                repo.description!,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
            ],
            Row(
              children: [
                if (repo.language != null) ...[
                  Chip(
                    label: Text(repo.language!),
                    visualDensity: VisualDensity.compact,
                  ),
                  const SizedBox(width: 8),
                ],
                Icon(Icons.star, size: 16, color: Colors.amber),
                Text(' ${repo.stargazersCount}'),
                const SizedBox(width: 16),
                Icon(Icons.call_split, size: 16, color: Colors.green),
                Text(' ${repo.forksCount}'),
              ],
            ),
          ],
        ),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () => Get.toNamed('/repository-details', arguments: repo),
      ),
    );
  }

  Widget _buildRepositoryGridItem(RepositoryModel repo) {
    return Card(
      color: Colors.blue.shade300,
      child: InkWell(
        onTap: () => Get.toNamed('/repository-details', arguments: repo),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                repo.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),
              if (repo.description != null) ...[
                Text(
                  repo.description!,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12),
                ),
                const SizedBox(height: 8),
              ],
              const Spacer(),
              Row(
                children: [
                  if (repo.language != null) ...[
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: _getLanguageColor(repo.language!),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      repo.language!,
                      style: const TextStyle(fontSize: 12),
                    ),
                    const Spacer(),
                  ],
                  Icon(Icons.star, size: 14, color: Colors.amber),
                  Text('${repo.stargazersCount}', style: const TextStyle(fontSize: 12)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getLanguageColor(String language) {
    final colors = {
      'Dart': Colors.blue,
      'JavaScript': Colors.yellow,
      'TypeScript': Colors.blue,
      'Python': Colors.green,
      'Java': Colors.orange,
      'Kotlin': Colors.purple,
      'Swift': Colors.red,
      'C++': Colors.pink,
      'C#': Colors.green,
      'Go': Colors.cyan,
      'Rust': Colors.orange,
      'PHP': Colors.purple,
    };
    return colors[language] ?? Colors.grey;
  }

  void _showFilterDialog() {
    Get.dialog(
      AlertDialog(
        title: const Text('Filter Repositories'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Obx(() => DropdownButtonFormField<String>(
              value: userController.sortBy.value,
              items: const [
                DropdownMenuItem(value: 'name', child: Text('Name')),
                DropdownMenuItem(value: 'stars', child: Text('Stars')),
                DropdownMenuItem(value: 'updated', child: Text('Last Updated')),
                DropdownMenuItem(value: 'created', child: Text('Created Date')),
              ],
              onChanged: (value) {
                if (value != null) {
                  userController.setSort(value, userController.sortOrder.value);
                }
              },
              decoration: const InputDecoration(labelText: 'Sort By'),
            )),
            const SizedBox(height: 16),
            Obx(() => DropdownButtonFormField<String>(
              value: userController.sortOrder.value,
              items: const [
                DropdownMenuItem(value: 'asc', child: Text('Ascending')),
                DropdownMenuItem(value: 'desc', child: Text('Descending')),
              ],
              onChanged: (value) {
                if (value != null) {
                  userController.setSort(userController.sortBy.value, value);
                }
              },
              decoration: const InputDecoration(labelText: 'Sort Order'),
            )),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}