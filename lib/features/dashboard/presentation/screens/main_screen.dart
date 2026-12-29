import 'package:flutter/material.dart';

import 'package:stock_flow/core/widgets/bottom_navigation.dart';
import 'package:stock_flow/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:stock_flow/features/products/presentation/screens/product_screen.dart';
import 'package:stock_flow/features/settings/presentation/screens/settings_screen.dart';
import 'package:stock_flow/features/sales/presentation/screens/sales_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  // Keeps track of the currently selected tab.
  int _selectedIndex = 0;

  final GlobalKey<ProductsScreenState> _productsKey =
      GlobalKey<ProductsScreenState>();

  // All four screens of our application.
  late List<Widget> _screens;

  @override
  void initState() {
    super.initState();

    _screens = [
      const DashboardScreen(),
      ProductsScreen(key: _productsKey),
      const SalesScreen(),
      const SettingsScreen(),
    ];
  }

  // Updates the selected tab when a navigation item is tapped.
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    if (index == 1) {
      // Refresh products whenever the Products tab is selected.
      _productsKey.currentState?.refreshProducts();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: _screens),

      bottomNavigationBar: BottomNavigation(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onItemTapped,
      ),
    );
  }
}
