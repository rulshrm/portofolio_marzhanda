class ProjectModel {
  final String id;
  final String title;
  final String category;
  final String description;
  final String imageUrl;
  final List<String> techStack;

  ProjectModel({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.imageUrl,
    required this.techStack,
  });
}