import 'package:material_ui/material_ui.dart';

/// For buttons whose page is not built yet. Replace each call with real
/// navigation, and delete this file when nothing uses it.
void showComingSoon(BuildContext context) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(const SnackBar(content: Text('Coming soon')));
}
