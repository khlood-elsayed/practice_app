class Post {
  final String title;
  final String description;

  Post({required this.title,required this.description});
}
List<Post>items=[
  Post(title:'Morning Workout', description: '30 minutes of cardio and stretching exercises to start the day.'),
  Post(title:'Team Standup Meeting', description: 'Daily sync with the development team to discuss progress and blockers.'),
  Post(title: 'UI/UX Design Review', description: 'Check the new wireframes and color palette for the mobile app.'),
  Post(title:'API Integration', description: 'Connect the login screen with the backend authentication endpoint.'),
  Post(title: 'Code Refactoring', description: 'Clean up the widget tree and optimize ListView performance.'),
  Post(title: 'Database Backup', description: 'Schedule automated daily backups for user data on the cloud.'),
  Post(title: 'Client Presentation', description: 'Prepare slides and live demo for the upcoming milestone review.'),
  Post(title: 'Bug Fixing', description: 'Resolve the layout overflow issue on smaller screen sizes.')
];
