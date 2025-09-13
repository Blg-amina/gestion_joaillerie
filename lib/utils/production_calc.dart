class ProductionCalc {
  /// يحسب الخسارة في الوزن بعد الذوبان
  static double calculateLoss(double rawGold, double finishedGold) {
    return rawGold - finishedGold;
  }

  /// يحسب نسبة الخسارة %
  static double calculateLossPercentage(double rawGold, double finishedGold) {
    if (rawGold == 0) return 0;
    return ((rawGold - finishedGold) / rawGold) * 100;
  }
}
