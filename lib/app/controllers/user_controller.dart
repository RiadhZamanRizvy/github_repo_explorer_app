import 'package:get/get.dart';
import '../../data/models/user_model.dart';
import '../../data/models/repository_model.dart';
import '../../data/services/github_service.dart';

class UserController extends GetxController {
  final GitHubService _githubService = GitHubService();

  var user = Rxn<UserModel>();
  var repositories = <RepositoryModel>[].obs;
  var filteredRepositories = <RepositoryModel>[].obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  // View mode: true for grid, false for list
  var isGridView = false.obs;

  // Filter variables
  var sortBy = 'name'.obs;
  var sortOrder = 'asc'.obs;

  Future<void> fetchUser(String username) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final userData = await _githubService.getUser(username);
      user.value = userData;

      await fetchRepositories(username);
    } catch (e) {
      errorMessage.value = e.toString();
      user.value = null;
      repositories.clear();
      filteredRepositories.clear();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchRepositories(String username) async {
    try {
      final repos = await _githubService.getUserRepositories(username);
      repositories.value = repos;
      applyFilters();
    } catch (e) {
      errorMessage.value = e.toString();
      repositories.clear();
      filteredRepositories.clear();
    }
  }

  void applyFilters() {
    List<RepositoryModel> filtered = List.from(repositories);

    // Sort repositories
    filtered.sort((a, b) {
      int comparison;
      switch (sortBy.value) {
        case 'name':
          comparison = a.name.compareTo(b.name);
          break;
        case 'stars':
          comparison = a.stargazersCount.compareTo(b.stargazersCount);
          break;
        case 'updated':
          comparison = a.updatedAt.compareTo(b.updatedAt);
          break;
        case 'created':
          comparison = a.createdAt.compareTo(b.createdAt);
          break;
        default:
          comparison = a.name.compareTo(b.name);
      }

      return sortOrder.value == 'desc' ? -comparison : comparison;
    });

    filteredRepositories.value = filtered;
  }

  void toggleViewMode() {
    isGridView.value = !isGridView.value;
  }

  void setSort(String sortByValue, String sortOrderValue) {
    sortBy.value = sortByValue;
    sortOrder.value = sortOrderValue;
    applyFilters();
  }
}