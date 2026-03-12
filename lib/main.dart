import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nikepro/gpaysplash.dart';
import 'package:nikepro/maindash.dart';
import 'package:nikepro/status.dart';
import 'package:provider/provider.dart';
import 'package:nikepro/favourites.dart';
import 'package:nikepro/bagprovider.dart';
import 'package:nikepro/splashScreen.dart';


import 'order provider.dart';
import 'order.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => Favourites()),
        ChangeNotifierProvider(create: (context) => BagProvider()),
        ChangeNotifierProvider(create: (context) => OrderProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Nike App',
      theme: ThemeData(
        textTheme: GoogleFonts.interTextTheme(),
        scaffoldBackgroundColor: Colors.black,
      ),
      home: DashboardPage(),
      routes: {
        '/order-confirmation': (context) => const OrderConfirmationSplash(),
        '/delivery-status': (context) => const DeliveryStatusPage(),
      },
    );
  }
}