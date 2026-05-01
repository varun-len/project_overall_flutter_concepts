import 'package:all_concepts_practice/ui/splash/splash.dart';
import 'package:all_concepts_practice/ui/trip/trip_screen.dart';
import 'package:all_concepts_practice/ui/trip/trip_detail_screen.dart';
import 'package:all_concepts_practice/ui/util/app_enum.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:injectable/injectable.dart';
import 'package:all_concepts_practice/ui/error/error_404.dart';
import 'package:all_concepts_practice/ui/routing/navigation_stack_item.dart';
import 'package:all_concepts_practice/ui/routing/navigation_stack_keys.dart';
import 'package:all_concepts_practice/ui/routing/no_animation_route.dart';
import 'package:all_concepts_practice/ui/routing/stack.dart';

final globalNavigatorKey = GlobalKey<NavigatorState>();

@injectable
class MainRouterDelegate extends RouterDelegate<NavigationStack> with ChangeNotifier, PopNavigatorRouterDelegateMixin {
  final NavigationStack stack;

  @override
  void dispose() {
    stack.removeListener(notifyListeners);
    super.dispose();
  }

  MainRouterDelegate(@factoryParam this.stack) : super() {
    stack.addListener(notifyListeners);
  }

  @override
  final navigatorKey = globalNavigatorKey;

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, ref, child) {
        return Navigator(
          key: navigatorKey,
          pages: _pages(ref),
          onPopPage: (route, result) {
            if (!route.didPop(result)) {
              return false;
            }
            if (stack.items.length == 1) return false;
            if (stack.items.isEmpty) return false;
            stack.pop();
            return true;
          },
        );
      },
    );
  }

  List<Page> _pages(WidgetRef ref) => stack.items.map((e) {
      return buildPageFromNavigationItem(e);
  }).toList();

  Page buildPageFromNavigationItem(NavigationStackItem item) {
    return item.when(
      splash: () => NoAnimationPage(child: const Splash(), key: ValueKey(Keys.splash)),
      error: () => NoAnimationPage(child: Error404(errorType: ErrorType.error404), key: ValueKey(Keys.error)),
      login: () => NoAnimationPage(child: const Splash(), key: ValueKey(Keys.login)),
      tripList: () => NoAnimationPage(child: const TripScreen(), key: ValueKey(Keys.tripList)),
      tripDetail: (trip) => NoAnimationPage(child: TripDetailScreen(trip: trip), key: ValueKey(Keys.tripDetail)),
      profile: () => NoAnimationPage(child: const SampleScreen(title: 'Profile'), key: ValueKey(Keys.profile)),
      settings: () => NoAnimationPage(child: const SampleScreen(title: 'Settings'), key: ValueKey(Keys.settings)),
      notifications: () => NoAnimationPage(child: const SampleScreen(title: 'Notifications'), key: ValueKey(Keys.notifications)),
    );
  }

  @override
  NavigationStack get currentConfiguration => stack;

  @override
  Future<void> setNewRoutePath(NavigationStack configuration) async {
    stack.items = configuration.items;
  }
}

class SampleScreen extends StatelessWidget {
  final String title;
  const SampleScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text('$title Screen')),
    );
  }
}
