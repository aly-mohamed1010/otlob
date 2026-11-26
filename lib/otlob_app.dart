import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:otlob/details_view.dart';
import 'package:otlob/features/auth/auth_view.dart';
import 'package:otlob/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:otlob/features/presentation/cubit/products_cubit.dart';
import 'package:otlob/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:otlob/features/profile/presentation/views/profile_view.dart';
import 'package:otlob/features/settings/presentation/cubit/theme_cubit.dart';
import 'package:otlob/nav_bar_view.dart';

class Otlob extends StatelessWidget {
  const Otlob({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      splitScreenMode: true,
      minTextAdapt: true,
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => ProductsCubit()..getAllProducts()),
          BlocProvider(create: (context) => CartCubit()),
          BlocProvider(create: (context) => ThemeCubit()),
        ],
        child: BlocBuilder<ThemeCubit, ThemeState>(
          builder: (context, themeState) {
            return MaterialApp(
              routes: {
                ProfileView.routeName: (context) => BlocProvider<ProfileCubit>(
                      create: (context) => ProfileCubit()..getProfileData(),
                      child: ProfileView(),
                    ),
                '/': (context) => AuthView(),
                '/nav': (context) => NavBarView(),
                ProductDetailsView.routeName: (context) => ProductDetailsView(),
              },
              title: 'Otlob',
              debugShowCheckedModeBanner: false,
              themeMode: context.read<ThemeCubit>().themeMode,
              theme: ThemeData(
                brightness: Brightness.light,
                primaryColor: const Color(0xffD61355),
                colorScheme: ColorScheme.fromSeed(
                  seedColor: const Color(0xffD61355),
                  brightness: Brightness.light,
                ),
                scaffoldBackgroundColor: const Color(0xFFFAFAFA),
                appBarTheme: const AppBarTheme(
                  backgroundColor: Colors.white,
                  elevation: 0,
                  foregroundColor: Colors.black,
                ),
                useMaterial3: true,
              ),
              darkTheme: ThemeData(
                brightness: Brightness.dark,
                primaryColor: const Color(0xffD61355),
                colorScheme: ColorScheme.fromSeed(
                  seedColor: const Color(0xffD61355),
                  brightness: Brightness.dark,
                ),
                scaffoldBackgroundColor: const Color(0xFF121212),
                appBarTheme: const AppBarTheme(
                  backgroundColor: Color(0xFF1E1E1E),
                  elevation: 0,
                  foregroundColor: Colors.white,
                ),
                cardColor: const Color(0xFF1E1E1E),
                useMaterial3: true,
              ),
            );
          },
        ),
      ),
    );
  }
}
