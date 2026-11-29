import 'package:flutter/material.dart';

import '../../widgets/caku_bottom_nav.dart';
import '../shared/rentals_screen.dart';
import 'dashboard_screen.dart';
import 'items_screen.dart';

class AdminShell extends StatefulWidget {
  const AdminShell({super.key});

  @override
  State<AdminShell> createState() => _AdminShellState();
}

class _AdminShellState extends State<AdminShell> {
  static const int _dashboardIndex = 0;
  static const int _itemsIndex = 1;

  int _index = _dashboardIndex;

  void _select(int index) {
    if (index == _index) return;
    setState(() => _index = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: const [
          AdminDashboardScreen(),
          ItemsScreen(),
          RentalsScreen(adminMode: true),
        ],
      ),
      bottomNavigationBar: CakuBottomNav(
        selectedIndex: _index,
        onDestinationSelected: _select,
        featuredIndex: _itemsIndex,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard_rounded),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.inventory_2_outlined),
            selectedIcon: Icon(Icons.inventory_2_rounded),
            label: 'Barang',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long_rounded),
            label: 'Transaksi',
          ),
        ],
      ),
    );
  }
}
