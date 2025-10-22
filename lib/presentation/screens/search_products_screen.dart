import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:royextask/core/constants/app_colors.dart';
import 'package:royextask/presentation/controllers/product_controller.dart';
import 'package:royextask/presentation/widgets/category_tab.dart';
import 'package:royextask/presentation/widgets/custom_button.dart';
import 'package:royextask/presentation/widgets/filter_chip_button.dart';
import 'package:royextask/presentation/widgets/product_card.dart';
import 'package:royextask/presentation/widgets/search_field.dart';

class ProductSearchScreen extends StatelessWidget {
  const ProductSearchScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProductController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(10)),
              border: Border.all(width: 0.3, color: AppColors.textSecondary),
            ),

            child: IconButton(
              icon: const Icon(
                Icons.arrow_back_rounded,
                color: AppColors.textPrimary,
                size: 20,
              ),
              onPressed: () => Get.back(),
            ),
          ),
        ),
        title: const Text(
          'Search Products',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined, size: 24),
                onPressed: () {},
              ),
              Positioned(
                right: 15,
                top: 14,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.black, width: 1.5),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: AppColors.white,
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: Column(
              children: [
                GetBuilder<ProductController>(
                  builder: (ctrl) => SearchField(
                    controller: ctrl.searchController,
                    hint: 'Jersey',
                    onChanged: (value) => ctrl.update(),
                    onClear: ctrl.clearSearch,
                  ),
                ),
                const SizedBox(height: 12),

                Row(
                  children: [
                    Obx(
                      () => FilterChipButton(
                        icon: Icons.bookmark_border,
                        label: 'Save search',
                        onPressed: () {
                          controller.isSaveSearchActive.value =
                              !controller.isSaveSearchActive.value;
                        },
                        isActive: controller.isSaveSearchActive.value,
                      ),
                    ),
                    const Spacer(),
                    FilterChipButton(
                      icon: Icons.sort,
                      label: 'Sort by',
                      onPressed: () {
                        _showSortBottomSheet(context, controller);
                      },
                    ),
                    const SizedBox(width: 8),
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        FilterChipButton(
                          icon: Icons.filter_list,
                          label: 'Filter',
                          onPressed: () {
                            _showFilterBottomSheet(context, controller);
                          },
                        ),

                        Obx(() {
                          final count = controller.activeFiltersCount;
                          if (count == 0) return const SizedBox.shrink();

                          return Positioned(
                            right: -4,
                            top: -4,
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColors.white,
                                  width: 1.5,
                                ),
                              ),
                              constraints: const BoxConstraints(
                                minWidth: 18,
                                minHeight: 18,
                              ),
                              child: Text(
                                count > 4 ? '4+' : count.toString(),
                                style: const TextStyle(
                                  color: AppColors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          );
                        }),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          Container(
            color: AppColors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Obx(
                () => Row(
                  children: [
                    CategoryTab(
                      label: 'All',
                      isSelected: controller.selectedCategory.value == 'All',
                      onTap: () => controller.setCategory('All'),
                    ),
                    const SizedBox(width: 8),
                    CategoryTab(
                      label: 'Make offer',
                      isSelected:
                          controller.selectedCategory.value == 'Make offer',
                      onTap: () => controller.setCategory('Make offer'),
                    ),
                    const SizedBox(width: 8),
                    CategoryTab(
                      label: 'Buy it now',
                      isSelected:
                          controller.selectedCategory.value == 'Buy it now',
                      onTap: () => controller.setCategory('Buy it now'),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Obx(
                () => Text(
                  'Showing ${controller.totalResults.value} Results',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),

          Expanded(
            child: Obx(
              () => controller.isLoading.value
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                      ),
                    )
                  : GridView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 0.58,
                          ),
                      itemCount: controller.products.length,
                      itemBuilder: (context, index) {
                        return ProductCard(
                          product: controller.products[index],
                          onTap: () {},
                          onFavoriteChanged: (isFavorite) {
                            controller.toggleFavorite(index);
                          },
                        );
                      },
                    ),
            ),
          ),
        ],
      ),
    );
  }

  void _showSortBottomSheet(
    BuildContext context,
    ProductController controller,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Sort by',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            _buildSortOption('Price: Low to High', controller),
            _buildSortOption('Price: High to Low', controller),
            _buildSortOption('Newest First', controller),
            _buildSortOption('Ending Soon', controller),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  Widget _buildSortOption(String label, ProductController controller) {
    return InkWell(
      onTap: () {
        controller.sortBy.value = label;
        Get.back();
        controller.applyFilters();
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontSize: 15)),
            if (controller.sortBy.value == label)
              const Icon(Icons.check, color: AppColors.primary, size: 20),
          ],
        ),
      ),
    );
  }

  void _showFilterBottomSheet(
    BuildContext context,
    ProductController controller,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        expand: false,
        builder: (context, scrollController) => Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Filters',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  TextButton(
                    onPressed: () {
                      controller.clearFilters();
                    },
                    child: const Text('Clear All'),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              Expanded(
                child: ListView(
                  controller: scrollController,
                  children: [
                    const Text(
                      'Price Range',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: controller.priceFromController,
                            decoration: const InputDecoration(
                              labelText: 'Min',
                              prefixText: 'AED ',
                              border: OutlineInputBorder(),
                            ),
                            keyboardType: TextInputType.number,
                            onChanged: (value) {
                              controller.priceFrom.value =
                                  int.tryParse(value) ?? 0;
                            },
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          child: Text('-'),
                        ),
                        Expanded(
                          child: TextField(
                            controller: controller.priceToController,
                            decoration: const InputDecoration(
                              labelText: 'Max',
                              prefixText: 'AED ',
                              border: OutlineInputBorder(),
                            ),
                            keyboardType: TextInputType.number,
                            onChanged: (value) {
                              controller.priceTo.value =
                                  int.tryParse(value) ?? 0;
                            },
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    const Text(
                      'Category',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _buildCategoryChip('Shirts', 1, controller),
                        _buildCategoryChip('Jerseys', 2, controller),
                        _buildCategoryChip('T-Shirts', 3, controller),
                        _buildCategoryChip('Bags', 4, controller),
                        _buildCategoryChip('Shoes', 5, controller),
                      ],
                    ),

                    const SizedBox(height: 24),

                    const Text(
                      'Size',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _buildSizeChip('S', 1, controller),
                        _buildSizeChip('M', 2, controller),
                        _buildSizeChip('L', 3, controller),
                        _buildSizeChip('XL', 4, controller),
                        _buildSizeChip('XXL', 5, controller),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              CustomButton(
                text: 'Apply Filters',
                onPressed: () {
                  Get.back();
                  controller.applyFilters();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryChip(
    String label,
    int id,
    ProductController controller,
  ) {
    return Obx(() {
      final isSelected = controller.selectedCategoryIds.contains(id);
      return FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (selected) {
          if (selected) {
            controller.selectedCategoryIds.add(id);
          } else {
            controller.selectedCategoryIds.remove(id);
          }
        },
        selectedColor: AppColors.primary.withOpacity(0.2),
        checkmarkColor: AppColors.primary,
        backgroundColor: AppColors.white,
        side: BorderSide(
          color: isSelected ? AppColors.primary : AppColors.inputBorder,
        ),
        labelStyle: TextStyle(
          color: isSelected ? AppColors.primary : AppColors.textSecondary,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
        ),
      );
    });
  }

  Widget _buildSizeChip(String label, int id, ProductController controller) {
    return Obx(() {
      final isSelected = controller.selectedSizeIds.contains(id);
      return FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (selected) {
          if (selected) {
            controller.selectedSizeIds.add(id);
          } else {
            controller.selectedSizeIds.remove(id);
          }
        },
        selectedColor: AppColors.primary.withOpacity(0.2),
        checkmarkColor: AppColors.primary,
        backgroundColor: AppColors.white,
        side: BorderSide(
          color: isSelected ? AppColors.primary : AppColors.inputBorder,
        ),
        labelStyle: TextStyle(
          color: isSelected ? AppColors.primary : AppColors.textSecondary,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
        ),
      );
    });
  }
}
