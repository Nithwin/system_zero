class RpgConstants {
  static const List<String> ranks = ['E', 'D', 'C', 'B', 'A', 'S'];

  static String getRankForLevel(int level) {
    if (level >= 50) return 'S';
    if (level >= 35) return 'A';
    if (level >= 20) return 'B';
    if (level >= 10) return 'C';
    if (level >= 5) return 'D';
    return 'E';
  }

  static int getXpRequiredForNextLevel(int currentLevel) {
    return currentLevel * 100 + (currentLevel * currentLevel * 10);
  }

  static const List<String> defaultAddictions = [
    'Pornography',
    'Masturbation / Lust',
    'Reels / Shorts',
    'Gaming',
    'Smoking / Drinking',
    'Junk Food',
  ];
}
