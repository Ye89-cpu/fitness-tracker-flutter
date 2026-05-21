class HistoryItem {
  //HistoryItem object for constructor
  const HistoryItem({
    required this.id,
    required this.tableName,
    required this.title,
    required this.subtitle,

  });
  final String id;
  final String tableName;
  final String title;
  final String subtitle;
}