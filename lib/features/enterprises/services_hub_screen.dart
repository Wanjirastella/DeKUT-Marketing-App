import 'package:flutter/material.dart';
import 'dekutes_screen.dart';
import 'dekut_farm_screen.dart';

class ServicesHubScreen extends StatelessWidget {
  const ServicesHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          Container(
            color: const Color(0xFF006432),
            child: const TabBar(
              indicatorColor: Color(0xFFFFC107),
              indicatorWeight: 3,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white70,
              tabs: [
                Tab(icon: Icon(Icons.storefront), text: 'DeKUTes'),
                Tab(icon: Icon(Icons.agriculture), text: 'DeKUT Farm'),
              ],
            ),
          ),
          const Expanded(
            child: TabBarView(
              children: [
                DekutesScreen(),
                DekutFarmScreen(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}