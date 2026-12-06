class RecentSuras {
  static const int maxCount = 5;

  static List<int> recentSura = [];

  static void add(int index) {
    recentSura.remove(index);
    recentSura.insert(0, index);

    if (recentSura.length > maxCount) {
      recentSura.removeLast();
    }
  }
}
