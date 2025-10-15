abstract class AppRoutePath {
  const AppRoutePath();
}

class HomePath extends AppRoutePath {
  const HomePath();
  @override
  String toString() => '/';
}

class AddHomeworkPath extends AppRoutePath {
  const AddHomeworkPath();
  @override
  String toString() => '/add';
}
