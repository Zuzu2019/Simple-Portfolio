import 'package:flutter/material.dart';
import 'package:pie_chart/pie_chart.dart';
import 'package:portfolio/models/portafolio.dart';

class AllocatedPortfolioScreen extends StatelessWidget {
  final Portfolio portfolio;
  const AllocatedPortfolioScreen({super.key, required this.portfolio});

  @override
  Widget build(BuildContext context) {
    final dataMap = {
      for (var stock in portfolio.stocks) stock.company: stock.allocated,
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text("Allocated Portfolio"),
        backgroundColor: Colors.deepPurple,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Gráfico circular
            PieChart(
              dataMap: dataMap,
              chartType: ChartType.ring,
              ringStrokeWidth: 24,
              chartRadius: 180,
              legendOptions: const LegendOptions(showLegends: true),
              chartValuesOptions: const ChartValuesOptions(
                showChartValuesInPercentage: true,
              ),
            ),
            const SizedBox(height: 20),

            const Text(
              "Allocated stocks",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            // Tabla con la meta
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: portfolio.stocks.length,
              itemBuilder: (context, index) {
                final stock = portfolio.stocks[index];
                return Card(
                  child: ListTile(
                    title: Text("${stock.ticker} - ${stock.company}"),
                    trailing: Text(
                      "${stock.allocated}%",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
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
}
