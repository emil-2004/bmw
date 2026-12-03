import 'package:flutter/material.dart';

enum BmwCategory { coupe, mCompetition }

class BmwCar {
  final String id;
  final String name;
  final String series;
  final BmwCategory category;
  final int basePrice;
  final String horsepower;
  final String zeroToSixty;
  final String topSpeed;
  final String drivetrain;
  final String engine;
  final String tagline;
  final String imageAsset;
  final Color accentColor;

  const BmwCar({
    required this.id,
    required this.name,
    required this.series,
    required this.category,
    required this.basePrice,
    required this.horsepower,
    required this.zeroToSixty,
    required this.topSpeed,
    required this.drivetrain,
    required this.engine,
    required this.tagline,
    required this.imageAsset,
    required this.accentColor,
  });

  String get categoryLabel =>
      category == BmwCategory.coupe ? 'BMW Coupe' : 'BMW M Competition';
}
