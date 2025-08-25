// home_screen.dart

import 'package:flutter/material.dart';
import 'package:ujjwal_assignment/theme/home_screen_theme.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FlutterTheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 24.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: FlutterTheme.iconBackground,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Icon(Icons.menu, color: Colors.white, size: 30),
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'Hello Ujjwal',
                              style: FlutterTheme.headerTitle,
                              textAlign: TextAlign.left,
                            ),
                          ),
                          SizedBox(height: 2),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'Take care of your plants',
                              style: FlutterTheme.headerSubtitle,
                              textAlign: TextAlign.left,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: FlutterTheme.cartBackground,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Icon(
                          Icons.shopping_cart_outlined,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 28),
                Container(
                  height: 48,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x0A000000),
                        blurRadius: 12,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      SizedBox(width: 16),
                      Icon(Icons.search, color: Color(0xFFB6B6B6), size: 24),
                      SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          style: FlutterTheme.searchText,
                          textAlignVertical: TextAlignVertical.center,
                          decoration: InputDecoration(
                            hintText: 'Search',
                            hintStyle: FlutterTheme.searchHint,
                            border: InputBorder.none,
                            isCollapsed: true,
                            contentPadding: EdgeInsets.symmetric(vertical: 14),
                          ),
                        ),
                      ),
                      Icon(Icons.mic, color: Color(0xFFB6B6B6), size: 24),
                      SizedBox(width: 16),
                    ],
                  ),
                ),
                SizedBox(height: 32),
                Text(
                  'Recently Viewed',
                  style: FlutterTheme.sectionTitle,
                  textAlign: TextAlign.left,
                ),
                SizedBox(height: 18),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: Color(0xFFF8F6F3),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Image.asset(
                            'assets/image3.png',
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      SizedBox(width: 14),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Orchid Cactus',
                            style: FlutterTheme.productName,
                            textAlign: TextAlign.left,
                          ),
                          SizedBox(height: 3),
                          Text(
                            'Indoor Plant',
                            style: FlutterTheme.productType,
                            textAlign: TextAlign.left,
                          ),
                        ],
                      ),
                      SizedBox(width: 24),
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: Color(0xFFE9FBF0),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Image.asset(
                            'assets/image2.png',
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      SizedBox(width: 14),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Haworthia',
                            style: FlutterTheme.productName,
                            textAlign: TextAlign.left,
                          ),
                          SizedBox(height: 3),
                          Text(
                            'Indoor Plant',
                            style: FlutterTheme.productType,
                            textAlign: TextAlign.left,
                          ),
                        ],
                      ),
                      SizedBox(width: 16), // Add some padding at the end
                    ],
                  ),
                ),
                SizedBox(height: 34),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Column(
                      children: [
                        Text(
                          'Popular',
                          style: FlutterTheme.tabSelected,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                    SizedBox(width: 28),
                    Text(
                      'Outdoor',
                      style: FlutterTheme.tabUnselected,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(width: 28),
                    Text(
                      'Indoor',
                      style: FlutterTheme.tabUnselected,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(width: 28),
                    Text(
                      'Top Pick',
                      style: FlutterTheme.tabUnselected,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
                SizedBox(height: 26),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, '/plantDetails');
                        },
                        child: Container(
                          width: 140,
                          height: 170,
                          decoration: BoxDecoration(
                            color: Color(0xFFFDF7EC),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(height: 18),
                              Image.asset(
                                'assets/image1.png',
                                height: 85,
                                width: 80,
                                fit: BoxFit.contain,
                              ),
                              SizedBox(height: 18),
                              Text(
                                'Peace Lily',
                                style: FlutterTheme.productName,
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(height: 7),
                              Text(
                                '\$20',
                                style: FlutterTheme.productPrice,
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(width: 18),
                      Container(
                        width: 140,
                        height: 170,
                        decoration: BoxDecoration(
                          color: Color(0xFFFFF2EA),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(height: 18),
                            Image.asset(
                              'assets/image4.png',
                              height: 85,
                              width: 90,
                              fit: BoxFit.contain,
                            ),
                            SizedBox(height: 18),
                            Text(
                              'Zanzibar Gem',
                              style: FlutterTheme.productName,
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 7),
                            Text(
                              '\$26',
                              style: FlutterTheme.productPrice,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 18),
                      Container(
                        width: 140,
                        height: 170,
                        decoration: BoxDecoration(
                          color: Color(0xFFF2F3F2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(height: 18),
                            Image.asset(
                              'assets/image5.png',
                              height: 85,
                              width: 80,
                              fit: BoxFit.contain,
                            ),
                            SizedBox(height: 18),
                            Text(
                              'Pothos Vine',
                              style: FlutterTheme.productName,
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 7),
                            Text(
                              '\$30',
                              style: FlutterTheme.productPrice,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 50),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: 22, horizontal: 18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x0F000000),
                        blurRadius: 12,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: 'Free ',
                                    style: FlutterTheme.bannerFree,
                                  ),
                                  TextSpan(
                                    text: 'Shipping',
                                    style: FlutterTheme.bannerShipping,
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 10),
                            Container(
                              padding: EdgeInsets.symmetric(
                                vertical: 7,
                                horizontal: 20,
                              ),
                              decoration: BoxDecoration(
                                color: FlutterTheme.primary,
                                borderRadius: BorderRadius.circular(30),
                              ),
                              child: Text(
                                'Above \$50',
                                style: FlutterTheme.bannerAbove,
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 12),
                      Image.asset(
                        'assets/image6.png',
                        height: 120,
                        width: 140,
                        fit: BoxFit.contain,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
