import 'package:flutter/material.dart';
import "../widget/banner_carousel.dart";
import "../widget/service_card.dart";

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      // appBar: AppBar(
      //   title: const Text('SBI Bank'),
      //   backgroundColor: Colors.blue[900],
      //   foregroundColor: Colors.white,
      // ),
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