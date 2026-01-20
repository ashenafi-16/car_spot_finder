import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';

/// Parking Tips screen with helpful parking advice
class CarTipsScreen extends StatefulWidget {
  const CarTipsScreen({super.key});

  @override
  State<CarTipsScreen> createState() => _CarTipsScreenState();
}

class _CarTipsScreenState extends State<CarTipsScreen> {
  String _selectedCategory = 'All';

  final List<String> _categories = [
    'All',
    'Finding Spots',
    'Safety',
    'Saving Money',
    'Parking Skills',
    'EV Charging',
  ];

  final List<ParkingTip> _tips = [
    // Finding Spots
    ParkingTip(
      category: 'Finding Spots',
      title: 'Best Times to Find Parking',
      urgency: TipUrgency.low,
      symptoms: [
        'Struggling to find spots in busy areas',
        'Spending too much time circling blocks',
        'Missing appointments due to parking issues',
      ],
      solutions: [
        'Arrive early (15-20 minutes before peak hours)',
        'Check parking apps before leaving',
        'Look for spots on side streets',
        'Consider parking further away and walking',
      ],
      preventionTip:
          'Use Car Spot Finder app to check availability before you leave',
    ),
    ParkingTip(
      category: 'Finding Spots',
      title: 'Using Parking Apps Effectively',
      urgency: TipUrgency.low,
      symptoms: [
        'Not sure which parking is available',
        'Driving around aimlessly looking for spots',
        'Paying too much for parking',
      ],
      solutions: [
        'Enable location services for better results',
        'Compare prices between different parking spots',
        'Book in advance for events or busy times',
        'Save favorite parking locations for quick access',
      ],
      preventionTip: 'Keep your favorite parking spots saved in the app',
    ),

    // Safety
    ParkingTip(
      category: 'Safety',
      title: 'Choosing Safe Parking Spots',
      urgency: TipUrgency.high,
      symptoms: [
        'Worried about car break-ins',
        'Parking in unfamiliar areas',
        'Leaving car overnight',
      ],
      solutions: [
        'Choose well-lit areas with CCTV',
        'Look for security personnel if available',
        'Park in busy, populated areas',
        'Avoid isolated corners of parking lots',
        'Use parking spots with 24/7 security',
      ],
      preventionTip: 'Check reviews and safety ratings before parking',
    ),
    ParkingTip(
      category: 'Safety',
      title: 'Protecting Your Belongings',
      urgency: TipUrgency.medium,
      symptoms: [
        'Visible items in the car',
        'Leaving valuables unattended',
        'Broken window from theft',
      ],
      solutions: [
        'Never leave valuables visible',
        'Store items in the trunk before arriving',
        'Take important items with you',
        'Use a steering wheel lock for added security',
      ],
      preventionTip: 'Keep your car clean and empty-looking to deter thieves',
    ),

    // Saving Money
    ParkingTip(
      category: 'Saving Money',
      title: 'Finding Cheaper Parking',
      urgency: TipUrgency.low,
      symptoms: [
        'Spending too much on parking fees',
        'Always using the closest (expensive) option',
        'Not aware of discount options',
      ],
      solutions: [
        'Compare prices on Car Spot Finder',
        'Look for early bird specials',
        'Consider monthly passes for regular spots',
        'Walk a bit further for cheaper rates',
        'Check for free street parking with time limits',
      ],
      preventionTip: 'Set a parking budget and stick to spots within it',
    ),
    ParkingTip(
      category: 'Saving Money',
      title: 'Avoiding Parking Fines',
      urgency: TipUrgency.high,
      symptoms: [
        'Getting parking tickets',
        'Unclear parking signs',
        'Expired parking meters',
      ],
      solutions: [
        'Read all parking signs carefully',
        'Set phone reminders before time expires',
        'Use apps that alert you before expiry',
        'Take photos of signs for reference',
        'Pay attention to special event restrictions',
      ],
      preventionTip: 'Always add 15 minutes buffer to your parking time',
    ),

    // Parking Skills
    ParkingTip(
      category: 'Parking Skills',
      title: 'Parallel Parking Tips',
      urgency: TipUrgency.medium,
      symptoms: [
        'Struggling with parallel parking',
        'Hitting curbs or other cars',
        'Taking multiple attempts',
      ],
      solutions: [
        'Pull up even with the car in front',
        'Turn wheel fully toward curb and reverse',
        'When halfway, turn wheel away from curb',
        'Use mirrors and backup camera',
        'Practice in empty spaces first',
      ],
      preventionTip:
          'If struggling, find an easier spot rather than blocking traffic',
    ),
    ParkingTip(
      category: 'Parking Skills',
      title: 'Tight Space Parking',
      urgency: TipUrgency.medium,
      symptoms: [
        'Difficulty parking in narrow spaces',
        'Door dings from neighboring cars',
        'Hard to exit the vehicle',
      ],
      solutions: [
        'Center your car in the space',
        'Fold in mirrors when parked',
        'Open doors carefully',
        'Consider end spots or wider spaces',
        'Use parking assist if available',
      ],
      preventionTip: 'Look for pull-through spots to avoid reversing',
    ),

    // EV Charging
    ParkingTip(
      category: 'EV Charging',
      title: 'Finding EV Charging Spots',
      urgency: TipUrgency.medium,
      symptoms: [
        'Running low on battery',
        'Chargers are always occupied',
        'Not sure which charger to use',
      ],
      solutions: [
        'Plan your route with charging stops',
        'Check charger availability in advance',
        'Use fast chargers for quick top-ups',
        'Look for parking with EV charging amenities',
      ],
      preventionTip: 'Keep your car charged above 30% for emergencies',
    ),
    ParkingTip(
      category: 'EV Charging',
      title: 'EV Charging Etiquette',
      urgency: TipUrgency.low,
      symptoms: [
        'Others waiting for your charger',
        'Unsure how long to charge',
        'Blocking chargers when done',
      ],
      solutions: [
        'Move your car when charging is complete',
        'Set alerts for when charging is done',
        'Only charge what you need',
        'Leave contact info if you might be delayed',
      ],
      preventionTip:
          'Be considerate - charge to 80% and move on during busy times',
    ),
  ];

  List<ParkingTip> get _filteredTips {
    if (_selectedCategory == 'All') {
      return _tips;
    }
    return _tips.where((tip) => tip.category == _selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Text(
          'Parking Tips',
          style: AppTextStyles.heading2.copyWith(
            color: isDark ? Colors.white : null,
          ),
        ),
        centerTitle: false,
      ),
      body: Column(
        children: [
          // Category Filter
          Container(
            height: 50,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final category = _categories[index];
                final isSelected = category == _selectedCategory;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    selected: isSelected,
                    label: Text(category),
                    labelStyle: TextStyle(
                      color: isSelected
                          ? Colors.white
                          : (isDark ? Colors.white70 : AppColors.textPrimary),
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.normal,
                    ),
                    backgroundColor: isDark
                        ? Colors.grey[800]
                        : AppColors.backgroundGray,
                    selectedColor: AppColors.primaryBlue,
                    checkmarkColor: Colors.white,
                    onSelected: (selected) {
                      setState(() {
                        _selectedCategory = category;
                      });
                    },
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          // Tips List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _filteredTips.length,
              itemBuilder: (context, index) {
                final tip = _filteredTips[index];
                return _TipCard(tip: tip);
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// Individual tip card widget
class _TipCard extends StatefulWidget {
  final ParkingTip tip;

  const _TipCard({required this.tip});

  @override
  State<_TipCard> createState() => _TipCardState();
}

class _TipCardState extends State<_TipCard> {
  bool _isExpanded = false;

  Color get _urgencyColor {
    switch (widget.tip.urgency) {
      case TipUrgency.high:
        return AppColors.favoriteRed;
      case TipUrgency.medium:
        return AppColors.ratingYellow;
      case TipUrgency.low:
        return AppColors.successGreen;
    }
  }

  IconData get _urgencyIcon {
    switch (widget.tip.urgency) {
      case TipUrgency.high:
        return Icons.warning_rounded;
      case TipUrgency.medium:
        return Icons.info_rounded;
      case TipUrgency.low:
        return Icons.check_circle_rounded;
    }
  }

  String get _urgencyText {
    switch (widget.tip.urgency) {
      case TipUrgency.high:
        return 'Important';
      case TipUrgency.medium:
        return 'Helpful';
      case TipUrgency.low:
        return 'Good to Know';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : AppColors.textPrimary;
    final subtextColor = isDark ? Colors.white70 : AppColors.textSecondary;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () => setState(() => _isExpanded = !_isExpanded),
        borderRadius: BorderRadius.circular(12),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  // Urgency indicator
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: _urgencyColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(_urgencyIcon, color: _urgencyColor, size: 24),
                  ),
                  const SizedBox(width: 12),
                  // Title and category
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.tip.title,
                          style: AppTextStyles.heading4.copyWith(
                            color: textColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primaryBlue.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                widget.tip.category,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.primaryBlue,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: _urgencyColor.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                _urgencyText,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: _urgencyColor,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Expand icon
                  Icon(
                    _isExpanded ? Icons.expand_less : Icons.expand_more,
                    color: subtextColor,
                  ),
                ],
              ),

              // Expanded content
              if (_isExpanded) ...[
                const SizedBox(height: 16),
                Divider(height: 1, color: isDark ? Colors.grey[700] : null),
                const SizedBox(height: 16),

                // Common Issues section
                _SectionWidget(
                  title: 'Common Issues',
                  icon: Icons.help_outline,
                  iconColor: AppColors.favoriteRed,
                  items: widget.tip.symptoms,
                  isDark: isDark,
                ),

                const SizedBox(height: 16),

                // Solutions section
                _SectionWidget(
                  title: 'Solutions',
                  icon: Icons.lightbulb_outline,
                  iconColor: AppColors.primaryBlue,
                  items: widget.tip.solutions,
                  isNumbered: true,
                  isDark: isDark,
                ),

                const SizedBox(height: 16),

                // Pro tip
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.successGreen.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: AppColors.successGreen.withOpacity(0.3),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.tips_and_updates_rounded,
                        color: AppColors.successGreen,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Pro Tip',
                              style: TextStyle(
                                color: AppColors.successGreen,
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              widget.tip.preventionTip,
                              style: TextStyle(color: textColor, fontSize: 13),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Section widget for issues and solutions
class _SectionWidget extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color iconColor;
  final List<String> items;
  final bool isNumbered;
  final bool isDark;

  const _SectionWidget({
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.items,
    this.isNumbered = false,
    this.isDark = false,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = isDark ? Colors.white : AppColors.textPrimary;
    final subtextColor = isDark ? Colors.white70 : AppColors.textSecondary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: iconColor, size: 18),
            const SizedBox(width: 6),
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: textColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ...items.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;
          return Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isNumbered ? '${index + 1}.' : '•',
                  style: TextStyle(
                    color: subtextColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    item,
                    style: TextStyle(
                      color: subtextColor,
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}

/// Urgency levels for tips
enum TipUrgency { high, medium, low }

/// Model for parking tip
class ParkingTip {
  final String category;
  final String title;
  final TipUrgency urgency;
  final List<String> symptoms;
  final List<String> solutions;
  final String preventionTip;

  ParkingTip({
    required this.category,
    required this.title,
    required this.urgency,
    required this.symptoms,
    required this.solutions,
    required this.preventionTip,
  });
}
