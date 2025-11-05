import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_app/presentation/cubit/home/home_screen_cubit.dart';
import 'package:task_app/presentation/cubit/home/home_screen_state.dart';
import 'package:task_app/presentation/widgets/restaurant_card.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedCategoryIndex = 0;
  String _selectedSortBy = 'Sort By';
  bool _ratingFilter = false;
  bool _freeDeliveryFilter = false;

  final List<String> categories = [
    'Beverages',
    'Breakfast',
    'Desserts',
    'Fast Food',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: categories.length, vsync: this);
    BlocProvider.of<HomeScreenCubit>(context).selectHomeData();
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
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    return BlocConsumer<HomeScreenCubit, HomeScreenStates>(
      listener: (context, state) {},
      builder: (context, state) {
        final cubit = BlocProvider.of<HomeScreenCubit>(context);

        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.dark,
          ),
          child: Scaffold(
            backgroundColor: Colors.white,
            body: SafeArea(
              child: Column(
                children: [
                  // Category Tabs
                  _buildCategoryTabs(),

                  // Filter Buttons
                  _buildFilterButtons(),

                  // Restaurant List
                  Expanded(child: _buildRestaurantList(cubit, state)),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCategoryTabs() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        children: [
          // Category tabs
          Row(
            children: categories.asMap().entries.map((entry) {
              final index = entry.key;
              final category = entry.value;
              final isSelected = index == _selectedCategoryIndex;

              return Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedCategoryIndex = index;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: isSelected
                              ? Colors.black87
                              : Colors.transparent,
                          width: 2,
                        ),
                      ),
                    ),
                    child: Text(
                      category,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: isSelected
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: isSelected
                            ? Colors.black87
                            : Colors.grey.shade600,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterButtons() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            // Sort By Button
            _buildFilterButton(
              text: _selectedSortBy,
              icon: Icons.sort,
              onTap: () => _showSortByDialog(),
            ),

            const SizedBox(width: 12),

            // Rating Filter Button
            _buildFilterButton(
              text: 'Rating 4.0+',
              isSelected: _ratingFilter,
              onTap: () {
                setState(() {
                  _ratingFilter = !_ratingFilter;
                });
              },
            ),

            const SizedBox(width: 12),

            // Free Delivery Filter Button
            _buildFilterButton(
              text: 'Free Del',
              icon: Icons.local_shipping_outlined,
              isSelected: _freeDeliveryFilter,
              onTap: () {
                setState(() {
                  _freeDeliveryFilter = !_freeDeliveryFilter;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterButton({
    required String text,
    IconData? icon,
    bool isSelected = false,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.orange.shade50 : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? Colors.orange.shade300 : Colors.grey.shade300,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: 16,
                color: isSelected
                    ? Colors.orange.shade700
                    : Colors.grey.shade600,
              ),
              const SizedBox(width: 6),
            ],
            Text(
              text,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isSelected
                    ? Colors.orange.shade700
                    : Colors.grey.shade700,
              ),
            ),
            if (text == _selectedSortBy && text != 'Sort By') ...[
              const SizedBox(width: 6),
              Icon(
                Icons.keyboard_arrow_down,
                size: 16,
                color: Colors.grey.shade600,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildRestaurantList(HomeScreenCubit cubit, HomeScreenStates state) {
    if (state is LoadingHomeScreen) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.orange),
      );
    }

    if (state is ErrorHomeScreenItems) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Text(
            "Something went wrong, please try again",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.red.shade600,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    if ((state is SuccessHomeScreenItems || state is SuccessMenuScreenItems) &&
        cubit.homeModel?.data.isNotEmpty == true) {
      // Apply filters
      var filteredRestaurants = cubit.homeModel!.data.where((restaurant) {
        bool passesRatingFilter = !_ratingFilter || restaurant.rating >= 4.0;
        bool passesFreeDeliveryFilter =
            !_freeDeliveryFilter || restaurant.isFreeDelivery;
        return passesRatingFilter && passesFreeDeliveryFilter;
      }).toList();

      // Apply sorting
      if (_selectedSortBy == 'Rating') {
        filteredRestaurants.sort((a, b) => b.rating.compareTo(a.rating));
      } else if (_selectedSortBy == 'Distance') {
        filteredRestaurants.sort((a, b) => a.distance.compareTo(b.distance));
      } else if (_selectedSortBy == 'Delivery Fee') {
        filteredRestaurants.sort(
          (a, b) => a.deliveryFee.compareTo(b.deliveryFee),
        );
      }

      return ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: filteredRestaurants.length,
        itemBuilder: (context, index) {
          return RestaurantCard(restaurant: filteredRestaurants[index]);
        },
      );
    }

    return const Center(
      child: Text(
        "No restaurants available",
        style: TextStyle(fontSize: 16, color: Colors.grey),
      ),
    );
  }

  void _showSortByDialog() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Sort By',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              ...['Sort By', 'Rating', 'Distance', 'Delivery Fee'].map((
                option,
              ) {
                return ListTile(
                  title: Text(option),
                  trailing: _selectedSortBy == option
                      ? const Icon(Icons.check, color: Colors.orange)
                      : null,
                  onTap: () {
                    setState(() {
                      _selectedSortBy = option;
                    });
                    Navigator.pop(context);
                  },
                );
              }).toList(),
            ],
          ),
        );
      },
    );
  }
}
