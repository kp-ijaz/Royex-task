// ignore_for_file: avoid_print
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:royextask/data/models/filter_model.dart';
import 'package:royextask/data/models/product_model.dart';
import 'package:royextask/data/services/api_service.dart';

class ProductController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  final TextEditingController priceFromController = TextEditingController();
  final TextEditingController priceToController = TextEditingController();

  final RxString selectedCategory = 'All'.obs;
  final RxBool isLoading = false.obs;
  final RxList<ProductModel> products = <ProductModel>[].obs;
  final RxInt totalResults = 1200.obs;
  final RxBool isSaveSearchActive = false.obs;

  final RxString sortBy = ''.obs;
  final RxList<int> selectedCategoryIds = <int>[].obs;
  var selectedSizeIds = <int>[].obs;
  final RxInt priceFrom = 0.obs;
  final RxInt priceTo = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadMockProducts();
    searchController.addListener(() {
      update();
    });

    priceFromController.addListener(() {
      priceFrom.value = int.tryParse(priceFromController.text) ?? 0;
    });

    priceToController.addListener(() {
      priceTo.value = int.tryParse(priceToController.text) ?? 0;
    });
  }

  void setCategory(String category) {
    selectedCategory.value = category;
  }

  Future<void> applyFilters() async {
    isLoading.value = true;

    final filter = FilterModel(
      keyword: searchController.text,
      categoryIds: selectedCategoryIds,
      priceFrom: priceFrom.value,
      priceTo: priceTo.value,
      pageSize: 20,
      pageCount: 1,
      sort: sortBy.value,
    );

    final result = await ApiService.getFilterDetails(filter);

    print(result);

    isLoading.value = false;
  }

  void toggleFavorite(int index) {
    if (index >= 0 && index < products.length) {
      final product = products[index];
      final updatedProduct = ProductModel(
        id: product.id,
        title: product.title,
        imageUrl: product.imageUrl,
        currentPrice: product.currentPrice,
        estimatePrice: product.estimatePrice,
        buyNowPrice: product.buyNowPrice,
        bidsCount: product.bidsCount,
        timeLeft: product.timeLeft,
        isFavorite: !(product.isFavorite ?? false),
      );

      products[index] = updatedProduct;
    }
  }

  void clearSearch() {
    searchController.clear();
    update();
  }

  void clearFilters() {
    selectedCategoryIds.clear();
    selectedSizeIds.clear();
    priceFrom.value = 0;
    priceTo.value = 0;
    priceFromController.clear();
    priceToController.clear();
    sortBy.value = '';
  }

  int get activeFiltersCount {
    int count = 0;

    count += selectedCategoryIds.length;

    count += selectedSizeIds.length;

    if (priceFrom.value > 0) count++;
    if (priceTo.value > 0) count++;

    if (sortBy.value.isNotEmpty) count++;

    return count;
  }

  void loadMockProducts() {
    products.value = [
      ProductModel(
        id: 1,
        title:
            'Vinicius Jr Back Signed Brazil 2022 Home Shirt with Fan Style Numbers',
        imageUrl: "assets/images/image1.png",
        currentPrice: 325,
        estimatePrice: 650,
        buyNowPrice: 800,
        bidsCount: 15,
        timeLeft: '17h:12m',
        isFavorite: false,
      ),
      ProductModel(
        id: 2,
        title:
            'Luis Suarez Signed FC Barcelona Nike Authentic Jersey (Beckett)',
        imageUrl: "assets/images/image2.png",
        currentPrice: 80,
        estimatePrice: null,
        buyNowPrice: null,
        bidsCount: 0,
        timeLeft: null,
        isFavorite: false,
      ),
      ProductModel(
        id: 3,
        title:
            'Luis Suarez Signed FC Barcelona Nike Authentic Jersey (Beckett)',
        imageUrl: "assets/images/image3.png",
        currentPrice: 80,
        estimatePrice: null,
        buyNowPrice: null,
        bidsCount: 0,
        timeLeft: null,
        isFavorite: false,
      ),
      ProductModel(
        id: 4,
        title:
            'Vinicius Jr Back Signed Brazil 2022 Home Shirt with Fan Style Numbers',
        imageUrl: "assets/images/image4.png",
        currentPrice: 325,
        estimatePrice: null,
        buyNowPrice: null,
        bidsCount: 15,
        timeLeft: '17h:12m',
        isFavorite: false,
      ),
      ProductModel(
        id: 5,
        title:
            'Vinicius Jr Back Signed Brazil 2022 Home Shirt with Fan Style Numbers',
        imageUrl: "assets/images/image1.png",
        currentPrice: 325,
        estimatePrice: 650,
        buyNowPrice: 800,
        bidsCount: 15,
        timeLeft: '17h:12m',
        isFavorite: false,
      ),
      ProductModel(
        id: 6,
        title:
            'Luis Suarez Signed FC Barcelona Nike Authentic Jersey (Beckett)',
        imageUrl: "assets/images/image2.png",
        currentPrice: 80,
        estimatePrice: null,
        buyNowPrice: null,
        bidsCount: 0,
        timeLeft: null,
        isFavorite: false,
      ),
      ProductModel(
        id: 7,
        title:
            'Luis Suarez Signed FC Barcelona Nike Authentic Jersey (Beckett)',
        imageUrl: "assets/images/image3.png",
        currentPrice: 80,
        estimatePrice: null,
        buyNowPrice: null,
        bidsCount: 0,
        timeLeft: null,
        isFavorite: false,
      ),
      ProductModel(
        id: 8,
        title:
            'Vinicius Jr Back Signed Brazil 2022 Home Shirt with Fan Style Numbers',
        imageUrl: "assets/images/image4.png",
        currentPrice: 325,
        estimatePrice: null,
        buyNowPrice: null,
        bidsCount: 15,
        timeLeft: '17h:12m',
        isFavorite: false,
      ),
      ProductModel(
        id: 9,
        title:
            'Vinicius Jr Back Signed Brazil 2022 Home Shirt with Fan Style Numbers',
        imageUrl: "assets/images/image1.png",
        currentPrice: 325,
        estimatePrice: 650,
        buyNowPrice: 800,
        bidsCount: 15,
        timeLeft: '17h:12m',
        isFavorite: false,
      ),
      ProductModel(
        id: 10,
        title:
            'Luis Suarez Signed FC Barcelona Nike Authentic Jersey (Beckett)',
        imageUrl: "assets/images/image2.png",
        currentPrice: 80,
        estimatePrice: null,
        buyNowPrice: null,
        bidsCount: 0,
        timeLeft: null,
        isFavorite: false,
      ),
      ProductModel(
        id: 11,
        title:
            'Luis Suarez Signed FC Barcelona Nike Authentic Jersey (Beckett)',
        imageUrl: "assets/images/image3.png",
        currentPrice: 80,
        estimatePrice: null,
        buyNowPrice: null,
        bidsCount: 0,
        timeLeft: null,
        isFavorite: false,
      ),
      ProductModel(
        id: 12,
        title:
            'Vinicius Jr Back Signed Brazil 2022 Home Shirt with Fan Style Numbers',
        imageUrl: "assets/images/image4.png",
        currentPrice: 325,
        estimatePrice: null,
        buyNowPrice: null,
        bidsCount: 15,
        timeLeft: '17h:12m',
        isFavorite: false,
      ),
      ProductModel(
        id: 13,
        title:
            'Vinicius Jr Back Signed Brazil 2022 Home Shirt with Fan Style Numbers',
        imageUrl: "assets/images/image1.png",
        currentPrice: 325,
        estimatePrice: 650,
        buyNowPrice: 800,
        bidsCount: 15,
        timeLeft: '17h:12m',
        isFavorite: false,
      ),
      ProductModel(
        id: 14,
        title:
            'Luis Suarez Signed FC Barcelona Nike Authentic Jersey (Beckett)',
        imageUrl: "assets/images/image2.png",
        currentPrice: 80,
        estimatePrice: null,
        buyNowPrice: null,
        bidsCount: 0,
        timeLeft: null,
        isFavorite: false,
      ),
      ProductModel(
        id: 15,
        title:
            'Luis Suarez Signed FC Barcelona Nike Authentic Jersey (Beckett)',
        imageUrl: "assets/images/image3.png",
        currentPrice: 80,
        estimatePrice: null,
        buyNowPrice: null,
        bidsCount: 0,
        timeLeft: null,
        isFavorite: false,
      ),
      ProductModel(
        id: 16,
        title:
            'Vinicius Jr Back Signed Brazil 2022 Home Shirt with Fan Style Numbers',
        imageUrl: "assets/images/image4.png",
        currentPrice: 325,
        estimatePrice: null,
        buyNowPrice: null,
        bidsCount: 15,
        timeLeft: '17h:12m',
        isFavorite: false,
      ),
    ];
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
