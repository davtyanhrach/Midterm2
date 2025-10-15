import 'package:flutter/material.dart';
import 'app_route_path.dart';

import '../pages/homework_list_page.dart' as list_page;
import '../pages/add_homework_page.dart' as add_page;

/// Holds current path; widgets call these to navigate declaratively.
class AppRouteState extends ChangeNotifier {
  AppRoutePath _path = const HomePath();

  AppRoutePath get path => _path;

  void goHome() {
    if (_path is! HomePath) {
      _path = const HomePath();
      notifyListeners();
    }
  }

  void goAddHomework() {
    if (_path is! AddHomeworkPath) {
      _path = const AddHomeworkPath();
      notifyListeners();
    }
  }
}

class AppRouteInformationParser extends RouteInformationParser<AppRoutePath> {
  const AppRouteInformationParser();

  @override
  Future<AppRoutePath> parseRouteInformation(
      RouteInformation routeInformation) async {
    final uri = Uri.parse(routeInformation.location ?? '/');
    if (uri.pathSegments.isEmpty) return const HomePath();
    if (uri.pathSegments.length == 1 && uri.pathSegments[0] == 'add') {
      return const AddHomeworkPath();
    }
    return const HomePath();
  }

  @override
  RouteInformation? restoreRouteInformation(AppRoutePath configuration) {
    if (configuration is AddHomeworkPath) {
      return const RouteInformation(location: '/add');
    }
    return const RouteInformation(location: '/');
  }
}

class AppRouterDelegate extends RouterDelegate<AppRoutePath>
    with ChangeNotifier, PopNavigatorRouterDelegateMixin<AppRoutePath> {
  final AppRouteState state;

  AppRouterDelegate(this.state) {
    state.addListener(notifyListeners);
  }

  @override
  void dispose() {
    state.removeListener(notifyListeners);
    super.dispose();
  }

  @override
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  @override
  AppRoutePath get currentConfiguration => state.path;

  @override
  Future<void> setNewRoutePath(AppRoutePath configuration) async {
    if (configuration is AddHomeworkPath) {
      state.goAddHomework();
    } else {
      state.goHome();
    }
  }

  @override
  Widget build(BuildContext context) {
    final pagesList = <Page<void>>[];

    // Home is always present
    pagesList.add(
      MaterialPage<void>(
        key: const ValueKey('home'),
        child: const list_page.HomeworkListPage(),
      ),
    );

    if (state.path is AddHomeworkPath) {
      pagesList.add(
        MaterialPage<void>(
          key: const ValueKey('add'),
          child: const add_page.AddHomeworkPage(),
        ),
      );
    }

    return Navigator(
      key: navigatorKey,
      pages: pagesList,
      onPopPage: (route, result) {
        if (!route.didPop(result)) return false;
        if (state.path is AddHomeworkPath) state.goHome();
        return true;
      },
    );
  }
}

/// Public facade for MaterialApp.router
class AppRouter {
  final AppRouteState _state = AppRouteState();
  late final AppRouterDelegate routerDelegate = AppRouterDelegate(_state);
  late final AppRouteInformationParser routeInformationParser =
  const AppRouteInformationParser();

  // Helpers for widgets (via RouterProvider)
  void goHome() => _state.goHome();
  void goAdd() => _state.goAddHomework();

  void dispose() {
    routerDelegate.dispose();
  }
}
