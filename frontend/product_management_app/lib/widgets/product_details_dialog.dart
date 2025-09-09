import 'package:flutter/material.dart';
import '../models/product.dart';
import '../constants/app_theme.dart';

class ProductDetailsDialog extends StatelessWidget {
  final Product product;

  const ProductDetailsDialog({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: const EdgeInsets.all(24),
        constraints: const BoxConstraints(maxWidth: 500),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(AppSpacing.sm),
                  decoration: BoxDecoration(color: AppColors.info.withOpacity(0.1), borderRadius: BorderRadius.circular(AppBorderRadius.md)),
                  child: Icon(Icons.info_outline, color: AppColors.info, size: 24),
                ),
                SizedBox(width: AppSpacing.md),
                Text('Product Details', style: AppTypography.h2),
                const Spacer(),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close),
                  style: IconButton.styleFrom(foregroundColor: AppColors.textSecondary),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Product Information Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFF8F9FA),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE9ECEF)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product Name
                  _DetailRow(icon: Icons.shopping_bag_outlined, label: 'Product Name', value: product.name, isTitle: true),
                  const SizedBox(height: 16),

                  // Price
                  _DetailRow(icon: Icons.attach_money, label: 'Price', value: '\$${product.price.toStringAsFixed(2)}', valueColor: const Color(0xFF4CAF50)),
                  const SizedBox(height: 16),

                  // Stock
                  _DetailRow(
                    icon: Icons.inventory_2_outlined,
                    label: 'Stock Quantity',
                    value: '${product.stock} units',
                    valueColor: product.stock > 0 ? const Color(0xFF4CAF50) : const Color(0xFFF44336),
                  ),
                  const SizedBox(height: 16),

                  // ID
                  if (product.id != null) _DetailRow(icon: Icons.tag, label: 'Product ID', value: '#${product.id}', valueColor: Colors.grey[600]),
                  if (product.id != null) const SizedBox(height: 16),

                  // Description
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.description_outlined, color: Colors.grey[600], size: 20),
                          const SizedBox(width: 8),
                          Text(
                            'Description',
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.grey[600]),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: const Color(0xFFE9ECEF)),
                        ),
                        child: Text(product.description, style: const TextStyle(fontSize: 16, color: Color(0xFF333333), height: 1.4)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Stock Status Badge
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: product.stock > 0 ? const Color(0xFF4CAF50).withOpacity(0.1) : const Color(0xFFF44336).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: product.stock > 0 ? const Color(0xFF4CAF50) : const Color(0xFFF44336)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      product.stock > 0 ? Icons.check_circle : Icons.warning,
                      size: 16,
                      color: product.stock > 0 ? const Color(0xFF4CAF50) : const Color(0xFFF44336),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      product.stock > 0 ? 'In Stock' : 'Out of Stock',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: product.stock > 0 ? const Color(0xFF4CAF50) : const Color(0xFFF44336)),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Close Button
            Center(
              child: ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2196F3),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                ),
                child: const Text('Close'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? valueColor;
  final bool isTitle;

  const _DetailRow({required this.icon, required this.label, required this.value, this.valueColor, this.isTitle = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.grey[600], size: 20),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.grey[600]),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: TextStyle(
                  fontSize: isTitle ? 20 : 16,
                  fontWeight: isTitle ? FontWeight.bold : FontWeight.w500,
                  color: valueColor ?? const Color(0xFF333333),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
