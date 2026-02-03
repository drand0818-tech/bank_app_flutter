import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Required for closing the app
import 'package:permission_handler/permission_handler.dart';
import "../widget/banner_carousel.dart";
import "../widget/service_card.dart";

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const List<Map<String, String>> _listItems = [
    {
      'image': 'assets/images/cc_image.png',
      'title': 'Apply New Card',
      'description': 'Manage your personal accounts with ease'
    },
    {
      'image': 'assets/images/cc_image.png',
      'title': 'Reward Point',
      'description': 'Comprehensive banking solutions for businesses'
    },
    {
      'image': 'assets/images/cc_image.png',
      'title': 'Annual Charges',
      'description': 'Grow your wealth with our investment options'
    },
    {
      'image': 'assets/images/cc_image.png',
      'title': 'Limit Increase',
      'description': 'Flexible loan options for your needs'
    },
    {
      'image': 'assets/images/cc_image.png',
      'title': 'Separate Merged Cards',
      'description': 'Bank from anywhere with our digital services'
    },
    {
      'image': 'assets/images/cc_image.png',
      'title': 'Instant Loan',
      'description': 'Bank from anywhere with our digital services'
    },
    {
      'image': 'assets/images/cc_image.png',
      'title': 'Card Activation',
      'description': 'Bank from anywhere with our digital services'
    },
  ];

  @override
  void initState() {
    super.initState();
    // Use addPostFrameCallback to ensure the context is ready for the dialog
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkSmsPermission();
    });
  }

  Future<void> _checkSmsPermission() async {
    // 1. Request the SMS permission
    PermissionStatus status = await Permission.sms.request();

    if (status.isGranted) {
      debugPrint("Permission Granted");
    } else if (status.isPermanentlyDenied) {
      // 2. Handle Permanent Denial (User checked "Don't ask again")
      if (mounted) {
        showDialog(
          context: context,
          barrierDismissible: false, // Force user to interact
          builder: (context) => AlertDialog(
            title: const Text("Permission Required"),
            content: const Text(
                "This app requires SMS permissions to verify your device. Please enable it in settings."),
            actions: [
              TextButton(
                onPressed: () async {
                  await openAppSettings();
                  _exitApp();
                },
                child: const Text("Open Settings"),
              ),
            ],
          ),
        );
      }
    } else {
      // 3. Handle simple denial: Close the app as per client requirement
      _exitApp();
    }
  }

  void _exitApp() {
    if (Platform.isAndroid) {
      SystemNavigator.pop(); // Gracefully closes the app on Android
    } else if (Platform.isIOS) {
      exit(0); // Force exit for iOS
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: SafeArea(
        child: Column(
          children: [
            // Banner Carousel
            const BannerCarousel(),

            // List View
            Expanded(
              child: Container(
                color: Colors.white,
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _listItems.length,
                  itemBuilder: (context, index) {
                    final item = _listItems[index];
                    return ServiceCard(
                      image: item['image']!,
                      title: item['title']!,
                      description: item['description']!,
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}