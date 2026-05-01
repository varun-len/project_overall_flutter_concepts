import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:injectable/injectable.dart';
import 'package:all_concepts_practice/ui/routing/navigation_stack_item.dart';
import 'package:all_concepts_practice/ui/routing/navigation_stack_keys.dart';
import 'package:all_concepts_practice/ui/routing/stack.dart';
import 'package:all_concepts_practice/framework/repository/Trip/model/tripModel.dart';

@injectable
class MainRouterInformationParser extends RouteInformationParser<NavigationStack> {
  WidgetRef ref;
  BuildContext context;

  MainRouterInformationParser(@factoryParam this.ref, @factoryParam this.context);

  @override
  Future<NavigationStack> parseRouteInformation(RouteInformation routeInformation) async {
    final Uri uri = routeInformation.uri;
    final items = <NavigationStackItem>[];

    if (uri.pathSegments.isEmpty) {
      items.add(const NavigationStackItem.splash());
    } else {
      bool unknownSegmentFound = false;
      for (int i = 0; i < uri.pathSegments.length; i++) {
        final segment = uri.pathSegments[i];

        if (segment == Keys.splash) {
          if (!items.any((item) => item is NavigationStackItemSplashPage)) {
            items.add(const NavigationStackItem.splash());
          }
        } else if (segment == Keys.login) {
          if (!items.any((item) => item is NavigationStackItemLoginPage)) {
            items.add(const NavigationStackItem.login());
          }
        } else if (segment == Keys.tripList) {
          if (!items.any((item) => item is NavigationStackItemTripListPage)) {
            items.add(const NavigationStackItem.tripList());
          }
        } else if (segment == Keys.tripDetail) {
          String? uuid;
          if (i + 1 < uri.pathSegments.length) {
            uuid = uri.pathSegments[i + 1];
            i++; 
          }
          items.add(NavigationStackItem.tripDetail(trip: TripData(uuid: uuid)));
        } else if (segment == Keys.profile) {
          if (!items.any((item) => item is NavigationStackItemProfilePage)) {
            items.add(const NavigationStackItem.profile());
          }
        } else if (segment == Keys.settings) {
          if (!items.any((item) => item is NavigationStackItemSettingsPage)) {
            items.add(const NavigationStackItem.settings());
          }
        } else if (segment == Keys.notifications) {
          if (!items.any((item) => item is NavigationStackItemNotificationsPage)) {
            items.add(const NavigationStackItem.notifications());
          }
        } else if (segment == Keys.error) {
          items.add(const NavigationStackItem.error());
        } else {
          // If we encounter an unknown segment, we stop and show error
          unknownSegmentFound = true;
          break;
        }
      }
      
      if (unknownSegmentFound) {
        items.clear();
        items.add(const NavigationStackItem.error());
      }
    }

    if (items.isEmpty) {
      items.add(const NavigationStackItem.splash());
    }

    return NavigationStack(items);
  }

  @override
  RouteInformation? restoreRouteInformation(NavigationStack configuration) {
    if (configuration.items.isEmpty) return RouteInformation(uri: Uri.parse('/'));

    final segments = <String>[];
    for (var item in configuration.items) {
      item.when(
        splash: () => segments.add(Keys.splash),
        error: () => segments.add(Keys.error),
        login: () => segments.add(Keys.login),
        tripList: () => segments.add(Keys.tripList),
        tripDetail: (trip) {
          if (!segments.contains(Keys.tripList)) {
            segments.add(Keys.tripList);
          }
          segments.add(Keys.tripDetail);
          if (trip.uuid != null && trip.uuid!.isNotEmpty) {
            segments.add(trip.uuid!);
          }
        },
        profile: () => segments.add(Keys.profile),
        settings: () => segments.add(Keys.settings),
        notifications: () => segments.add(Keys.notifications),
      );
    }

    // Clean up redundant consecutive segments if any
    final resultSegments = <String>[];
    for (var segment in segments) {
      if (resultSegments.isEmpty || resultSegments.last != segment) {
        resultSegments.add(segment);
      }
    }

    return RouteInformation(uri: Uri.parse('/${resultSegments.join('/')}'));
  }
}
