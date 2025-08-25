// plant_detail.dart
import 'package:flutter/material.dart';
import 'package:ujjwal_assignment/theme/plant_detail_theme.dart';

class PlantDetail extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: flutterPlantDetailTheme.background,
      body: SafeArea(
        child: Container(
          decoration: flutterPlantDetailTheme.backgroundGradient,
          width: double.infinity,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 18, 18, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      borderRadius: BorderRadius.circular(32),
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        width: 40,
                        height: 40,
                        alignment: Alignment.center,
                        child: Icon(
                          Icons.arrow_back_ios_new_rounded,
                          size: 24,
                          color: flutterPlantDetailTheme.iconColor,
                        ),
                      ),
                    ),
                    Container(
                      width: 40,
                      height: 40,
                      decoration: flutterPlantDetailTheme.favoriteIconBg,
                      alignment: Alignment.center,
                      child: Icon(
                        Icons.favorite_border,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Peace Lily',
                    style: flutterPlantDetailTheme.titleTextStyle,
                  ),
                ),
              ),
              Expanded(
                child: Stack(
                  children: [
                    Align(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 100),
                        child: Image.asset(
                          'assets/image7.png',
                          height: 350,
                          width: 350,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              height: 500,
                              width: 300,
                              color: Colors.grey[300],
                              child: Icon(
                                Icons.image_not_supported,
                                size: 50,
                                color: Colors.grey[600],
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    Positioned(
                      left: 50,
                      top: 180,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Type',
                            style: flutterPlantDetailTheme.labelTextStyle,
                          ),
                          SizedBox(height: 3),
                          Text(
                            'Small',
                            style: flutterPlantDetailTheme.valueTextStyle,
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Category',
                            style: flutterPlantDetailTheme.labelTextStyle,
                          ),
                          SizedBox(height: 3),
                          Text(
                            'Indoor Plant',
                            style: flutterPlantDetailTheme.valueTextStyle,
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Price',
                            style: flutterPlantDetailTheme.labelTextStyle,
                          ),
                          SizedBox(height: 3),
                          Text(
                            '\$40.00',
                            style: flutterPlantDetailTheme.priceTextStyle,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: double.infinity,
                decoration: flutterPlantDetailTheme.statsBgDecoration,
                padding: const EdgeInsets.fromLTRB(18, 22, 18, 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _PlantStatCard(
                          icon: Icons.wb_sunny_outlined,
                          label: 'Light',
                          value: '37%',
                          color: flutterPlantDetailTheme.statLightColor,
                          iconBg: flutterPlantDetailTheme.statLightBg,
                        ),
                        _PlantStatCard(
                          icon: Icons.opacity,
                          label: 'Water',
                          value: '2L',
                          color: flutterPlantDetailTheme.statWaterColor,
                          iconBg: flutterPlantDetailTheme.statWaterBg,
                        ),
                        _PlantStatCard(
                          icon: Icons.thermostat_outlined,
                          label: 'Temp',
                          value: '25℃',
                          color: flutterPlantDetailTheme.statTempColor,
                          iconBg: flutterPlantDetailTheme.statTempBg,
                        ),
                      ],
                    ),
                    SizedBox(height: 18),
                    Text(
                      'About Peace Lily',
                      style: flutterPlantDetailTheme.aboutTitleTextStyle,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'The peace lily plant is well known for its air-purifying abilities and beautiful appearance. It’s great at boosting home and workplace mood and décor. Read More',
                      style: flutterPlantDetailTheme.aboutDescTextStyle,
                      textAlign: TextAlign.left,
                    ),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: Container(
                        margin: const EdgeInsets.only(top: 14),
                        width: 42,
                        height: 42,
                        decoration: flutterPlantDetailTheme.addButtonBg,
                        child: Icon(Icons.add, color: Colors.white, size: 28),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PlantStatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  final Color iconBg;

  const _PlantStatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
    required this.iconBg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 92,
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: iconBg,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          SizedBox(height: 8),
          Text(label, style: flutterPlantDetailTheme.statsLabelTextStyle),
          SizedBox(height: 3),
          Text(value, style: flutterPlantDetailTheme.statsValueTextStyle),
        ],
      ),
    );
  }
}
