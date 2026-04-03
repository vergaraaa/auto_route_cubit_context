import 'package:auto_route/auto_route.dart';
import 'package:auto_route_cubit_context/core/router/router.dart';
import 'package:auto_route_cubit_context/core/state/state.dart';
import 'package:auto_route_cubit_context/features/dashboard/state/state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AutoTabsScaffold(
      routes: const [
        HomeTabRoute(),
        SearchTabRoute(),
        CreatePostTabRoute(),
        NotificationsTabRoute(),
        ProfileTabRoute(),
      ],
      bottomNavigationBuilder: (_, tabsRouter) {
        return BottomNavigationBar(
          currentIndex: tabsRouter.activeIndex,
          onTap: tabsRouter.setActiveIndex,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(label: 'Home', icon: Icon(Icons.home)),
            BottomNavigationBarItem(label: 'Search', icon: Icon(Icons.search)),
            BottomNavigationBarItem(label: 'Post', icon: Icon(Icons.add_box)),
            BottomNavigationBarItem(
              label: 'Alerts',
              icon: Icon(Icons.notifications),
            ),
            BottomNavigationBarItem(label: 'Profile', icon: Icon(Icons.person)),
          ],
        );
      },
    );
  }
}

@RoutePage()
class HomeTabPage extends StatelessWidget {
  const HomeTabPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    body: Center(
      child: ElevatedButton(
        onPressed: () => context.router.push(CouponsRoute()),
        child: const Text('View Coupons'),
      ),
    ),
  );
}

@RoutePage()
class SearchTabPage extends StatelessWidget {
  const SearchTabPage({super.key});
  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: Text('Search')));
}

@RoutePage()
class CreatePostTabPage extends StatelessWidget {
  const CreatePostTabPage({super.key});
  @override
  Widget build(BuildContext context) =>
      const Scaffold(body: Center(child: Text('Post')));
}

@RoutePage()
class NotificationsTabPage extends StatelessWidget {
  const NotificationsTabPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = context.watch<SettingsCubit>().state.isDarkMode;

    return Scaffold(
      appBar: AppBar(title: const Text('Alerts')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'App Preferences',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            SwitchListTile(
              title: const Text('Dark Mode'),
              subtitle: const Text('Toggle the global dashboard theme'),
              value: isDarkMode,
              onChanged: (bool newValue) {
                context.read<SettingsCubit>().toggleTheme();
              },
              secondary: Icon(isDarkMode ? Icons.dark_mode : Icons.light_mode),
            ),
          ],
        ),
      ),
    );
  }
}

@RoutePage()
class ProfileTabPage extends StatelessWidget {
  const ProfileTabPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Center(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
          ),
          onPressed: () => context.read<AuthenticationCubit>().logout(),
          child: const Text('Logout'),
        ),
      ),
    );
  }
}
