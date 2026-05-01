import 'package:all_concepts_practice/framework/repository/Trip/model/tripModel.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'navigation_stack_item.freezed.dart';

@freezed
class NavigationStackItem with _$NavigationStackItem {
  const factory NavigationStackItem.splash() = NavigationStackItemSplashPage;
  const factory NavigationStackItem.error() = NavigationStackItemErrorPage;
  const factory NavigationStackItem.login() = NavigationStackItemLoginPage;
  const factory NavigationStackItem.tripList() = NavigationStackItemTripListPage;
  const factory NavigationStackItem.tripDetail({required TripData trip}) = NavigationStackItemTripDetailPage;
  const factory NavigationStackItem.profile() = NavigationStackItemProfilePage;
  const factory NavigationStackItem.settings() = NavigationStackItemSettingsPage;
  const factory NavigationStackItem.notifications() = NavigationStackItemNotificationsPage;
}
