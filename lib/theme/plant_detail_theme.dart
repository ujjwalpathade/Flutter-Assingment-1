// plant_detail_theme.dart

import 'package:flutter/material.dart';

class FlutterPlantDetailTheme {
  final Color background = const Color(0xFFEFF3EF);

  final BoxDecoration backgroundGradient = const BoxDecoration(
    gradient: LinearGradient(
      colors: [Color(0xFFFCF3E3), Color(0xFFFAEEDE)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  );

  final Color iconColor = Color(0xFF2B4225);

  final BoxDecoration favoriteIconBg = BoxDecoration(
    color: Color(0xFF4C6A3C),
    borderRadius: BorderRadius.circular(12),
  );

  final TextStyle titleTextStyle = TextStyle(
    fontFamily: 'Montserrat',
    fontWeight: FontWeight.w700,
    fontSize: 28,
    color: Color(0xFF2B4225),
    letterSpacing: 0.0,
    height: 1.1,
  );

  final TextStyle labelTextStyle = TextStyle(
    fontFamily: 'Montserrat',
    fontWeight: FontWeight.w500,
    fontSize: 12,
    color: Color(0xFFB6B6B6),
    letterSpacing: 0.0,
    height: 1.2,
  );

  final TextStyle valueTextStyle = TextStyle(
    fontFamily: 'Montserrat',
    fontWeight: FontWeight.w600,
    fontSize: 14,
    color: Color(0xFF2B4225),
    letterSpacing: 0.0,
    height: 1.2,
  );

  final TextStyle priceTextStyle = TextStyle(
    fontFamily: 'Montserrat',
    fontWeight: FontWeight.w700,
    fontSize: 16,
    color: Color(0xFF4C6A3C),
    letterSpacing: 0.0,
    height: 1.2,
  );

  final BoxDecoration statsBgDecoration = BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.only(
      topLeft: Radius.circular(28),
      topRight: Radius.circular(28),
    ),
    boxShadow: [
      BoxShadow(
        color: Color(0xFFB6B6B6).withOpacity(0.09),
        blurRadius: 8,
        offset: Offset(0, -2),
      ),
    ],
  );

  final Color statLightColor = Color(0xFFF7C873);
  final Color statWaterColor = Color(0xFF6A8DBB);
  final Color statTempColor = Color(0xFF8DBB6A);

  final Color statLightBg = Color(0xFFF7C873).withOpacity(0.18);
  final Color statWaterBg = Color(0xFFB8C9E8).withOpacity(0.18);
  final Color statTempBg = Color(0xFFD5E6B5).withOpacity(0.18);

  final TextStyle statsLabelTextStyle = TextStyle(
    fontFamily: 'Montserrat',
    fontWeight: FontWeight.w500,
    fontSize: 13,
    color: Color(0xFF2B4225),
    letterSpacing: 0.0,
    height: 1.1,
  );

  final TextStyle statsValueTextStyle = TextStyle(
    fontFamily: 'Montserrat',
    fontWeight: FontWeight.w700,
    fontSize: 16,
    color: Color(0xFF2B4225),
    letterSpacing: 0.0,
    height: 1.1,
  );

  final BoxDecoration aboutBgDecoration = BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.all(Radius.circular(22)),
    boxShadow: [
      BoxShadow(
        color: Color(0xFFB6B6B6).withOpacity(0.10),
        blurRadius: 8,
        offset: Offset(0, 2),
      ),
    ],
  );

  final TextStyle aboutTitleTextStyle = TextStyle(
    fontFamily: 'Montserrat',
    fontWeight: FontWeight.w700,
    fontSize: 16,
    color: Color(0xFF2B4225),
    letterSpacing: 0.0,
    height: 1.2,
  );

  final TextStyle aboutDescTextStyle = TextStyle(
    fontFamily: 'Montserrat',
    fontWeight: FontWeight.w400,
    fontSize: 13,
    color: Color(0xFF8B8B8B),
    letterSpacing: 0.0,
    height: 1.4,
  );

  final BoxDecoration addButtonBg = BoxDecoration(
    color: Color(0xFF4C6A3C),
    borderRadius: BorderRadius.circular(16),
  );
}

final flutterPlantDetailTheme = FlutterPlantDetailTheme();