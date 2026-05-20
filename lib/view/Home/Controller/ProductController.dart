import 'package:get/get.dart';
import 'package:shopping_app/Model/ProductModels.dart';
import 'package:shopping_app/Services/ProductApiService.dart';

class ProductController extends GetxController {
  final RxList<ProductModel> allProducts = <ProductModel>[].obs;
  final RxList<ProductModel> filteredProducts = <ProductModel>[].obs;
  final RxList<String> categories = <String>[].obs;
  final RxString selectedCategory = 'all'.obs;
  final RxString searchQuery = ''.obs;
  final RxBool isLoading = false.obs;
  final RxBool hasError = false.obs;
  final RxString errorMessage = ''.obs;
  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  Future<void> loadData() async {
    try {
      isLoading.value = true;
      hasError.value = false;
      errorMessage.value = '';

      final List<ProductModel> products =
          await ProductApiService.fetchAllProducts();
      final List<String> cats = await ProductApiService.fetchCategories();

      allProducts.assignAll(products);
      categories.assignAll(['all', ...cats]);
      _applyFilters();
    } catch (e) {
      hasError.value = true;
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
    _applyFilters();
  }

  /// Search by title
  void onSearch(String query) {
    searchQuery.value = query.toLowerCase();
    _applyFilters();
  }

  void _applyFilters() {
    List<ProductModel> result = List.from(allProducts);

    if (selectedCategory.value != 'all') {
      result = result
          .where((p) => (p.category ?? '') == selectedCategory.value)
          .toList();
    }


    if (searchQuery.value.isNotEmpty) {
      result = result
          .where((p) =>
              (p.title ?? '').toLowerCase().contains(searchQuery.value))
          .toList();
    }

    filteredProducts.assignAll(result);
  }
}
