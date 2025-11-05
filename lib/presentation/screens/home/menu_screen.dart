import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_app/presentation/cubit/home/home_screen_cubit.dart';
import 'package:task_app/presentation/cubit/home/home_screen_state.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key, required this.restaurantData});
  final dynamic restaurantData;

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  @override
  void initState() {
    super.initState();
    BlocProvider.of<HomeScreenCubit>(context).selectMenuData(
      vendorId: widget.restaurantData.vendorId,
      branchId: widget.restaurantData.branchId,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Make status bar transparent
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );

    return BlocConsumer<HomeScreenCubit, HomeScreenStates>(
      listener: (context, state) {
        if (state is SuccessMenuScreenItems) {
          final cubit = BlocProvider.of<HomeScreenCubit>(context);
          if (cubit.menuModel?.data != null &&
              cubit.menuModel!.data!.isNotEmpty) {
            _tabController = TabController(
              length: cubit.menuModel!.data!.length,
              vsync: this,
            );
          }
        }
      },
      builder: (context, state) {
        final cubit = BlocProvider.of<HomeScreenCubit>(context);

        if (state is LoadingMenuScreen) {
          return Scaffold(
            backgroundColor: Colors.white,
            body: Center(
              child: CircularProgressIndicator(color: Colors.orange.shade700),
            ),
          );
        }

        if (state is ErrorMenuScreenItems) {
          return Scaffold(
            backgroundColor: Colors.white,
            body: Center(
              child: Text(
                "Something went wrong: ${state.message}",
                style: const TextStyle(fontSize: 16),
              ),
            ),
          );
        }

        if (state is! SuccessMenuScreenItems || cubit.menuModel == null) {
          return Scaffold(
            backgroundColor: Colors.white,
            body: const Center(child: Text("No data available")),
          );
        }

        final vendorInfo = cubit.menuModel!.vendorInfo;
        final categories = cubit.menuModel!.data ?? [];

        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.light,
          ),
          child: Scaffold(
            backgroundColor: Colors.white,
            extendBodyBehindAppBar: true,
            body: Column(
              children: [
                // Header Image with Navigation
                _buildHeaderSection(vendorInfo),

                // Restaurant Info Section
                _buildRestaurantInfoSection(vendorInfo),

                // Category Tabs
                if (categories.isNotEmpty) _buildCategoryTabs(categories),

                // Menu Items
                Expanded(
                  child: categories.isNotEmpty
                      ? TabBarView(
                          controller: _tabController,
                          children: categories.map((category) {
                            return _buildMenuItemsList(category);
                          }).toList(),
                        )
                      : const Center(child: Text("No menu items available")),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeaderSection(vendorInfo) {
    final statusBarHeight = MediaQuery.of(context).padding.top;

    return Container(
      height: 160 + statusBarHeight,
      child: Stack(
        children: [
          // Header Image
          Container(
            height: 160 + statusBarHeight,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.orange.shade400, Colors.orange.shade700],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: vendorInfo?.coverImageUrl != null
                ? Image.network(
                    "https://dealsapps.net/DealsAppData/DealsVendors/${vendorInfo.coverImageUrl}",
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.orange.shade400,
                              Colors.orange.shade700,
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                      );
                    },
                  )
                : null,
          ),

          // Navigation buttons
          Positioned(
            top: statusBarHeight + 16,
            left: 16,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(20),
              ),
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ),

          Positioned(
            top: statusBarHeight + 16,
            right: 16,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(20),
              ),
              child: IconButton(
                icon: const Icon(
                  Icons.shopping_cart_outlined,
                  color: Colors.white,
                ),
                onPressed: () {},
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRestaurantInfoSection(vendorInfo) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: vendorInfo?.logoUrl != null
                      ? Image.network(
                          "https://dealsapps.net/DealsAppData/DealsVendors/${vendorInfo.logoUrl}",
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: Colors.green.shade700,
                              child: const Icon(
                                Icons.restaurant,
                                color: Colors.white,
                                size: 40,
                              ),
                            );
                          },
                        )
                      : Container(
                          color: Colors.green.shade700,
                          child: const Icon(
                            Icons.restaurant,
                            color: Colors.white,
                            size: 40,
                          ),
                        ),
                ),
              ),
              // Space for logo
              SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      vendorInfo?.vendorName ?? "Restaurant Name",
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      vendorInfo?.branchName ?? "Branch Name",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          color: Colors.orange.shade600,
                          size: 16,
                        ),
                        const Text(" 4.5", style: TextStyle(fontSize: 14)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Info Cards
          Row(
            children: [
              Expanded(
                child: _buildInfoCard(
                  "Delivery Fee",
                  "${vendorInfo?.deliveryFee ?? 50}.00 EGP",
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildInfoCard(
                  "Delivery Time",
                  "${vendorInfo?.avgDeliveryTime ?? 25} min",
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildInfoCard(
                  "Phone",
                  vendorInfo?.phone ?? "+201116416999",
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(String title, String value) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryTabs(List categories) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TabBar(
        controller: _tabController,
        isScrollable: true,
        indicatorColor: Colors.orange.shade600,
        labelColor: Colors.orange.shade600,
        unselectedLabelColor: Colors.grey.shade600,
        labelStyle: const TextStyle(fontWeight: FontWeight.w600),
        tabs: categories.map((category) {
          return Tab(text: category.groupName ?? "Category");
        }).toList(),
      ),
    );
  }

  Widget _buildMenuItemsList(category) {
    final products = category.products ?? [];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return MenuItemCard(product: product);
      },
    );
  }
}

class MenuItemCard extends StatefulWidget {
  final dynamic product;

  const MenuItemCard({super.key, required this.product});

  @override
  State<MenuItemCard> createState() => _MenuItemCardState();
}

class _MenuItemCardState extends State<MenuItemCard> {
  late PageController _pageController;
  int _currentImageIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _showCategoriesBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => const CategoriesBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasDiscount =
        widget.product.discountPrice != null &&
        widget.product.discountPrice > 0 &&
        widget.product.discountPrice < widget.product.price;

    final discountPercentage = hasDiscount
        ? (((widget.product.price - widget.product.discountPrice) /
                      widget.product.price) *
                  100)
              .round()
        : 0;

    final displayPrice = hasDiscount
        ? widget.product.discountPrice
        : widget.product.price;

    // Get all product images
    final productImages = widget.product.images?.isNotEmpty == true
        ? widget.product.images
              .map<String>(
                (image) =>
                    "https://dealsapps.net/DealsAppData/DealsVendors/${image.imageUrl}",
              )
              .toList()
        : <String>[];

    return GestureDetector(
      onTap: () => _showCategoriesBottomSheet(context),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Name
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
              child: Text(
                widget.product.name ?? "Product Name",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),

            // Product Card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Row(
                children: [
                  // Product Info
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.product.name ?? "Product Name",
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 8),
                          if (widget.product.description != null)
                            Text(
                              widget.product.description!,
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 14,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          const SizedBox(height: 12),
                          Wrap(
                            children: [
                              Text(
                                "${displayPrice ?? 0}.00 EGP",
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              if (hasDiscount) ...[
                                const SizedBox(width: 8),
                                Text(
                                  "${widget.product.price}.00 EGP",
                                  style: TextStyle(
                                    decoration: TextDecoration.lineThrough,
                                    color: Colors.grey.shade500,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Product Image Slider
                  Container(
                    width: 120,
                    height: 120,
                    margin: const EdgeInsets.all(8),
                    child: Stack(
                      children: [
                        // Image Slider
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: productImages.isNotEmpty
                              ? PageView.builder(
                                  controller: _pageController,
                                  onPageChanged: (index) {
                                    setState(() {
                                      _currentImageIndex = index;
                                    });
                                  },
                                  itemCount: productImages.length,
                                  itemBuilder: (context, index) {
                                    return Image.network(
                                      productImages[index],
                                      width: 120,
                                      height: 120,
                                      fit: BoxFit.cover,
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                            return Container(
                                              width: 120,
                                              height: 120,
                                              color: Colors.grey.shade200,
                                              child: Icon(
                                                Icons.fastfood,
                                                color: Colors.grey.shade400,
                                                size: 40,
                                              ),
                                            );
                                          },
                                    );
                                  },
                                )
                              : Container(
                                  width: 120,
                                  height: 120,
                                  color: Colors.grey.shade200,
                                  child: Icon(
                                    Icons.fastfood,
                                    color: Colors.grey.shade400,
                                    size: 40,
                                  ),
                                ),
                        ),

                        // Discount Badge
                        if (hasDiscount)
                          Positioned(
                            top: 8,
                            right: 8,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.green.shade600,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                'discount $discountPercentage%',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),

                        // Image indicators (dots)
                        if (productImages.length > 1)
                          Positioned(
                            bottom: 8,
                            left: 0,
                            right: 0,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(
                                productImages.length > 4
                                    ? 4
                                    : productImages.length,
                                (index) => Container(
                                  width: 6,
                                  height: 6,
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: index == _currentImageIndex
                                        ? Colors.white
                                        : Colors.white.withValues(alpha: 0.5),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class CategoriesBottomSheet extends StatelessWidget {
  const CategoriesBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),

      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle bar
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Header
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Icon(
                    Icons.close,
                    color: Colors.red.shade400,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                const Text(
                  'Categories',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),

          // Categories List
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                _buildCategoryItem('sweets', 0),
                _buildCategoryItem('Burger', 1),
                _buildCategoryItem('Mix', 0),
                _buildCategoryItem('Koshri', 22),
              ],
            ),
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildCategoryItem(String categoryName, int itemCount) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            categoryName,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
          Text(
            itemCount.toString(),
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }
}
