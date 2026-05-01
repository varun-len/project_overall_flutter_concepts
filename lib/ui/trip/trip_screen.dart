import 'package:all_concepts_practice/ui/routing/navigation_stack_item.dart';
import 'package:all_concepts_practice/ui/routing/stack.dart';
import 'package:all_concepts_practice/framework/controller/trip_controller.dart';
import 'package:all_concepts_practice/ui/trip/helper/trip_card.dart';
import 'package:all_concepts_practice/ui/util/widgets/common_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:responsive_builder/responsive_builder.dart';

class TripScreen extends ConsumerWidget {
  const TripScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.watch(tripControllerProvider);
    final tripState = controller.tripState;
    final navStack = ref.read(navigationStackController);

    return Scaffold(
      appBar: AppBar(
        title: CommonText(
          title: 'trips'.tr(),
          fontSize: 20,
          fontWeight: FontWeight.bold,
          clrFont: Colors.white,
        ),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          PopupMenuButton<Locale>(
            icon: const Icon(Icons.language, color: Colors.white),
            onSelected: (Locale locale) {
              context.setLocale(locale);
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: const Locale('en'),
                child: Text('english'.tr()),
              ),
              PopupMenuItem(
                value: const Locale('ar'),
                child: Text('arabic'.tr()),
              ),
              PopupMenuItem(
                value: const Locale('hi'),
                child: Text('hindi'.tr()),
              ),
              PopupMenuItem(
                value: const Locale('gu'),
                child: Text('gujarati'.tr()),
              ),
              PopupMenuItem(
                value: const Locale('mr'),
                child: Text('marathi'.tr()),
              ),
            ],
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Colors.deepPurple),
              child: Center(
                child: CommonText(
                  title: 'menu'.tr(),
                  clrFont: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            _buildDrawerItem(
              context,
              icon: Icons.list,
              title: 'trips'.tr(),
              onTap: () {
                Navigator.pop(context);
                navStack.pushAndRemoveAll(const NavigationStackItem.tripList());
              },
            ),
            _buildDrawerItem(
              context,
              icon: Icons.person,
              title: 'profile'.tr(),
              onTap: () {
                Navigator.pop(context);
                navStack.push(const NavigationStackItem.profile());
              },
            ),
            _buildDrawerItem(
              context,
              icon: Icons.notifications,
              title: 'notifications'.tr(),
              onTap: () {
                Navigator.pop(context);
                navStack.push(const NavigationStackItem.notifications());
              },
            ),
            _buildDrawerItem(
              context,
              icon: Icons.settings,
              title: 'settings'.tr(),
              onTap: () {
                Navigator.pop(context);
                navStack.push(const NavigationStackItem.settings());
              },
            ),
          ],
        ),
      ),
      body: tripState.isLoading
          ? const Center(child: CircularProgressIndicator())
          : tripState.request != null
              ? _buildErrorWidget(tripState.request.toString(), controller)
              : tripState.success == null || tripState.success!.isEmpty
                  ? _buildEmptyWidget(controller)
                  : ResponsiveBuilder(
                      builder: (context, sizingInformation) {
                        int crossAxisCount = 1;
                        double childAspectRatio = 1.2;

                        if (sizingInformation.deviceScreenType == DeviceScreenType.desktop) {
                          crossAxisCount = 3;
                          childAspectRatio = 1.6;
                        } else if (sizingInformation.deviceScreenType == DeviceScreenType.tablet) {
                          crossAxisCount = 2;
                          childAspectRatio = 1.4;
                        }

                        return RefreshIndicator(
                          onRefresh: () => controller.onRefresh(),
                          child: GridView.builder(
                            padding: const EdgeInsets.all(16),
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: crossAxisCount,
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 16,
                              childAspectRatio: childAspectRatio,
                            ),
                            itemCount: tripState.success!.length,
                            itemBuilder: (context, index) {
                              return TripCard(trip: tripState.success![index]);
                            },
                          ),
                        );
                      },
                    ),
    );
  }

  Widget _buildErrorWidget(String error, TripController controller) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 60, color: Colors.red),
            const SizedBox(height: 16),
            CommonText(
              title: 'something_went_wrong'.tr(),
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
            const SizedBox(height: 8),
            CommonText(
              title: error,
              textAlign: TextAlign.center,
              clrFont: Colors.grey,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => controller.getTrips(),
              icon: const Icon(Icons.refresh),
              label: Text('try_again'.tr()),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyWidget(TripController controller) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.beach_access_outlined, size: 60, color: Colors.grey),
          const SizedBox(height: 16),
          CommonText(
            title: 'no_trips_found'.tr(),
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
          const SizedBox(height: 24),
          TextButton.icon(
            onPressed: () => controller.getTrips(),
            icon: const Icon(Icons.refresh),
            label: Text('refresh'.tr()),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(BuildContext context,
      {required IconData icon, required String title, required VoidCallback onTap}) {
    return ListTile(
      leading: Icon(icon, color: Colors.deepPurple),
      title: CommonText(title: title),
      onTap: onTap,
    );
  }
}
