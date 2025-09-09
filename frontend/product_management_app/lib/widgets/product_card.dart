import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/add_to_cart_button.dart';
import '../constants/app_theme.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onView;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const ProductCard({super.key, required this.product, required this.onView, required this.onEdit, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppBorderRadius.lg),
        border: Border.all(color: AppColors.border),
        boxShadow: [BoxShadow(color: AppColors.shadow, offset: const Offset(0, 1), blurRadius: 3, spreadRadius: 0)],
      ),
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Name
            Text(
              product.name,
              style: AppTypography.h3.copyWith(fontSize: 18, fontWeight: FontWeight.w600),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: AppSpacing.sm),

            // Price
            Text(
              '\$${product.price.toStringAsFixed(2)}',
              style: AppTypography.bodyLarge.copyWith(fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.textSecondary),
            ),
            SizedBox(height: AppSpacing.sm),

            // Stock
            Row(
              children: [
                Text('Stock: ', style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondary)),
                Text(
                  '${product.stock}',
                  style: AppTypography.bodyMedium.copyWith(color: product.stock > 0 ? AppColors.success : AppColors.error, fontWeight: FontWeight.w500),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.md),

            // Description
            Expanded(
              child: Text(
                product.description,
                style: AppTypography.bodyMedium.copyWith(color: AppColors.textTertiary, height: 1.4),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            SizedBox(height: AppSpacing.md),

            // Add to Cart Button
            AddToCartButton(product: product),
            SizedBox(height: AppSpacing.md),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: _ActionButton(label: 'View', onPressed: onView, isPrimary: false),
                ),
                SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: _ActionButton(label: 'Edit', onPressed: onEdit, isPrimary: false),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.sm),
            // Delete button as separate row
            SizedBox(
              width: double.infinity,
              child: _ActionButton(label: 'Delete', onPressed: onDelete, isPrimary: false, isDestructive: true),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final bool isPrimary;
  final bool isDestructive;

  const _ActionButton({required this.label, required this.onPressed, this.isPrimary = false, this.isDestructive = false});

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Color textColor;
    Color borderColor;

    if (isDestructive) {
      backgroundColor = AppColors.error;
      textColor = Colors.white;
      borderColor = AppColors.error;
    } else if (isPrimary) {
      backgroundColor = Colors.transparent;
      textColor = AppColors.textPrimary;
      borderColor = AppColors.border;
    } else {
      backgroundColor = Colors.transparent;
      textColor = AppColors.textPrimary;
      borderColor = AppColors.border;
    }

    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(AppBorderRadius.sm),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
        decoration: BoxDecoration(
          color: backgroundColor,
          border: Border.all(color: borderColor),
          borderRadius: BorderRadius.circular(AppBorderRadius.sm),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (label == 'View') ...[
              Icon(Icons.visibility_outlined, size: 16, color: textColor),
              SizedBox(width: AppSpacing.xs),
            ] else if (label == 'Edit') ...[
              Icon(Icons.edit_outlined, size: 16, color: textColor),
              SizedBox(width: AppSpacing.xs),
            ] else if (label == 'Delete') ...[
              Icon(Icons.delete_outline, size: 16, color: textColor),
              SizedBox(width: AppSpacing.xs),
            ],
            Text(
              label,
              style: AppTypography.bodyMedium.copyWith(color: textColor, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
