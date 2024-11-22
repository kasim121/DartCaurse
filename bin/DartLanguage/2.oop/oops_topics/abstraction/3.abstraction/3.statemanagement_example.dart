/*

abstract class NavigationManager {
  void navigate(BuildContext context);
}
class LoginNavigation extends NavigationManager {
  @override
  void navigate(BuildContext context) {
    Navigator.pushNamed(context, '/login');
  }
}

class DashboardNavigation extends NavigationManager {
  @override
  void navigate(BuildContext context) {
    Navigator.pushNamed(context, '/dashboard');
  }
}
void main() {
  final NavigationManager navigation = DashboardNavigation();
  navigation.navigate(context); // Navigates to the dashboard
}

*/