import 'package:ecommerce_c19/core/di/di.dart';
import 'package:ecommerce_c19/core/shared_pref_utils/shared_pref_utils.dart';
import 'package:ecommerce_c19/core/theme/app_theme.dart';
import 'package:ecommerce_c19/features/auth/ui/screens/login/login_screen.dart';
import 'package:ecommerce_c19/features/cart/ui/cart/cubit/cart_cubit.dart';
import 'package:ecommerce_c19/features/commerce/ui/screens/main_tabs_screen/main_tabs_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// Widget -> ViewModel -> Usecase -> Repository -> RemoteDataSource

// extension BuildContextExtension on BuildContext{
//   get double height{
//     return  MediaQuery.of(this).size.height;
// }
// }
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  SharedPrefUtils prefUtils = getIt();
  String? token = await prefUtils.getToken();
  runApp(BlocProvider(
      create: (_) => getIt<CartCubit>(),
      child: MyApp(isLoggedIn: token?.isNotEmpty ?? false)));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;

  const MyApp({super.key, this.isLoggedIn = false});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    // MediaQuery.of(context).size.height
    //context.height
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: isLoggedIn ? const MainTabsScreen() : const LoginScreen(),
    );
  }
}

// DART BASICS(data types - loops - arrays - functions)
// OOP(Encapsulation - Inheritance - Polymorphism - abstraction)
// SOLID
// Data structures
// Algorithims
// Design patterns(gang of four)
//
// async programming - Streaming -> Event loop
//
// Firebase(Crashlytics - Analytics- app disturbtion - auth - firestore - storage - cloud messaging)
//
// Framework: Flutter
// Widgets -(stateless - stateful - inherited widgets)
// Animation
// statemangments(Bloc - provider - cubit - riverpod - getx)
// Local storage(Shared pref - hive - sqlflite - isar);
// Networking(http - dio - retrofit)
// platform channels
// Clean arch(ui - domain - data) - mvvm - mvi - di - repo
// Testing(Unit - integration - ui) - Objects mocking
// CI/CD(Fast lane - github actions - gitlab ci cd - azure pipelines)
// isolates
//
// Reverse engineering
// SSL Pinning -> Man in the middle
// Jail break root detection
//
