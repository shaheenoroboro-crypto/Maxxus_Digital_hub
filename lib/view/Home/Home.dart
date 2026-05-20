import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shopping_app/Model/ProductModels.dart';
import 'package:shopping_app/Theme/Apptheme.dart';
import 'package:shopping_app/Widgets/lanuage.dart';
import 'package:shopping_app/view/Home/Controller/ProductController.dart';
import 'package:shopping_app/view/Login_Screen/Controller/Login_contoller.dart';
import 'package:shopping_app/view/ProductDetail/ProductDetailScreen.dart';

class Home_Screen extends StatelessWidget {
  const Home_Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final ProductController controller = Get.put(ProductController());

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            _buildSearchBar(controller),
            _buildCategoryTabs(controller),
            Expanded(child: _buildProductGrid(controller)),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(20.w, 20.h, 16.w, 12.h),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'A U R A',
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 6.sp,
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(height: 2.h),
                TText(
                  text: 'Discover your style',
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: AppColors.textLight,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),

          _IconButton(
            icon: Icons.logout_rounded,
            onTap: () async {
              await LoginController.signOut(context);
            },
          ),
          SizedBox(width: 20.w,)
        ],
      ),
    );
  }

  Widget _buildSearchBar(ProductController controller) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
      child: Container(
        height: 50.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withAlpha(18),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: TextField(
          onChanged: controller.onSearch,
          style: TextStyle(fontSize: 14.sp, color: AppColors.textDark),
          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(vertical: 14.h),
            hintText: 'Search products…',
            hintStyle: TextStyle(color: AppColors.textLight, fontSize: 14.sp),
            prefixIcon: Icon(
              Icons.search_rounded,
              color: AppColors.textLight,
              size: 22.sp,
            ),
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryTabs(ProductController controller) {
    return Obx(() {
      if (controller.categories.isEmpty) return const SizedBox.shrink();

      return SizedBox(
        height: 44.h,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          itemCount: controller.categories.length,
          separatorBuilder: (_, __) => SizedBox(width: 8.w),
          itemBuilder: (context, i) {
            final cat = controller.categories[i];
            final isSelected = controller.selectedCategory.value == cat;
            return GestureDetector(
              onTap: () => controller.selectCategory(cat),
              child: AnimatedContainer(
                duration: Duration(milliseconds: 250),
                curve: Curves.easeInOut,
                padding: EdgeInsets.symmetric(horizontal: 18.w),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: AppColors.primary.withAlpha(70),
                            blurRadius: 8.r,
                            offset: Offset(0, 3.h),
                          ),
                        ]
                      : [
                          BoxShadow(
                            color: Colors.black.withAlpha(12),
                            blurRadius: 4.r,
                          ),
                        ],
                ),
                alignment: Alignment.center,
                child: Text(
                  cat == 'all' ? 'All' : _capitalize(cat),
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? Colors.white : AppColors.textLight,
                    letterSpacing: 0.3.sp,
                  ),
                ),
              ),
            );
          },
        ),
      );
    });
  }

  Widget _buildProductGrid(ProductController controller) {
    return Obx(() {
      // Loading state
      if (controller.isLoading.value) {
        return Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        );
      }

      if (controller.hasError.value) {
        return Center(
          child: Padding(
            padding: EdgeInsets.all(32.r),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.wifi_off_rounded,
                  size: 60.sp,
                  color: AppColors.textLight,
                ),
                SizedBox(height: 16.h),
                Text(
                  'Failed to load products',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textDark,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  controller.errorMessage.value,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13.sp, color: AppColors.textLight),
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: controller.loadData,
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('Try Again'),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(150, 46),
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }

      // Empty state
      if (controller.filteredProducts.isEmpty) {
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.search_off_rounded,
                size: 60.sp,
                color: AppColors.textLight,
              ),
              SizedBox(height: 12.h),
              Text(
                'No products found',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textLight,
                ),
              ),
            ],
          ),
        );
      }

      return GridView.builder(
        padding: EdgeInsets.fromLTRB(20.r, 16.r, 20.r, 24.r),
        physics: BouncingScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16.r,
          crossAxisSpacing: 16.r,
          childAspectRatio: 0.68.r,
        ),
        itemCount: controller.filteredProducts.length,
        itemBuilder: (context, index) {
          return _ProductCard(product: controller.filteredProducts[index]);
        },
      );
    });
  }

  String _capitalize(String s) =>
      s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
}

class _IconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _IconButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 4.w,
        height: 4.w,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(15),
              blurRadius: 8.r,
              offset: Offset(0, 2.r),
            ),
          ],
        ),
        child: Icon(icon, color: AppColors.primary, size: 20.sp),
      ),
    );
  }
}

class _ProductCard extends StatefulWidget {
  final ProductModel product;
  const _ProductCard({required this.product});

  @override
  State<_ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<_ProductCard> {
  bool _isWishlisted = false;

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetailScreen(product: product),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(12),
              blurRadius: 12.r,
              offset: Offset(0, 4.r),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: Stack(
                children: [
                  Hero(
                    tag: 'product-image-${product.id}',
                    child: ClipRRect(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(20.r),
                      ),
                      child: Container(
                        width: double.infinity,
                        color: Color(0xFFF5F5F5),
                        padding: EdgeInsets.all(16.r),
                        child: Image.network(
                          product.image ?? '',
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) => Icon(
                            Icons.image_not_supported_outlined,
                            color: AppColors.textLight,
                            size: 40.r,
                          ),
                          loadingBuilder: (_, child, progress) {
                            if (progress == null) return child;
                            return Center(
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.primary,
                                value: progress.expectedTotalBytes != null
                                    ? progress.cumulativeBytesLoaded /
                                          progress.expectedTotalBytes!
                                    : null,
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    top: 8.r,
                    right: 8.r,
                    child: GestureDetector(
                      onTap: () =>
                          setState(() => _isWishlisted = !_isWishlisted),
                      child: AnimatedContainer(
                        duration: Duration(milliseconds: 200),
                        width: 32.w,
                        height: 32.h,
                        decoration: BoxDecoration(
                          color: _isWishlisted
                              ? Colors.red.shade50
                              : Colors.white.withAlpha(220),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withAlpha(20),
                              blurRadius: 4.r,
                            ),
                          ],
                        ),
                        child: Icon(
                          _isWishlisted
                              ? Icons.favorite
                              : Icons.favorite_border,
                          size: 16.sp,
                          color: _isWishlisted
                              ? Colors.red
                              : AppColors.textLight,
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    top: 8.r,
                    left: 8.r,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.r,
                        vertical: 3.r,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withAlpha(20),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        _shortenCategory(product.category ?? ''),
                        style: TextStyle(
                          fontSize: 9.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              flex: 3,
              child: Padding(
                padding: EdgeInsets.fromLTRB(12.r, 10.r, 12.r, 12.r),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      product.title ?? '',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textDark,
                        height: 1.3,
                      ),
                    ),
                    SizedBox(height: 6),

                    // Rating row
                    Row(
                      children: [
                        Icon(
                          Icons.star_rounded,
                          size: 13.sp,
                          color: Color(0xFFFFC107),
                        ),
                        SizedBox(width: 3.w),
                        Text(
                          '${product.rating?.rate?.toStringAsFixed(1) ?? '-'}',
                          style: TextStyle(
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textDark,
                          ),
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          '(${product.rating?.count ?? 0})',
                          style: TextStyle(
                            fontSize: 10.sp,
                            color: AppColors.textLight,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '\$${product.price?.toStringAsFixed(2) ?? '0.00'}',
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: AppColors.primary,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {},
                          child: Container(
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(9),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.primary.withAlpha(80),
                                  blurRadius: 6,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.add_rounded,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _shortenCategory(String cat) {
    final map = {
      "men's clothing": "MEN",
      "women's clothing": "WOMEN",
      'electronics': 'ELEC',
      'jewelery': 'JEWEL',
    };
    return map[cat] ?? cat.toUpperCase();
  }
}
