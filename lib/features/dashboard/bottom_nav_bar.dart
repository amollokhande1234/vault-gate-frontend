// import 'package:flutter/material.dart';

// import '../../core/constants/app_colors.dart';
// import '../../main_exports.dart';

// class AppBottomNavBar extends StatelessWidget {
//   final int currentIndex;

//   const AppBottomNavBar({super.key, required this.currentIndex});

//   @override
//   Widget build(BuildContext context) {
//     return NavigationBar(
//       selectedIndex: currentIndex,
//       onDestinationSelected: (index) {
//         switch (index) {
//           case 0:
//             context.go('/home');
//             break;
//           case 1:
//             context.go('/vaults');
//             break;
//           case 2:
//             context.go('/notification');
//             break;
//           case 3:
//             context.go('/profile');
//             break;
//         }
//       },
//       destinations: const [
//         NavigationDestination(
//           icon: Icon(Icons.home_outlined),
//           selectedIcon: Icon(Icons.home),
//           label: 'Home',
//         ),
//         NavigationDestination(
//           icon: Icon(Icons.lock_outline),
//           selectedIcon: Icon(Icons.lock),
//           label: 'Vaults',
//         ),
//         NavigationDestination(
//           icon: Icon(Icons.notifications_active_outlined),
//           selectedIcon: Icon(Icons.notification_add_outlined),
//           label: 'Notification',
//         ),
//         NavigationDestination(
//           icon: Icon(Icons.person_outline),
//           selectedIcon: Icon(Icons.person),
//           label: 'Profile',
//         ),
//       ],
//     );
//   }
// }
import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../main_exports.dart';

class AppBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,

      child: Padding(
        padding: const EdgeInsets.fromLTRB(18, 0, 18, 20),

        child: Stack(
          clipBehavior: Clip.none,

          alignment: Alignment.topCenter,

          children: [
            /// NAV BAR
            Container(
              height: 78,

              padding: const EdgeInsets.symmetric(horizontal: 14),

              decoration: BoxDecoration(
                color: const Color(0xFFE7EFDE),

                borderRadius: BorderRadius.circular(32),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(.06),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),

              child: Row(
                children: [
                  Expanded(
                    child: _navItem(
                      context,
                      icon: Icons.home_rounded,
                      label: "Home",
                      route: "/home",
                      index: 0,
                    ),
                  ),

                  Expanded(
                    child: _navItem(
                      context,
                      icon: Icons.lock_outline_rounded,
                      label: "Vaults",
                      route: "/vaults",
                      index: 1,
                    ),
                  ),

                  /// CENTER SPACE
                  const SizedBox(width: 70),

                  Expanded(
                    child: _navItem(
                      context,
                      icon: Icons.notifications_none_rounded,
                      label: "Alerts",
                      route: "/notification",
                      index: 2,
                    ),
                  ),

                  Expanded(
                    child: _navItem(
                      context,
                      icon: Icons.person_outline_rounded,
                      label: "Profile",
                      route: "/profile",
                      index: 3,
                    ),
                  ),
                ],
              ),
            ),

            /// CENTER CREATE BUTTON
            Positioned(
              top: -18,

              child: GestureDetector(
                onTap: () {
                  context.push('/create-vault');
                },

                child: Container(
                  height: 64,
                  width: 64,

                  decoration: BoxDecoration(
                    color: AppColors.primary,

                    shape: BoxShape.circle,

                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(.35),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),

                  child: const Icon(
                    Icons.add_rounded,
                    color: Colors.white,
                    size: 32,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _navItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String route,
    required int index,
  }) {
    final bool isSelected = currentIndex == index;

    return InkWell(
      borderRadius: BorderRadius.circular(24),

      onTap: () {
        if (!isSelected) {
          onTap(index);
          // context.go(route);
        }
      },

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),

        padding: const EdgeInsets.symmetric(vertical: 8),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Icon(
              icon,
              color: isSelected ? AppColors.primary : AppColors.textSecondary,

              size: 24,
            ),

            const SizedBox(height: 4),

            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 250),

              style: TextStyle(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,

                color: isSelected ? AppColors.primary : AppColors.textSecondary,
              ),

              child: Text(label),
            ),
          ],
        ),
      ),
    );
  }
}
