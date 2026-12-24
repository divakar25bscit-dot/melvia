import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'providers/favorites_provider.dart';
import 'providers/instrument_provider.dart';
import 'services/favorites_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
    ),
  );

  final favoritesService = await FavoritesService.create();
  final favoritesProvider = FavoritesProvider(favoritesService);
  await favoritesProvider.load();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<FavoritesProvider>.value(value: favoritesProvider),
        ChangeNotifierProvider<InstrumentProvider>(
          create: (_) => InstrumentProvider(),
        ),
      ],
      child: const MelviaApp(),
    ),
  );
}

