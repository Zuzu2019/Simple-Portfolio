import 'package:flutter/material.dart';
import 'package:portfolio/datasource/portafolio_simulado.dart';
import 'package:portfolio/screens/portfolio_allocated_screen.dart';
import 'package:portfolio/screens/portfolio_screen.dart';
import 'package:portfolio/screens/rebalance_portfolio_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Widget _getScreen() {
    switch (_selectedIndex) {
      case 0:
        return PortfolioScreen(portfolio: portfolio);
      case 1:
        return AllocatedPortfolioScreen(portfolio: portfolio);
      case 2:
        return RebalancePortfolioScreen(portfolio: portfolio);
      default:
        return const Center(child: Text("No existe esta opción"));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _getScreen(),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.pie_chart), label: "Stocks"),
          BottomNavigationBarItem(
            icon: Icon(Icons.stacked_bar_chart),
            label: "Allocated",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.sync_alt),
            label: "Rebalance",
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.deepPurple,
        onTap: _onItemTapped,
      ),
    );
  }
}
