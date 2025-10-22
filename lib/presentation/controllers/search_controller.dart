import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:royextask/core/constants/app_colors.dart';
import 'package:royextask/data/models/product_model.dart';
import 'package:royextask/data/services/product_service.dart';

class SearchControllerr extends GetxController {
  final TextEditingController searchController = TextEditingController(
    text: 'Jersey',
  );
  final RxList<ProductModel> products = <ProductModel>[].obs;
  final RxList<ProductModel> allProducts = <ProductModel>[].obs;
  final RxString selectedFilter = 'All'.obs;
  final RxString selectedSort = ''.obs;
  final RxBool isLoading = false.obs;

  final RxList<int> selectedCategories = <int>[].obs;
  final RxInt priceFrom = 0.obs;
  final RxInt priceTo = 0.obs;
  final RxList<String> selectedSizes = <String>[].obs;
  final RxInt currentPage = 1.obs;
  final RxInt pageSize = 20.obs;

  @override
  void onInit() {
    super.onInit();

    searchProducts();

    searchController.addListener(() {
      update();
    });
  }

  Future<void> searchProducts() async {
    isLoading.value = true;

    final result = await ProductService.getFilterDetails(
      keyword: searchController.text.trim(),
      categoryIds: selectedCategories.isEmpty ? null : selectedCategories,
      priceFrom: priceFrom.value > 0 ? priceFrom.value : null,
      priceTo: priceTo.value > 0 ? priceTo.value : null,
      productSizes: selectedSizes.isEmpty ? null : selectedSizes,
      sort: selectedSort.value.isEmpty ? null : selectedSort.value,
      pageSize: pageSize.value,
      pageCount: currentPage.value,
    );

    isLoading.value = false;

    if (result['success']) {
      final data = result['data'];

      List<ProductModel> fetchedProducts = [];

      if (data != null) {
        dynamic productsData =
            data['products'] ?? data['data'] ?? data['items'] ?? data['result'];

        if (productsData != null && productsData is List) {
          fetchedProducts = productsData
              .map((json) => ProductModel.fromJson(json))
              .toList();
        } else if (data is List) {
          fetchedProducts = data
              .map((json) => ProductModel.fromJson(json))
              .toList();
        }
      }

      allProducts.value = fetchedProducts;
      applyFilter();

      if (fetchedProducts.isEmpty && searchController.text.isNotEmpty) {
        Get.snackbar(
          'Info',
          'No products found for "${searchController.text}"',
          snackPosition: SnackPosition.TOP,
          backgroundColor: AppColors.primary,
          colorText: Colors.white,
          duration: Duration(seconds: 2),
        );
      }
    } else {
      Get.snackbar(
        'Error',
        result['error'] ?? 'Failed to load products',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: Duration(seconds: 3),
      );
    }
  }

  void applyFilter() {
    if (selectedFilter.value == 'All') {
      products.value = allProducts;
    } else if (selectedFilter.value == 'Make offer') {
      products.value = allProducts
          .where((p) => p.estimatePrice != null)
          .toList();
    } else if (selectedFilter.value == 'Buy it now') {
      products.value = allProducts.where((p) => p.buyNowPrice != null).toList();
    }
  }

  void setFilter(String filter) {
    selectedFilter.value = filter;
    applyFilter();
  }

  void setSort(String sort) {
    selectedSort.value = sort;
    searchProducts();
  }

  String getSortLabel() {
    switch (selectedSort.value) {
      case 'price_asc':
        return 'Price: Low';
      case 'price_desc':
        return 'Price: High';
      case 'newest':
        return 'Newest';
      case 'popular':
        return 'Popular';
      default:
        return 'Sort by';
    }
  }

  void showSortOptions() {
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              margin: EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                color: AppColors.inputBorder,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Text(
              'Sort By',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 20),
            _SortOption(
              title: 'Price: Low to High',
              value: 'price_asc',
              isSelected: selectedSort.value == 'price_asc',
              onTap: () {
                setSort('price_asc');
                Get.back();
              },
            ),
            _SortOption(
              title: 'Price: High to Low',
              value: 'price_desc',
              isSelected: selectedSort.value == 'price_desc',
              onTap: () {
                setSort('price_desc');
                Get.back();
              },
            ),
            _SortOption(
              title: 'Newest First',
              value: 'newest',
              isSelected: selectedSort.value == 'newest',
              onTap: () {
                setSort('newest');
                Get.back();
              },
            ),
            _SortOption(
              title: 'Most Popular',
              value: 'popular',
              isSelected: selectedSort.value == 'popular',
              onTap: () {
                setSort('popular');
                Get.back();
              },
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
      backgroundColor: Colors.transparent,
      isDismissible: true,
    );
  }

  void showFilterOptions() {
    Get.bottomSheet(
      Container(
        height: Get.height * 0.7,
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 4,
              margin: EdgeInsets.only(bottom: 20),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.inputBorder,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Text(
              'Filter',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Price Range',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              labelText: 'From',
                              border: OutlineInputBorder(),
                              prefixText: 'AED ',
                            ),
                            onChanged: (value) {
                              priceFrom.value = int.tryParse(value) ?? 0;
                            },
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              labelText: 'To',
                              border: OutlineInputBorder(),
                              prefixText: 'AED ',
                            ),
                            onChanged: (value) {
                              priceTo.value = int.tryParse(value) ?? 0;
                            },
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24),
                    Text(
                      'Product Size',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: ['S', 'M', 'L', 'XL', 'XXL'].map((size) {
                        return Obx(
                          () => FilterChip(
                            label: Text(size),
                            selected: selectedSizes.contains(size),
                            onSelected: (selected) {
                              if (selected) {
                                selectedSizes.add(size);
                              } else {
                                selectedSizes.remove(size);
                              }
                            },
                            selectedColor: AppColors.primary,
                            checkmarkColor: Colors.white,
                            labelStyle: TextStyle(
                              color: selectedSizes.contains(size)
                                  ? Colors.white
                                  : AppColors.textPrimary,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      priceFrom.value = 0;
                      priceTo.value = 0;
                      selectedSizes.clear();
                      selectedCategories.clear();
                      selectedSort.value = '';
                      Get.back();
                      searchProducts();
                    },
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: Text('Reset'),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: ElevatedButton(
                    onPressed: () {
                      Get.back();
                      searchProducts();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      padding: EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: Text(
                      'Apply Filters',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      backgroundColor: Colors.transparent,
      isDismissible: true,
      isScrollControlled: true,
    );
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}

class _SortOption extends StatelessWidget {
  final String title;
  final String value;
  final bool isSelected;
  final VoidCallback onTap;

  const _SortOption({
    Key? key,
    required this.title,
    required this.value,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        title,
        style: TextStyle(
          color: isSelected ? AppColors.primary : AppColors.textPrimary,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
      trailing: isSelected ? Icon(Icons.check, color: AppColors.primary) : null,
      onTap: onTap,
    );
  }
}
