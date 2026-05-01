 import '../../framework/util/extension/string_extension.dart';

class Keys {
  Keys._();

  static Keys keys = Keys._();

  static String get splash => 'splash'.endPointEncrypt;
  static String get error => 'error'.endPointEncrypt;
  static String get login => 'auth'.endPointEncrypt;
  static String get tripList => 'trip_list'.endPointEncrypt;
  static String get tripDetail => 'trip_detail'.endPointEncrypt;
  static String get profile => 'profile'.endPointEncrypt;
  static String get settings => 'settings'.endPointEncrypt;
  static String get notifications => 'notifications'.endPointEncrypt;
}

class NavigationStackKeyMapper {
  NavigationStackKeyMapper._();

  static Map<String, String> keyValueMapper = {
    Keys.splash: 'Splash',
    Keys.error: 'Error',
    Keys.login: 'Login',
    Keys.tripList: 'Trips',
    Keys.tripDetail: 'Trip Detail',
    Keys.profile: 'Profile',
    Keys.settings: 'Settings',
    Keys.notifications: 'Notifications',
  };

  static value(String key) => keyValueMapper[key] ?? '';
}
