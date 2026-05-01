import 'package:all_concepts_practice/framework/di/injection.dart';
import 'package:all_concepts_practice/ui/routing/delegate.dart';
import 'package:all_concepts_practice/ui/routing/parser.dart';
import 'package:all_concepts_practice/ui/routing/stack.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();
  await Hive.openBox('user');

  // Initialize Dependency Injection
  configureInjection();

  runApp(
    EasyLocalization(
      supportedLocales: const [
        Locale('en'),
        Locale('ar'),
        Locale('hi'),
        Locale('gu'),
        Locale('mr'),
      ],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      startLocale: const Locale('en'),
      child: const ProviderScope(child: MyApp()),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stack = ref.watch(navigationStackController);

    return MaterialApp.router(
      title: 'Trip Management',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      routerDelegate: getIt<MainRouterDelegate>(param1: stack),
      routeInformationParser: getIt<MainRouterInformationParser>(
        param1: ref,
        param2: context,
      ),
    );
  }
}
