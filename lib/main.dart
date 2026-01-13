import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/cart_provider.dart';
import 'providers/wishlist_provider.dart';
import 'providers/address_provider.dart';
import 'screens/main_screen.dart';
import 'screens/location_selection_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => CartProvider()),
        ChangeNotifierProvider(create: (context) => WishlistProvider()),
        ChangeNotifierProvider(create: (context) => AddressProvider()),
      ],
      child: OziCloneApp(),
    ),
  );
}

class OziCloneApp extends StatelessWidget {
  const OziCloneApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OZi Clone',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // OZI's TRUE COLOR - Deep Magenta/Rose!
        primaryColor: Color(0xFFAD1457),
        scaffoldBackgroundColor: Color(0xFFE3F2FD),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color(0xFFAD1457),
          primary: Color(0xFFAD1457),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFFAD1457),
            foregroundColor: Colors.white,
          ),
        ),
      ),
      home: LocationSelectionScreen(),
    );
  }
}