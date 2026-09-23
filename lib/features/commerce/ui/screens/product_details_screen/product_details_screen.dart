import 'package:ecommerce_c19/core/di/di.dart';
import 'package:ecommerce_c19/core/routes/app_router.dart';
import 'package:ecommerce_c19/core/theme/colors.dart';
import 'package:ecommerce_c19/features/cart/ui/cart/cubit/cart_cubit.dart';
import 'package:ecommerce_c19/features/cart/ui/cart/cubit/cart_state.dart';
import 'package:ecommerce_c19/features/commerce/domain/entity/product.dart';
import 'package:ecommerce_c19/features/common/widgets/qty_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductDetailsScreen extends StatefulWidget {
  final Product product;

  const ProductDetailsScreen({
    super.key,
    required this.product,
  });

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  final PageController _pageController = PageController();
  int _currentImageIndex = 0;
  int _selectedSizeIndex = 2; // Default selected size (e.g. 40)
  int _selectedColorIndex = 1; // Default selected color (e.g. maroon/red)
  bool _isDescriptionExpanded = false;
  int _localQuantity = 1;

  final List<int> _sizes = [38, 39, 40, 41, 42];
  final List<Color> _colors = [
    const Color(0xFF2C2C2C),
    const Color(0xFFBC3020),
    const Color(0xFF0F75E4),
    const Color(0xFF00B038),
    const Color(0xFFFF6961),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  List<String> _getProductImages() {
    final List<String> list = [];
    if (widget.product.images.isNotEmpty) {
      list.addAll(widget.product.images.where((img) => img.isNotEmpty));
    }
    if (list.isEmpty && widget.product.imageCover.isNotEmpty) {
      list.add(widget.product.imageCover);
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final images = _getProductImages();
    final cartCubit = getIt<CartCubit>();

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: AppColors.primary,
            size: 22,
          ),
          onPressed: () => Navigator.maybePop(context),
        ),
        title: const Text(
          'Product Details',
          style: TextStyle(
            color: AppColors.textDark,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.search,
              color: AppColors.primary,
              size: 26,
            ),
          ),
          BlocBuilder<CartCubit, CartState>(
            builder: (context, state) {
              final cartCount = state.cartApi.data?.products.length ?? 0;
              return Stack(
                alignment: Alignment.center,
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.push(context, AppRouter.cart);
                    },
                    icon: const Icon(
                      Icons.shopping_cart_outlined,
                      color: AppColors.primary,
                      size: 26,
                    ),
                  ),
                  if (cartCount > 0)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: AppColors.error,
                          shape: BoxShape.circle,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 16,
                          minHeight: 16,
                        ),
                        child: Text(
                          '$cartCount',
                          style: const TextStyle(
                            color: AppColors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Image Slider Box
                    _buildImageSlider(images),
                    const SizedBox(height: 20),

                    // Title and Price Row
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            widget.product.title,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textDark,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'EGP ${widget.product.price}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textDark,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),

                    // Sold, Ratings and Quantity Row
                    BlocBuilder<CartCubit, CartState>(
                      builder: (context, state) {
                        final Product? cartProduct = state.isInCart(widget.product.id);
                        final bool isLoading = state.cartApi.isLoading &&
                            state.productIds.contains(widget.product.id);

                        return Row(
                          children: [
                            // Sold Count Badge
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: AppColors.primary.withValues(alpha: 0.3),
                                  width: 1.2,
                                ),
                              ),
                              child: Text(
                                '${widget.product.sold} Sold',
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.textDark,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),

                            // Rating
                            const Icon(
                              Icons.star,
                              color: Colors.amber,
                              size: 18,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${widget.product.ratingsAverage} (${widget.product.ratingsQuantity})',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textDark,
                              ),
                            ),
                            const Spacer(),

                            // Quantity Control
                            if (isLoading)
                              QtyControlWidget(
                                qty: cartProduct?.cartQuantity.toInt() ?? _localQuantity,
                                onPlusClick: null,
                                onMinusClick: null,
                              )
                            else if (cartProduct != null)
                              QtyControlWidget(
                                qty: cartProduct.cartQuantity.toInt(),
                                onPlusClick: (qty) {
                                  cartCubit.updateCartQty(widget.product.id, qty + 1);
                                },
                                onMinusClick: (qty) {
                                  if (qty > 1) {
                                    cartCubit.updateCartQty(widget.product.id, qty - 1);
                                  } else {
                                    cartCubit.removeFromCart(widget.product.id);
                                  }
                                },
                              )
                            else
                              QtyControlWidget(
                                qty: _localQuantity,
                                onPlusClick: (qty) {
                                  setState(() {
                                    _localQuantity++;
                                  });
                                },
                                onMinusClick: (qty) {
                                  if (_localQuantity > 1) {
                                    setState(() {
                                      _localQuantity--;
                                    });
                                  }
                                },
                              ),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 20),

                    // Description Section
                    const Text(
                      'Description',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _buildDescriptionText(),
                    const SizedBox(height: 20),

                    // Size Section
                    const Text(
                      'Size',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildSizeSelector(),
                    const SizedBox(height: 20),

                    // Color Section
                    const Text(
                      'Color',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildColorSelector(),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),

            // Bottom Bar: Total Price and Add to Cart Button / QtyControlWidget
            _buildBottomBar(cartCubit),
          ],
        ),
      ),
    );
  }

  Widget _buildImageSlider(List<String> images) {
    return Container(
      height: 280,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.2),
          width: 1.5,
        ),
      ),
      child: Stack(
        children: [
          // Images PageView
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: images.isNotEmpty
                ? PageView.builder(
                    controller: _pageController,
                    itemCount: images.length,
                    onPageChanged: (index) {
                      setState(() {
                        _currentImageIndex = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Image.network(
                          images[index],
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) => const Center(
                            child: Icon(Icons.image_not_supported,
                                size: 50, color: AppColors.grey),
                          ),
                        ),
                      );
                    },
                  )
                : const Center(
                    child: Icon(Icons.image, size: 50, color: AppColors.grey),
                  ),
          ),

          // Favorite Heart Button
          Positioned(
            top: 14,
            right: 14,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: const Icon(
                Icons.favorite_border,
                color: AppColors.primary,
                size: 22,
              ),
            ),
          ),

          // Indicator Dots at Bottom
          if (images.length > 1)
            Positioned(
              bottom: 12,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(images.length, (index) {
                  final bool isSelected = index == _currentImageIndex;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    height: 8,
                    width: isSelected ? 24 : 8,
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primary : AppColors.transparent,
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(
                        color: AppColors.primary,
                        width: 1.2,
                      ),
                    ),
                  );
                }),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildDescriptionText() {
    final description = widget.product.description.trim();
    if (description.isEmpty) {
      return const Text(
        'No description available for this product.',
        style: TextStyle(
          fontSize: 14,
          color: AppColors.grey,
          height: 1.4,
        ),
      );
    }

    final bool isLong = description.length > 120;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          description,
          maxLines: _isDescriptionExpanded ? null : 3,
          overflow: _isDescriptionExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 14,
            color: AppColors.textDark.withValues(alpha: 0.7),
            height: 1.4,
          ),
        ),
        if (isLong)
          GestureDetector(
            onTap: () {
              setState(() {
                _isDescriptionExpanded = !_isDescriptionExpanded;
              });
            },
            child: Padding(
              padding: const EdgeInsets.only(top: 4.0),
              child: Text(
                _isDescriptionExpanded ? 'Read Less' : 'Read More',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildSizeSelector() {
    return Row(
      children: List.generate(_sizes.length, (index) {
        final isSelected = index == _selectedSizeIndex;
        final size = _sizes[index];

        return GestureDetector(
          onTap: () {
            setState(() {
              _selectedSizeIndex = index;
            });
          },
          child: Container(
            margin: const EdgeInsets.only(right: 14),
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected ? AppColors.primary : AppColors.transparent,
            ),
            alignment: Alignment.center,
            child: Text(
              '$size',
              style: TextStyle(
                fontSize: 15,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                color: isSelected ? AppColors.white : AppColors.textDark,
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildColorSelector() {
    return Row(
      children: List.generate(_colors.length, (index) {
        final isSelected = index == _selectedColorIndex;
        final color = _colors[index];

        return GestureDetector(
          onTap: () {
            setState(() {
              _selectedColorIndex = index;
            });
          },
          child: Container(
            margin: const EdgeInsets.only(right: 14),
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color,
            ),
            child: isSelected
                ? const Icon(
                    Icons.check,
                    color: AppColors.white,
                    size: 20,
                  )
                : null,
          ),
        );
      }),
    );
  }

  Widget _buildBottomBar(CartCubit cartCubit) {
    return BlocBuilder<CartCubit, CartState>(
      builder: (context, state) {
        final Product? cartProduct = state.isInCart(widget.product.id);
        final bool isLoading = state.cartApi.isLoading &&
            state.productIds.contains(widget.product.id);
        final currentQty = cartProduct != null
            ? cartProduct.cartQuantity.toInt()
            : _localQuantity;
        final totalPrice = widget.product.price * currentQty;

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          decoration: BoxDecoration(
            color: AppColors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: Row(
            children: [
              // Total Price Section
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Total price',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'EGP $totalPrice',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 24),

              // Action button: QtyControlWidget if in cart, Add to cart button if not in cart
              Expanded(
                child: cartProduct != null
                    ? Align(
                        alignment: Alignment.centerRight,
                        child: isLoading
                            ? QtyControlWidget(
                                qty: cartProduct.cartQuantity.toInt(),
                                onPlusClick: null,
                                onMinusClick: null,
                              )
                            : QtyControlWidget(
                                qty: cartProduct.cartQuantity.toInt(),
                                onPlusClick: (qty) {
                                  cartCubit.updateCartQty(widget.product.id, qty + 1);
                                },
                                onMinusClick: (qty) {
                                  if (qty > 1) {
                                    cartCubit.updateCartQty(widget.product.id, qty - 1);
                                  } else {
                                    cartCubit.removeFromCart(widget.product.id);
                                  }
                                },
                              ),
                      )
                    : SizedBox(
                        height: 50,
                        child: ElevatedButton(
                          onPressed: isLoading
                              ? null
                              : () {
                                  cartCubit.addToCart(widget.product.id);
                                  if (_localQuantity > 1) {
                                    Future.delayed(
                                      const Duration(milliseconds: 600),
                                      () {
                                        cartCubit.updateCartQty(
                                          widget.product.id,
                                          _localQuantity,
                                        );
                                      },
                                    );
                                  }
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                            elevation: 0,
                          ),
                          child: isLoading
                              ? const SizedBox(
                                  width: 22,
                                  height: 22,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: AppColors.white,
                                  ),
                                )
                              : const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.shopping_cart_outlined,
                                      color: AppColors.white,
                                      size: 20,
                                    ),
                                    SizedBox(width: 10),
                                    Text(
                                      'Add to cart',
                                      style: TextStyle(
                                        color: AppColors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}
