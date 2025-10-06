import 'package:flutter/material.dart';
import 'package:portfolio/models/portafolio.dart';
import 'package:portfolio/service/format_currency.dart';

class RebalancePortfolioScreen extends StatelessWidget {
  final Portfolio portfolio;
  const RebalancePortfolioScreen({super.key, required this.portfolio});

  @override
  Widget build(BuildContext context) {
    double totalBuy = 0;
    double totalSell = 0;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Balanced Portfolio"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Column(
        children: [
          Text('Monetary Target vs. Total Investment'),
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                headingRowColor: MaterialStateColor.resolveWith(
                  (states) => Colors.deepPurple.shade100,
                ),
                columns: const [
                  DataColumn(label: Text("THICKER")),
                  DataColumn(label: Text("TARGET VALUE")),
                ],
                rows: portfolio.stocks.map((stock) {
                  return DataRow(
                    cells: [
                      DataCell(Text(stock.ticker.toString())),
                      DataCell(
                        Text(
                          formatCurrency.format(
                            portfolio.targetValueByStock(
                              stock,
                              portfolio.totalStocks(portfolio.stocks),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                headingRowColor: MaterialStateColor.resolveWith(
                  (states) => Colors.deepPurple.shade100,
                ),
                columns: const [
                  DataColumn(label: Text("THICKER")),
                  DataColumn(label: Text("BUY")),
                  DataColumn(label: Text("SELL")),
                  DataColumn(label: Text("VALUE")),
                ],
                rows: portfolio.stocks.map((stock) {
                  final totalPortfolio = portfolio.totalStocks(
                    portfolio.stocks,
                  );
                  final double targetValue = portfolio.targetValueByStock(
                    stock,
                    totalPortfolio,
                  );
                  final double collectionValue = portfolio.totalByStock(stock);
                  final rebalance = portfolio.rebalanceByStock(
                    targetValue,
                    collectionValue,
                  );

                  if (rebalance > 0) {
                    totalBuy += rebalance;
                  } else if (rebalance < 0) {
                    totalSell += rebalance.abs();
                  }
                  return DataRow(
                    cells: [
                      DataCell(Text(stock.ticker.toString())),
                      DataCell(
                        Container(
                          color: rebalance > 0 ? Colors.green[100] : null,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          child: Text(
                            rebalance > 0
                                ? formatCurrency.format(rebalance)
                                : '',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.green[800],
                            ),
                          ),
                        ),
                      ),
                      DataCell(
                        Container(
                          color: rebalance < 0 ? Colors.red[100] : null,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          child: Text(
                            rebalance < 0
                                ? formatCurrency.format(rebalance.abs())
                                : '',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.red[800],
                            ),
                          ),
                        ),
                      ),
                      DataCell(Text(formatCurrency.format(rebalance))),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),

          // Resumen total
          Container(
            color: Colors.deepPurple.shade50,
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  "Total a comprar: ${formatCurrency.format(totalBuy)}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                Text(
                  "Total a vender: ${formatCurrency.format(totalSell)}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
