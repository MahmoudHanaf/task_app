import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:task_app/presentation/cubit/home/home_screen_cubit.dart';
import 'package:task_app/presentation/cubit/home/home_screen_state.dart';
import 'package:task_app/presentation/screens/home/filter_screen.dart';
import 'package:task_app/presentation/widgets/home_loading.dart';
import 'package:task_app/presentation/widgets/restaurant_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    // checkInternetConnection();
    BlocProvider.of<HomeScreenCubit>(context).selectHomeData();
    super.initState();
  }

  bool connection = true;
  final Connectivity connectivity = Connectivity();

  checkInternetConnection() async {
    connectivity.onConnectivityChanged.listen((event) {
      if (event.first.toString() == ConnectivityResult.none.toString()) {
        setState(() {
          connection = false;
        });
      } else {
        setState(() {
          connection = true;
        });
      }
    });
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
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = BlocProvider.of<HomeScreenCubit>(context);
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.light,
          ),
          child: Scaffold(
            backgroundColor: Colors.grey.shade50,
            extendBodyBehindAppBar: true,
            body: Column(
              children: [
                // Orange Header Section
                _buildHeaderSection(),

                // Content Section
                Expanded(
                  child: Container(
                    color: Colors.grey.shade50,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),

                        // Top rated section
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Top rated restaurants',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Here\'s what everyone loves near you',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Restaurant List
                        Expanded(child: _buildRestaurantList(cubit, state)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeaderSection() {
    final statusBarHeight = MediaQuery.of(context).padding.top;

    return Container(
      height: 180 + statusBarHeight,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.orange.shade600, Colors.orange.shade700],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(25),
          bottomRight: Radius.circular(25),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.only(
          top: statusBarHeight + 16,
          left: 20,
          right: 20,
          bottom: 20,
        ),
        child: Column(
          children: [
            // Header with back button and title
            Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    child: const Icon(
                      Icons.arrow_back_ios,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
                const Expanded(
                  child: Text(
                    'Restaurants',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 36), // Balance the back button
              ],
            ),

            const SizedBox(height: 20),

            // Search bar with cart icon
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const FilterScreen(),
                        ),
                      );
                    },
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20, right: 10),
                            child: Icon(
                              Icons.search,
                              color: Colors.grey.shade500,
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              maxLines: 1,
                              //overflow: TextOverflow.ellipsis,
                              'Search for your favorite brand',
                              style: TextStyle(
                                color: Colors.grey.shade500,
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                // Cart icon
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.shopping_cart_outlined,
                    color: Colors.orange.shade600,
                    size: 24,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRestaurantList(HomeScreenCubit cubit, HomeScreenStates state) {
    if (state is LoadingHomeScreen) {
      return const Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: RestaurantShimmerLoading(itemCount: 5),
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
      return ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: cubit.homeModel!.data.length,
        itemBuilder: (context, index) {
          return RestaurantCard(restaurant: cubit.homeModel!.data[index]);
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
}
