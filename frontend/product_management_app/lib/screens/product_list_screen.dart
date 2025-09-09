import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/api_service.dart';
import '../widgets/product_card.dart';
import '../widgets/add_product_dialog.dart';
import '../widgets/edit_product_dialog.dart';
import '../widgets/product_details_dialog.dart';
import '../widgets/delete_confirmation_dialog.dart';
import '../widgets/floating_cart_widget.dart';
import '../constants/app_theme.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  List<Product> products = [];
  List<Product> filteredProducts = [];
  bool isLoading = true;
  String? errorMessage;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterProducts() {
    setState(() {
      if (_searchQuery.isEmpty) {
        filteredProducts = products;
      } else {
        filteredProducts = products.where((product) {
          return product.name.toLowerCase().contains(_searchQuery.toLowerCase()) || product.description.toLowerCase().contains(_searchQuery.toLowerCase());
        }).toList();
      }
    });
  }

  Future<void> _loadProducts() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final loadedProducts = await ApiService.getProducts();
      setState(() {
        products = loadedProducts;
        filteredProducts = loadedProducts;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = e.toString();
        isLoading = false;
      });
    }
  }

  Future<void> _showAddProductDialog() async {
    final result = await showDialog<Product>(context: context, builder: (context) => const AddProductDialog());

    if (result != null) {
      _loadProducts(); // Refresh the list
    }
  }

  Future<void> _showEditProductDialog(Product product) async {
    final result = await showDialog<Product>(
      context: context,
      builder: (context) => EditProductDialog(product: product),
    );

    if (result != null) {
      _loadProducts(); // Refresh the list
    }
  }

  Future<void> _showProductDetails(Product product) async {
    await showDialog(
      context: context,
      builder: (context) => ProductDetailsDialog(product: product),
    );
  }

  Future<void> _showDeleteConfirmation(Product product) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => DeleteConfirmationDialog(product: product),
    );

    if (result == true) {
      _loadProducts(); // Refresh the list
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          Column(
            children: [
              // Header Section
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  boxShadow: [BoxShadow(color: AppColors.shadow, offset: const Offset(0, 1), blurRadius: 3, spreadRadius: 0)],
                ),
                child: Column(
                  children: [
                    // Title and Add Button Row
                    Row(
                      children: [
                        Text('Products', style: AppTypography.h1.copyWith(fontSize: 28)),
                        const Spacer(),
                        ElevatedButton.icon(
                          onPressed: _showAddProductDialog,
                          icon: const Icon(Icons.add, size: 20),
                          label: const Text('Add Product'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.md),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppBorderRadius.md)),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: AppSpacing.lg),
                    // Search Bar
                    Container(
                      height: 48,
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(AppBorderRadius.lg),
                        border: Border.all(color: AppColors.border),
                        boxShadow: [BoxShadow(color: AppColors.shadow, offset: const Offset(0, 1), blurRadius: 2, spreadRadius: 0)],
                      ),
                      child: TextField(
                        controller: _searchController,
                        onChanged: (value) {
                          setState(() {
                            _searchQuery = value;
                          });
                          _filterProducts();
                        },
                        style: AppTypography.bodyMedium.copyWith(color: AppColors.textPrimary),
                        decoration: InputDecoration(
                          hintText: 'Search products by name or description...',
                          hintStyle: AppTypography.bodyMedium.copyWith(color: AppColors.textTertiary),
                          prefixIcon: Icon(Icons.search, color: AppColors.textTertiary, size: 20),
                          suffixIcon: _searchQuery.isNotEmpty
                              ? IconButton(
                                  icon: Icon(Icons.clear, color: AppColors.textTertiary, size: 20),
                                  onPressed: () {
                                    _searchController.clear();
                                    setState(() {
                                      _searchQuery = '';
                                    });
                                    _filterProducts();
                                  },
                                )
                              : null,
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.md),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Content Section
              Expanded(
                child: isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : errorMessage != null
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.error_outline, size: 64, color: AppColors.textTertiary),
                            SizedBox(height: AppSpacing.md),
                            Text('Error: $errorMessage', style: AppTypography.bodyLarge, textAlign: TextAlign.center),
                            SizedBox(height: AppSpacing.md),
                            ElevatedButton(onPressed: _loadProducts, child: const Text('Retry')),
                          ],
                        ),
                      )
                    : products.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: EdgeInsets.all(AppSpacing.xl),
                              decoration: BoxDecoration(color: AppColors.surfaceVariant, borderRadius: BorderRadius.circular(AppBorderRadius.xl)),
                              child: Icon(Icons.inventory_2_outlined, size: 64, color: AppColors.textTertiary),
                            ),
                            SizedBox(height: AppSpacing.lg),
                            Text('No products found', style: AppTypography.h3.copyWith(color: AppColors.textSecondary)),
                            SizedBox(height: AppSpacing.sm),
                            Text('Get started by adding your first product', style: AppTypography.bodyMedium),
                            SizedBox(height: AppSpacing.lg),
                            ElevatedButton.icon(onPressed: _showAddProductDialog, icon: const Icon(Icons.add), label: const Text('Add Product')),
                          ],
                        ),
                      )
                    : filteredProducts.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: EdgeInsets.all(AppSpacing.xl),
                              decoration: BoxDecoration(color: AppColors.surfaceVariant, borderRadius: BorderRadius.circular(AppBorderRadius.xl)),
                              child: Icon(Icons.search_off, size: 64, color: AppColors.textTertiary),
                            ),
                            SizedBox(height: AppSpacing.lg),
                            Text('No products match your search', style: AppTypography.h3.copyWith(color: AppColors.textSecondary)),
                            SizedBox(height: AppSpacing.sm),
                            Text('Try adjusting your search terms', style: AppTypography.bodyMedium),
                          ],
                        ),
                      )
                    : Padding(
                        padding: EdgeInsets.all(AppSpacing.lg),
                        child: GridView.builder(
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: _getCrossAxisCount(context),
                            crossAxisSpacing: AppSpacing.md,
                            mainAxisSpacing: AppSpacing.md,
                            childAspectRatio: 1.1,
                          ),
                          itemCount: filteredProducts.length,
                          itemBuilder: (context, index) {
                            final product = filteredProducts[index];
                            return ProductCard(
                              product: product,
                              onView: () => _showProductDetails(product),
                              onEdit: () => _showEditProductDialog(product),
                              onDelete: () => _showDeleteConfirmation(product),
                            );
                          },
                        ),
                      ),
              ),
            ],
          ),
          // Floating Cart Widget
          const FloatingCartWidget(),
        ],
      ),
    );
  }

  int _getCrossAxisCount(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 1200) return 4;
    if (width > 800) return 3;
    if (width > 600) return 2;
    return 1;
  }
}
