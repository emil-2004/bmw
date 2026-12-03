import 'package:flutter/material.dart';
import '../data/bmw_catalog.dart';
import '../models/bmw_car.dart';
import '../theme/bmw_theme.dart';

enum _FilterMode { all, coupe, mCompetition }

class BmwHomePage extends StatefulWidget {
  const BmwHomePage({super.key});

  @override
  State<BmwHomePage> createState() => _BmwHomePageState();
}

class _BmwHomePageState extends State<BmwHomePage> {
  _FilterMode _filter = _FilterMode.all;

  List<BmwCar> get _filteredCars {
    switch (_filter) {
      case _FilterMode.all:
        return BmwCatalog.cars;
      case _FilterMode.coupe:
        return BmwCatalog.cars
            .where((c) => c.category == BmwCategory.coupe)
            .toList();
      case _FilterMode.mCompetition:
        return BmwCatalog.cars
            .where((c) => c.category == BmwCategory.mCompetition)
            .toList();
    }
  }

  void _showCarDetails(BmwCar car) {
    final isM = car.category == BmwCategory.mCompetition;
    showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: BmwTheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: BmwTheme.border),
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 540),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: (isM ? BmwTheme.mRed : BmwTheme.bmwBlue)
                              .withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          car.categoryLabel,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: isM ? BmwTheme.mRed : BmwTheme.bmwBlue,
                          ),
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: AspectRatio(
                      aspectRatio: 16 / 9,
                      child: Image.asset(
                        car.imageAsset,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    car.name,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    car.tagline,
                    style: const TextStyle(
                      fontSize: 13,
                      color: BmwTheme.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: BmwTheme.surfaceElevated,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: BmwTheme.border),
                    ),
                    child: Column(
                      children: [
                        _detailRow('Series', car.series),
                        _detailRow('Engine', car.engine),
                        _detailRow('Horsepower', car.horsepower),
                        _detailRow('0–60 mph', car.zeroToSixty),
                        _detailRow('Top Speed', car.topSpeed),
                        _detailRow('Drivetrain', car.drivetrain, isLast: true),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'STARTING MSRP',
                            style: TextStyle(
                              fontSize: 11,
                              letterSpacing: 1.0,
                              color: BmwTheme.textSecondary,
                            ),
                          ),
                          Text(
                            formatUsd(car.basePrice),
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor:
                              isM ? BmwTheme.mRed : BmwTheme.bmwBlue,
                        ),
                        onPressed: () => Navigator.of(ctx).pop(),
                        child: const Text('Close'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _detailRow(String label, String value, {bool isLast = false}) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              color: BmwTheme.textSecondary,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            toolbarHeight: 68,
            backgroundColor: BmwTheme.background.withValues(alpha: 0.95),
            title: Row(
              children: [
                _buildBmwRoundel(),
                const SizedBox(width: 12),
                const Text(
                  'BMW',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    letterSpacing: 2.0,
                    fontSize: 20,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: BmwTheme.surfaceElevated,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: BmwTheme.border),
                  ),
                  child: const Text(
                    'COUPE & M',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.0,
                      color: BmwTheme.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => setState(() => _filter = _FilterMode.coupe),
                child: const Text('Coupes'),
              ),
              TextButton(
                onPressed: () =>
                    setState(() => _filter = _FilterMode.mCompetition),
                child: const Text('M Competition'),
              ),
              const SizedBox(width: 12),
            ],
          ),

          // Hero Banner
          SliverToBoxAdapter(
            child: _buildHeroSection(),
          ),

          // Filter Bar
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 12),
              child: Wrap(
                spacing: 10,
                runSpacing: 10,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  const Text(
                    'MODEL LINEUP',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.4,
                      color: BmwTheme.textSecondary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  _filterChip('All Models (${BmwCatalog.cars.length})',
                      _FilterMode.all),
                  _filterChip('BMW Coupes (5)', _FilterMode.coupe),
                  _filterChip('M Competition (4)', _FilterMode.mCompetition),
                ],
              ),
            ),
          ),

          // Responsive Car Grid
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 48),
            sliver: SliverLayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.crossAxisExtent;
                final crossAxisCount = width >= 1150
                    ? 3
                    : width >= 720
                        ? 2
                        : 1;
                return SliverGrid(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 20,
                    mainAxisExtent: 430,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) => _buildCarCard(_filteredCars[index]),
                    childCount: _filteredCars.length,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBmwRoundel() {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
        gradient: const SweepGradient(
          colors: [
            BmwTheme.bmwBlue,
            Colors.white,
            BmwTheme.bmwBlue,
            Colors.white,
          ],
        ),
      ),
    );
  }

  Widget _buildHeroSection() {
    return Container(
      margin: const EdgeInsets.fromLTRB(24, 12, 24, 0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: BmwTheme.border),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF141B29),
            Color(0xFF0C1018),
          ],
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 820;
          final textBlock = Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(width: 18, height: 4, color: BmwTheme.mLightBlue),
                    Container(width: 18, height: 4, color: BmwTheme.mDarkBlue),
                    Container(width: 18, height: 4, color: BmwTheme.mRed),
                    const SizedBox(width: 10),
                    const Flexible(
                      child: Text(
                        'THE ULTIMATE DRIVING MACHINE',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.5,
                          color: BmwTheme.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                const Text(
                  'BMW Coupes & M Competition',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Explore sculpted 2, 4, and 8 Series Coupes alongside track-bred M Competition models with full performance specifications and starting MSRP pricing.',
                  style: TextStyle(
                    fontSize: 15,
                    color: BmwTheme.textSecondary,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 20),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: BmwTheme.bmwBlue,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 14),
                      ),
                      onPressed: () =>
                          setState(() => _filter = _FilterMode.coupe),
                      child: const Text('Explore Coupes'),
                    ),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: BmwTheme.border),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 14),
                      ),
                      onPressed: () =>
                          setState(() => _filter = _FilterMode.mCompetition),
                      child: const Text('Explore M Competition'),
                    ),
                  ],
                ),
              ],
            ),
          );

          final heroPhoto = SizedBox(
            height: isWide ? 280 : 200,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  'assets/images/bmw_m4_comp.jpg',
                  fit: BoxFit.cover,
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: isWide
                          ? Alignment.centerLeft
                          : Alignment.topCenter,
                      end: isWide
                          ? Alignment.centerRight
                          : Alignment.bottomCenter,
                      colors: [
                        const Color(0xFF0E131D).withValues(alpha: 0.85),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );

          if (isWide) {
            return Row(
              children: [
                Expanded(flex: 6, child: textBlock),
                Expanded(flex: 5, child: heroPhoto),
              ],
            );
          }
          return Column(
            children: [
              heroPhoto,
              textBlock,
            ],
          );
        },
      ),
    );
  }

  Widget _filterChip(String label, _FilterMode mode) {
    final selected = _filter == mode;
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => setState(() => _filter = mode),
      selectedColor: BmwTheme.bmwBlue,
      backgroundColor: BmwTheme.surface,
      side: BorderSide(
        color: selected ? BmwTheme.bmwBlue : BmwTheme.border,
      ),
    );
  }

  Widget _buildCarCard(BmwCar car) {
    final isM = car.category == BmwCategory.mCompetition;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Real Car Image Header
          SizedBox(
            height: 185,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  car.imageAsset,
                  fit: BoxFit.cover,
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.45),
                        Colors.transparent,
                        BmwTheme.surface.withValues(alpha: 0.85),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 12,
                  left: 12,
                  right: 12,
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: (isM ? BmwTheme.mRed : BmwTheme.bmwBlue)
                              .withValues(alpha: 0.9),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          car.categoryLabel,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.55),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          car.series,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: BmwTheme.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 12, 18, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    car.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    car.tagline,
                    style: const TextStyle(
                      fontSize: 12,
                      color: BmwTheme.textSecondary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _miniSpec('Power', car.horsepower),
                      _miniSpec('0–60', car.zeroToSixty),
                      _miniSpec('Drive', car.drivetrain),
                    ],
                  ),
                  const Divider(height: 20, color: BmwTheme.border),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Starting MSRP',
                              style: TextStyle(
                                fontSize: 11,
                                color: BmwTheme.textSecondary,
                              ),
                            ),
                            Text(
                              formatUsd(car.basePrice),
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w800,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor:
                              isM ? BmwTheme.mRed : BmwTheme.bmwBlue,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 10),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        onPressed: () => _showCarDetails(car),
                        child: const Text('Details'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _miniSpec(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            color: BmwTheme.textSecondary,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
