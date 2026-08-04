class Package {
  final int posts, stars;
  final DateTime expirationDate;
  bool get hasExpired => DateTime.now().difference(expirationDate).inDays < 0;

  const Package({required this.posts, required this.stars, required this.expirationDate});
}
