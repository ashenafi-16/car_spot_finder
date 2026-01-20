import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/constants/app_colors.dart';
import '../models/parking.dart';
import 'smart_image.dart';

/// Favorite Parking Card - Clean Light Blue Theme
class FavoriteParkingCard extends StatelessWidget {
  final Parking parking;
  final VoidCallback? onTap;
  final VoidCallback? onFavoritePressed;

  const FavoriteParkingCard({
    super.key,
    required this.parking,
    this.onTap,
    this.onFavoritePressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.borderLight),
        ),
        child: Row(
          children: [
            // Image - Using SmartImage for local assets support
            SmartImage(
              imageUrl: parking.imageUrl,
              width: 90,
              height: 90,
              fit: BoxFit.cover,
              borderRadius: BorderRadius.circular(10),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    parking.name,
                    style: GoogleFonts.outfit(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 14,
                        color: AppColors.textLight,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        parking.distanceKm != null
                            ? parking.formattedDistance
                            : 'Nearby',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Text(
                        parking.formattedHourlyRate,
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          color: AppColors.primaryBlue,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      Icon(Icons.star, size: 14, color: AppColors.ratingYellow),
                      const SizedBox(width: 4),
                      Text(
                        parking.rating > 0
                            ? parking.rating.toStringAsFixed(1)
                            : 'New',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: onFavoritePressed,
              icon: Icon(Icons.bookmark, color: AppColors.primaryBlue),
            ),
          ],
        ),
      ),
    );
  }
}
