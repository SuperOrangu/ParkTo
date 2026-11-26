import 'package:material_ui/material_ui.dart';

import 'screens/root_screen.dart';
import 'services/favorites_service.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FavoritesService.instance.init();
  runApp(const ParkToApp());
}

class ParkToApp extends StatelessWidget {
  const ParkToApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ParkTo',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system, // segue l'impostazione del telefono
      home: const RootScreen(),
    );
  }
}