import 'package:portfolio/models/stock.dart';

class Portfolio {
  final List<Stock> stocks;

  Portfolio({required this.stocks});

  double totalByStock(Stock stock) {
    return (stock.quantity * stock.actualPrice);
  }

  double totalStocks(List<Stock> stocks) {
    return stocks.fold(0.0, (sum, stock) => sum + totalByStock(stock));
  }

  double percentageByStock(Stock stock, double totalPortfolio) {
    return (totalByStock(stock) / totalPortfolio) * 100;
  }

  double targetValueByStock(Stock stock, double totalPortfolio) {
    return ((stock.allocated * totalPortfolio) / 100);
  }

  //RESTO LA CANTIDAD QUE TIENES POR OBJETIVO CON LA CANTIDAD ACTUAL QUE TIENES
  double rebalanceByStock(double targetValue, double collectionValue) {
    return targetValue - collectionValue;
  }
}
