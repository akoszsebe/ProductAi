import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/cart_service.dart';
import '../constants/app_theme.dart';

class AddToCartButton extends StatefulWidget {
  final Product product;
  final VoidCallback? onAdded;

  const AddToCartButton({super.key, required this.product, this.onAdded});

  @override
  State<AddToCartButton> createState() => _AddToCartButtonState();
}

class _AddToCartButtonState extends State<AddToCartButton> {
  final CartService _cartService = CartService();

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _cartService,
      builder: (context, child) {
        final isInCart = widget.product.id != null && _cartService.isInCart(widget.product.id!);
        final quantityInCart = widget.product.id != null ? _cartService.getQuantityInCart(widget.product.id!) : 0;

        if (isInCart) {
          return _buildQuantityControls(quantityInCart);
        } else {
          return _buildAddButton();
        }
      },
    );
  }

  Widget _buildAddButton() {
    final isOutOfStock = widget.product.stock <= 0;

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: isOutOfStock ? null : _addToCart,
        icon: const Icon(Icons.add_shopping_cart, size: 18),
        label: Text(isOutOfStock ? 'Out of Stock' : 'Add to Cart'),
        style: ElevatedButton.styleFrom(
          backgroundColor: isOutOfStock ? Colors.grey[300] : AppColors.primary,
          foregroundColor: isOutOfStock ? Colors.grey[600] : Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }

  Widget _buildQuantityControls(int quantity) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.primary),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          IconButton(
            onPressed: _decreaseQuantity,
            icon: const Icon(Icons.remove, size: 18),
            padding: const EdgeInsets.all(8),
            constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                '$quantity in cart',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500, color: AppColors.primary),
              ),
            ),
          ),
          IconButton(
            onPressed: _canIncreaseQuantity(quantity) ? _increaseQuantity : null,
            icon: const Icon(Icons.add, size: 18),
            padding: const EdgeInsets.all(8),
            constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
          ),
        ],
      ),
    );
  }

  bool _canIncreaseQuantity(int currentQuantity) {
    return currentQuantity < widget.product.stock;
  }

  void _addToCart() {
    if (widget.product.id != null) {
      _cartService.addToCart(widget.product);
      widget.onAdded?.call();
    }
  }

  void _increaseQuantity() {
    if (widget.product.id != null) {
      final currentQuantity = _cartService.getQuantityInCart(widget.product.id!);
      if (currentQuantity < widget.product.stock) {
        _cartService.updateQuantity(widget.product.id!, currentQuantity + 1);
      } else {
        _showStockLimitMessage();
      }
    }
  }

  void _decreaseQuantity() {
    if (widget.product.id != null) {
      final currentQuantity = _cartService.getQuantityInCart(widget.product.id!);
      _cartService.updateQuantity(widget.product.id!, currentQuantity - 1);
    }
  }

  void _showStockLimitMessage() {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Cannot add more items. Stock limit reached.'), duration: Duration(seconds: 2)));
  }
}
