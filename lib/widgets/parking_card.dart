import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/constants/app_colors.dart';
import '../models/parking.dart';
import 'smart_image.dart';

/// Parking Card - Clean Light Blue Theme (UI1 Style - Compact Horizontal)
class ParkingCard extends StatelessWidget {
  final Parking parking;
  final VoidCallback? onTap;
  final bool isFavorite;
  final VoidCallback? onFavoriteToggle;

  const ParkingCard({
    super.key,
    required this.parking,
    this.onTap,
    this.isFavorite = false,
    this.onFavoriteToggle,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 280,
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.borderLight),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Image - Using SmartImage for local assets support
            SmartImage(
              imageUrl: parking.imageUrl,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
              borderRadius: BorderRadius.circular(12),
            ),
            const SizedBox(width: 12),
            // Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Name
                  Text(
                    parking.name,
                    style: GoogleFonts.outfit(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  // Address
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 14,
                        color: AppColors.textLight,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          parking.address,
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // Category badges (like UI1)
                  Row(
                    children: [
                      _CategoryBadge(label: 'Car', isActive: true),
                      const SizedBox(width: 6),
                      _CategoryBadge(label: 'Bike', isActive: false),
                      const SizedBox(width: 6),
                      _CategoryBadge(label: 'Bus', isActive: false),
                    ],
                  ),
                ],
              ),
            ),
            // Bookmark button
            GestureDetector(
              onTap: onFavoriteToggle,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: isFavorite
                      ? AppColors.primaryBlue.withOpacity(0.1)
                      : AppColors.surfaceGray,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  isFavorite ? Icons.bookmark : Icons.bookmark_outline,
                  size: 20,
                  color: isFavorite
                      ? AppColors.primaryBlue
                      : AppColors.textLight,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryBadge extends StatelessWidget {
  final String label;
  final bool isActive;

  const _CategoryBadge({required this.label, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: isActive
            ? AppColors.primaryBlue.withOpacity(0.1)
            : AppColors.surfaceGray,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: isActive ? AppColors.primaryBlue : AppColors.borderLight,
        ),
      ),
      child: Text(
        label,
        style: GoogleFonts.inter(
          fontSize: 10,
          fontWeight: FontWeight.w500,
          color: isActive ? AppColors.primaryBlue : AppColors.textSecondary,
        ),
      ),
    );
  }
}
