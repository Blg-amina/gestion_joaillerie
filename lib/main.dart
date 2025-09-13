import 'package:flutter/material.dart';
import 'screens/dashboard_screen.dart';

void main() {
  runApp(const JewelryApp());
}

class JewelryApp extends StatelessWidget {
  const JewelryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jewelry Management',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.amber,
          brightness: Brightness.light,
        ),
      ),
      home: const MainLayout(),
    );
  }
}

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int selectedIndex = 0;

  final screens = const [
    DashboardScreen(),
    Center(child: Text("Stock Management")),
    Center(child: Text("Purchases")),
    Center(child: Text("Production")),
    Center(child: Text("Sales & Invoices")),
    Center(child: Text("Clients")),
    Center(child: Text("Suppliers")),
    Center(child: Text("Reports")),
    Center(child: Text("Users & Security")),
  ];

  final titles = [
    "Dashboard",
    "Stock",
    "Purchases",
    "Production",
    "Sales",
    "Clients",
    "Suppliers",
    "Reports",
    "Users",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            backgroundColor: Colors.grey.shade100,
            selectedIndex: selectedIndex,
            onDestinationSelected: (index) {
              setState(() => selectedIndex = index);
            },
            labelType: NavigationRailLabelType.all,
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.dashboard_outlined),
                selectedIcon: Icon(Icons.dashboard, color: Colors.amber),
                label: Text("Dashboard"),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.inventory_2_outlined),
                selectedIcon: Icon(Icons.inventory, color: Colors.amber),
                label: Text("Stock"),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.shopping_cart_outlined),
                selectedIcon: Icon(Icons.shopping_cart, color: Colors.amber),
                label: Text("Purchases"),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.precision_manufacturing_outlined),
                selectedIcon: Icon(Icons.precision_manufacturing, color: Colors.amber),
                label: Text("Production"),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.receipt_long_outlined),
                selectedIcon: Icon(Icons.receipt_long, color: Colors.amber),
                label: Text("Sales"),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.people_outline),
                selectedIcon: Icon(Icons.people, color: Colors.amber),
                label: Text("Clients"),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.local_shipping_outlined),
                selectedIcon: Icon(Icons.local_shipping, color: Colors.amber),
                label: Text("Suppliers"),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.bar_chart_outlined),
                selectedIcon: Icon(Icons.bar_chart, color: Colors.amber),
                label: Text("Reports"),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.security_outlined),
                selectedIcon: Icon(Icons.security, color: Colors.amber),
                label: Text("Users"),
              ),
            ],
          ),
          Expanded(
            child: Column(
              children: [
                AppBar(
                  title: Text(titles[selectedIndex]),
                  backgroundColor: Colors.white,
                  elevation: 1,
                  centerTitle: false,
                ),
                Expanded(child: screens[selectedIndex]),
              ],
            ),
          ),
        ],
      ),  in the right ways ?
    );
  }
}
