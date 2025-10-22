import 'package:flutter/material.dart';
import 'package:royextask/core/constants/app_colors.dart';
import 'package:royextask/data/models/product_model.dart';

class ProductCard extends StatefulWidget {
  final ProductModel product;
  final VoidCallback? onTap;
  final Function(bool)? onFavoriteChanged;
  final VoidCallback? onBuyNow;
  final VoidCallback? onMakeOffer;
  final VoidCallback? onAddToCart;

  const ProductCard({
    super.key,
    required this.product,
    this.onTap,
    this.onFavoriteChanged,
    this.onBuyNow,
    this.onMakeOffer,
    this.onAddToCart,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        transform: Matrix4.translationValues(0, _isHovered ? -4 : 0, 0),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
        child: GestureDetector(
          onTap: widget.onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Container(
                    height: 190,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 236, 236, 234),
                      borderRadius: const BorderRadius.all(Radius.circular(10)),
                    ),
                    padding: EdgeInsets.all(20),
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(12),
                      ),
                      child: widget.product.imageUrl != null
                          ? Image.asset(
                              widget.product.imageUrl!,
                              fit: BoxFit.contain,
                              errorBuilder: (_, __, ___) => const Icon(
                                Icons.image_not_supported_outlined,
                                size: 50,
                                color: Colors.grey,
                              ),
                            )
                          : const Icon(
                              Icons.image_outlined,
                              size: 50,
                              color: Colors.grey,
                            ),
                    ),
                  ),

                  if (widget.product.timeLeft != null)
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 3,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.redLight,
                          borderRadius: BorderRadius.circular(6),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Text(
                          widget.product.timeLeft!,
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ),

                  Positioned(
                    top: 8,
                    right: 8,
                    child: GestureDetector(
                      onTap: () {
                        final newState = !(widget.product.isFavorite ?? false);
                        widget.onFavoriteChanged?.call(newState);
                      },
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                        child: Icon(
                          widget.product.isFavorite ?? false
                              ? Icons.favorite
                              : Icons.favorite_border,
                          size: 16,
                          color: widget.product.isFavorite ?? false
                              ? AppColors.red
                              : AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.product.title ?? '',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 8),

                      Row(
                        children: [
                          const Text(
                            'Now At: ',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.normal,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          Text(
                            'AED ${widget.product.currentPrice?.toStringAsFixed(0) ?? '0'}',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          if (widget.product.bidsCount != null &&
                              widget.product.bidsCount! > 0)
                            Text(
                              ' (${widget.product.bidsCount} bids)',
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 4),

                      if (widget.product.estimatePrice != null)
                        Row(
                          children: [
                            Text(
                              'Estimate:',
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.normal,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            Text(
                              ' AED ${widget.product.estimatePrice!.toStringAsFixed(0)}+',
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      const SizedBox(height: 4),

                      if (widget.product.buyNowPrice != null)
                        Row(
                          children: [
                            Text(
                              'Buy Now:',
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.normal,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            Text(
                              ' AED ${widget.product.buyNowPrice!.toStringAsFixed(0)}',
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ],
                        ),

                      const Spacer(),

                      _buildActionButtons(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    final hasAuction =
        widget.product.bidsCount != 0 || widget.product.timeLeft != null;

    if (hasAuction) {
      return Row(
        children: [
          Expanded(
            child: _ActionButton(
              label: 'Buy it now',
              onPressed: widget.onBuyNow ?? () {},
              isPrimary: false,
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: _ActionButton(
              label: 'Make offer',
              onPressed: widget.onMakeOffer ?? () {},
              isPrimary: true,
            ),
          ),
        ],
      );
    } else {
      return Row(
        children: [
          Expanded(
            child: _ActionButton(
              label: 'Add to cart',
              onPressed: widget.onAddToCart ?? () {},
              isPrimary: false,
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: _ActionButton(
              label: 'Buy it now',
              onPressed: widget.onBuyNow ?? () {},
              isPrimary: true,
            ),
          ),
        ],
      );
    }
  }
}

class _ActionButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final bool isPrimary;

  const _ActionButton({
    Key? key,
    required this.label,
    required this.onPressed,
    this.isPrimary = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 34,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isPrimary ? AppColors.primary : AppColors.white,
          foregroundColor: isPrimary ? AppColors.white : AppColors.textPrimary,
          elevation: 0,
          minimumSize: const Size.fromHeight(34),
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6),
            side: BorderSide(
              color: isPrimary ? AppColors.primary : AppColors.inputBorder,
            ),
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}
