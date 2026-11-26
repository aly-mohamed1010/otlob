import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:otlob/core/utils/app_assets.dart';
import 'package:otlob/features/cart/presentation/views/cart_view.dart';
import 'package:otlob/features/presentation/views/home_view.dart';
import 'package:otlob/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:otlob/features/profile/presentation/views/profile_view.dart';
import 'package:otlob/features/settings/presentation/views/settings_view.dart';

class NavBar extends StatefulWidget {
  const NavBar({super.key});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  int currentIndex = 0;
  List<Widget> pages = [
    HomeView(),
    CartView(),
    BlocProvider(
      create: (context) => ProfileCubit()..getProfileData(),
      child: ProfileView(),
    ),
    SettingsView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(20.r)),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withValues(alpha: 0.5),
                spreadRadius: 2,
                blurRadius: 5,
                offset: const Offset(0, 3),
              ),
            ],
          ),

          child: ClipRRect(
            borderRadius: BorderRadius.circular(20.r),
            child: BottomNavigationBar(
              selectedItemColor: Colors.red,
              selectedIconTheme: IconThemeData(color: Colors.red),

              currentIndex: currentIndex,
              onTap: (value) {
                currentIndex = value;
                setState(() {});
              },

              backgroundColor: Colors
                  .transparent,
              elevation: 0,

              type: BottomNavigationBarType
                  .fixed,
              items: [
                BottomNavigationBarItem(
                  icon: Image.asset(AppAssets.homeIcon),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Image.asset(AppAssets.shoppingCartIcon),
                  label: 'Cart',
                ),
                BottomNavigationBarItem(
                  activeIcon: Image.asset(
                    AppAssets.profileIcon,
                    color: Colors.red,
                  ),
                  icon: Image.asset(AppAssets.profileIcon),
                  label: 'Profile',
                ),
                BottomNavigationBarItem(
                  activeIcon: Image.asset(
                    AppAssets.chatIcon,
                    color: Colors.red,
                  ),
                  icon: Image.asset(AppAssets.chatIcon),
                  label: 'Settings',
                ),
              ],
            ),
          ),
        ),
      ),
      body: pages[currentIndex],
    );
  }
}
