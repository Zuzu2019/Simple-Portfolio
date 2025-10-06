enum RebalanceActionType { buy, sell, hold }

class RebalanceAction {
  final String ticker;
  final String companyName;
  final double currentValue;
  final double targetValue;
  final RebalanceActionType actionType;

  RebalanceAction({
    required this.ticker,
    required this.companyName,
    required this.currentValue,
    required this.targetValue,
    required this.actionType,
  });

  // Calcula la diferencia en valor para comprar o vender.
  double get difference => (targetValue - currentValue).abs();
}
