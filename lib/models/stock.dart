class Stock {
  final String ticker;
  final String company;
  final int quantity;
  final double actualPrice;
  final double allocated;

  Stock({
    required this.ticker,
    required this.company,
    required this.quantity,
    required this.actualPrice,
    required this.allocated,
  });
}
