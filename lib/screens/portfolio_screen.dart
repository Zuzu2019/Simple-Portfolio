import 'package:flutter/material.dart';
import 'package:pie_chart/pie_chart.dart';
import 'package:portfolio/models/portafolio.dart';
import 'package:portfolio/service/format_currency.dart';

class PortfolioScreen extends StatelessWidget {
  final Portfolio portfolio;

  const PortfolioScreen({super.key, required this.portfolio});

  @override
  Widget build(BuildContext context) {
    Map<String, double> dataMap = {
      for (var stock in portfolio.stocks)
        stock.ticker: portfolio.totalByStock(stock),
    };
    
    final totalPortfolio = portfolio.totalStocks(portfolio.stocks);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Collection of stocks"),
        backgroundColor: Colors.deepPurple,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Gráfico
            PieChart(
              dataMap: dataMap,
              chartType: ChartType.ring,
              ringStrokeWidth: 24,
              chartRadius: 180,
              legendOptions: const LegendOptions(showLegends: true),
              chartValuesOptions:
                  const ChartValuesOptions(showChartValuesInPercentage: true),
            ),
            const SizedBox(height: 20),

            // Total
            Text(
              "Portfolio total: ${formatCurrency.format(totalPortfolio)}",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // Lista de acciones
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: portfolio.stocks.length,
              itemBuilder: (context, index) {
                final stock = portfolio.stocks[index];
                final percent = portfolio.percentageByStock(stock, totalPortfolio);

                return Card(
                  child: ListTile(
                    title: Text("${stock.ticker} - ${stock.company}"),
                    subtitle: Text(
                        "Quantity: ${stock.quantity} | Price: ${formatCurrency.format(stock.actualPrice)}"),
                    trailing: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(formatCurrency.format(portfolio.totalByStock(stock))),
                        Text("${percent.toStringAsFixed(1)}%"),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // double totalByStock(Stock stock) {
  //   return (stock.quantity * stock.actualPrice);
  // }
}
