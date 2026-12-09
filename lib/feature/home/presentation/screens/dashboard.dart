
import 'package:crystal_navigation_bar/crystal_navigation_bar.dart';
import 'package:gecko/core/common/app_image_key.dart';
import 'package:material_ui/material_ui.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,

      body: IndexedStack(
        index: currentIndex,
        children: const [
          Center(child: Text('Home')),
          Center(child: Text('Search')),
        ],
      ),

      bottomNavigationBar: CrystalNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        unselectedItemColor: Colors.white70,
        backgroundColor: Colors.black.withValues(alpha: 0.35),
        borderWidth: 2,
        outlineBorderColor: Colors.white,
        items: [
          CrystalNavigationBarItem.custom(
            icon: CrystalNavIcon.svg(AppImageKey.home),
            unselectedIcon: CrystalNavIcon.svg(AppImageKey.home),
            selectedColor: Colors.white,
            label: 'Home',
          ),
          CrystalNavigationBarItem(
            icon: Icons.search,
            unselectedIcon: Icons.search_outlined,
            selectedColor: Colors.white,
            label: 'Search',
          ),
        ],
      ),
    );
  }
}
