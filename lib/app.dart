import 'package:flutter/material.dart';
import 'bloc/homework_bloc.dart';
import 'router/app_router.dart';

class HomeworkProvider extends InheritedWidget {
  final HomeworkBloc bloc;
  const HomeworkProvider({Key? key, required this.bloc, required Widget child}) : super(key: key, child: child);

  static HomeworkBloc of(BuildContext context) {
    final p = context.dependOnInheritedWidgetOfExactType<HomeworkProvider>();
    assert(p != null, 'HomeworkProvider not found in context');
    return p!.bloc;
  }

  @override
  bool updateShouldNotify(covariant HomeworkProvider oldWidget) => bloc != oldWidget.bloc;
}

class RouterProvider extends InheritedWidget {
  final AppRouter router;
  const RouterProvider({Key? key, required this.router, required Widget child}) : super(key: key, child: child);

  static AppRouter of(BuildContext context) {
    final p = context.dependOnInheritedWidgetOfExactType<RouterProvider>();
    assert(p != null, 'RouterProvider not found in context');
    return p!.router;
  }

  @override
  bool updateShouldNotify(covariant RouterProvider oldWidget) => router != oldWidget.router;
}

class HomeworkAppBootstrap extends StatefulWidget {
  const HomeworkAppBootstrap({super.key});
  @override
  State<HomeworkAppBootstrap> createState() => _HomeworkAppBootstrapState();
}

class _HomeworkAppBootstrapState extends State<HomeworkAppBootstrap> {
  late final HomeworkBloc _bloc;
  late final AppRouter _router;

  @override
  void initState() {
    super.initState();
    _bloc = HomeworkBloc();
    _router = AppRouter();
  }

  @override
  void dispose() {
    _bloc.dispose();
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return HomeworkProvider(
      bloc: _bloc,
      child: RouterProvider(
        router: _router,
        child: MaterialApp.router(
          debugShowCheckedModeBanner: false,
          title: 'Homework Tracker',
          theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
          routeInformationParser: _router.routeInformationParser,
          routerDelegate: _router.routerDelegate,
          backButtonDispatcher: RootBackButtonDispatcher(),
        ),
      ),
    );
  }
}
