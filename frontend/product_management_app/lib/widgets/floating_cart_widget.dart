import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../services/cart_service.dart';
import '../constants/app_theme.dart';

class FloatingCartWidget extends StatefulWidget {
  const FloatingCartWidget({super.key});

  @override
  State<FloatingCartWidget> createState() => _FloatingCartWidgetState();
}

class _FloatingCartWidgetState extends State<FloatingCartWidget> with SingleTickerProviderStateMixin {
  final CartService _cartService = CartService();
  bool _isExpanded = false;
  late AnimationController _animationController;
  late Animation<double> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(duration: const Duration(milliseconds: 300), vsync: this);
    _slideAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(parent: _animationController, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggleExpansion() {
    setState(() {
      _isExpanded = !_isExpanded;
    });
    if (_isExpanded) {
      _animationController.forward();
    } else {
      _animationController.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _cartService,
      builder: (context, child) {
        if (_cartService.isEmpty) {
          return const SizedBox.shrink();
        }

        return Positioned(
          bottom: 20,
          left: 20,
          child: Container(
            constraints: const BoxConstraints(maxWidth: 350, maxHeight: 500),
            child: Material(
              elevation: 8,
              borderRadius: BorderRadius.circular(16),
              color: Colors.white,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildCartHeader(),
                  AnimatedBuilder(
                    animation: _slideAnimation,
                    builder: (context, child) {
                      return SizeTransition(sizeFactor: _slideAnimation, child: _buildCartContent());
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCartHeader() {
    return InkWell(
      onTap: _toggleExpansion,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.vertical(top: const Radius.circular(16), bottom: _isExpanded ? Radius.zero : const Radius.circular(16)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.shopping_cart, color: Colors.white, size: 20),
            const SizedBox(width: 8),
            Text(
              '${_cartService.itemCount} items',
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14),
            ),
            const SizedBox(width: 8),
            Text(
              '\$${_cartService.totalPrice.toStringAsFixed(2)}',
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(width: 8),
            AnimatedRotation(
              turns: _isExpanded ? 0.5 : 0,
              duration: const Duration(milliseconds: 300),
              child: const Icon(Icons.keyboard_arrow_down, color: Colors.white, size: 20),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCartContent() {
    return Container(
      constraints: const BoxConstraints(maxHeight: 400),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Cart Items List
          Flexible(
            child: ListView.builder(
              shrinkWrap: true,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              itemCount: _cartService.items.length,
              itemBuilder: (context, index) {
                final cartItem = _cartService.items[index];
                return _buildCartItemTile(cartItem);
              },
            ),
          ),
          // Action Buttons
          _buildActionButtons(),
        ],
      ),
    );
  }

  Widget _buildCartItemTile(CartItem cartItem) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          // Product Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  cartItem.product.name,
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text('\$${cartItem.product.price.toStringAsFixed(2)} each', style: TextStyle(color: Colors.grey[600], fontSize: 11)),
              ],
            ),
          ),
          // Quantity Controls
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey[300]!),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                InkWell(
                  onTap: () => _decreaseQuantity(cartItem),
                  child: const Padding(padding: EdgeInsets.all(4), child: Icon(Icons.remove, size: 14)),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(cartItem.quantity.toString(), style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 12)),
                ),
                InkWell(
                  onTap: () => _increaseQuantity(cartItem),
                  child: const Padding(padding: EdgeInsets.all(4), child: Icon(Icons.add, size: 14)),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          // Total Price
          Text('\$${cartItem.totalPrice.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
          // Remove Button
          InkWell(
            onTap: () => _removeItem(cartItem),
            child: Padding(
              padding: const EdgeInsets.only(left: 8),
              child: Icon(Icons.close, size: 16, color: Colors.red[400]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(16)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () => Navigator.of(context).pushNamed('/cart'),
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    side: BorderSide(color: AppColors.primary),
                  ),
                  child: Text(
                    'View Cart',
                    style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600, fontSize: 12),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton(
                  onPressed: _proceedToCheckout,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: const Text('Checkout', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _increaseQuantity(CartItem cartItem) {
    if (cartItem.product.id != null) {
      if (cartItem.quantity < cartItem.product.stock) {
        _cartService.updateQuantity(cartItem.product.id!, cartItem.quantity + 1);
      } else {
        _showStockLimitMessage();
      }
    }
  }

  void _decreaseQuantity(CartItem cartItem) {
    if (cartItem.product.id != null) {
      _cartService.updateQuantity(cartItem.product.id!, cartItem.quantity - 1);
    }
  }

  void _removeItem(CartItem cartItem) {
    if (cartItem.product.id != null) {
      _cartService.removeFromCart(cartItem.product.id!);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${cartItem.product.name} removed from cart'), duration: const Duration(seconds: 2)));
    }
  }

  void _showStockLimitMessage() {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Cannot add more items. Stock limit reached.'), duration: Duration(seconds: 2)));
  }

  void _proceedToCheckout() {
    // Close the floating cart first
    setState(() {
      _isExpanded = false;
    });
    _animationController.reverse();

    // Show checkout dialog
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Checkout'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Order Summary:'),
            const SizedBox(height: 8),
            Text('Items: ${_cartService.itemCount}'),
            Text('Total: \$${_cartService.totalPrice.toStringAsFixed(2)}'),
            const SizedBox(height: 16),
            const Text('Checkout functionality would be implemented here.'),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _cartService.clearCart();
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Order placed successfully!'), duration: Duration(seconds: 3)));
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white),
            child: const Text('Place Order'),
          ),
        ],
      ),
    );
  }
}
