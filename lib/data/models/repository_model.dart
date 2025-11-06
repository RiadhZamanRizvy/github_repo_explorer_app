class RepositoryModel {
  final int id;
  final String name;
  final String fullName;
  final String? description;
  final String htmlUrl;
  final String? language;
  final int stargazersCount;
  final int forksCount;
  final int watchersCount;
  final int openIssuesCount;
  final DateTime updatedAt;
  final DateTime createdAt;
  final String? homepage;
  final int size;
  final bool fork;
  final String? license;

  RepositoryModel({
    required this.id,
    required this.name,
    required this.fullName,
    this.description,
    required this.htmlUrl,
    this.language,
    required this.stargazersCount,
    required this.forksCount,
    required this.watchersCount,
    required this.openIssuesCount,
    required this.updatedAt,
    required this.createdAt,
    this.homepage,
    required this.size,
    required this.fork,
    this.license,
  });

  factory RepositoryModel.fromJson(Map<String, dynamic> json) {
    return RepositoryModel(
      id: json['id'],
      name: json['name'],
      fullName: json['full_name'],
      description: json['description'],
      htmlUrl: json['html_url'],
      language: json['language'],
      stargazersCount: json['stargazers_count'],
      forksCount: json['forks_count'],
      watchersCount: json['watchers_count'],
      openIssuesCount: json['open_issues_count'],
      updatedAt: DateTime.parse(json['updated_at']),
      createdAt: DateTime.parse(json['created_at']),
      homepage: json['homepage'],
      size: json['size'],
      fork: json['fork'],
      license: json['license'] != null ? json['license']['name'] : null,
    );
  }
}