import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gym_app/pages/cart_page.dart' as cart;
import 'package:gym_app/pages/home_page.dart';
import 'package:gym_app/pages/myprofile_page.dart';
import 'package:gym_app/pages/search_page.dart';
import 'package:intl/intl.dart' as intl;

// Wishlist Item Model
class WishlistItem {
  final String id;
  final cart.Gym gym;
  final DateTime addedDate;

  WishlistItem({
    required this.id,
    required this.gym,
    required this.addedDate,
  });
}

// Wishlist Manager - Singleton for global wishlist state
class WishlistManager {
  static final WishlistManager _instance = WishlistManager._internal();
  factory WishlistManager() => _instance;
  WishlistManager._internal();

  final List<WishlistItem> _wishlistItems = [];
  final ValueNotifier<int> _wishlistCountNotifier = ValueNotifier(0);

  List<WishlistItem> get wishlistItems => List.unmodifiable(_wishlistItems);
  ValueNotifier<int> get wishlistCountNotifier => _wishlistCountNotifier;
  int get wishlistCount => _wishlistItems.length;

  bool isInWishlist(String gymId) {
    return _wishlistItems.any((item) => item.gym.id == gymId);
  }

  void addToWishlist(cart.Gym gym) {
    if (!isInWishlist(gym.id)) {
      final wishlistItem = WishlistItem(
        id: '${gym.id}_${DateTime.now().millisecondsSinceEpoch}',
        gym: gym,
        addedDate: DateTime.now(),
      );
      _wishlistItems.add(wishlistItem);
      _updateWishlistCount();

      Get.snackbar(
        'Added to Wishlist',
        '${gym.name} has been added to your wishlist',
        backgroundColor: const Color(0xFF40E0D0).withAlpha((0.8 * 255).round()),
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
    }
  }

  void removeFromWishlist(String wishlistItemId) {
    _wishlistItems.removeWhere((item) => item.id == wishlistItemId);
    _updateWishlistCount();

    Get.snackbar(
      'Removed from Wishlist',
      'Item has been removed from your wishlist',
      backgroundColor: Colors.red.withAlpha((0.8 * 255).round()),
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  void toggleWishlist(cart.Gym gym) {
    if (isInWishlist(gym.id)) {
      final item = _wishlistItems.firstWhere((item) => item.gym.id == gym.id);
      removeFromWishlist(item.id);
    } else {
      addToWishlist(gym);
    }
  }

  void clearWishlist() {
    _wishlistItems.clear();
    _updateWishlistCount();
  }

  void _updateWishlistCount() {
    _wishlistCountNotifier.value = wishlistCount;
  }

  // Demo data for testing
  void addDemoWishlistItems() {
    if (_wishlistItems.isEmpty) {
      final demoGyms = [
        cart.Gym(
          id: 'w1',
          name: 'Elite Fitness Hub',
          rating: 4.9,
          distance: 0.3,
          type: 'Premium',
          imageUrl: 'assets/gym1.png',
        ),
        cart.Gym(
          id: 'w2',
          name: 'Strength Zone',
          rating: 4.7,
          distance: 0.8,
          type: 'Standard',
          imageUrl: 'assets/gym2.png',
        ),
        cart.Gym(
          id: 'w3',
          name: 'FitLife Center',
          rating: 4.5,
          distance: 1.5,
          type: 'Premium',
          imageUrl: 'assets/gym3.png',
        ),
      ];

      for (var gym in demoGyms) {
        _wishlistItems.add(WishlistItem(
          id: '${gym.id}_${DateTime.now().millisecondsSinceEpoch}',
          gym: gym,
          addedDate: DateTime.now().subtract(Duration(days: demoGyms.indexOf(gym) + 1)),
        ));
      }
      _updateWishlistCount();
    }
  }
}

class WishlistPage extends StatefulWidget {
  const WishlistPage({super.key});

  @override
  State<WishlistPage> createState() => _WishlistPageState();
}

class _WishlistPageState extends State<WishlistPage> {
  final WishlistManager _wishlistManager = WishlistManager();
  int _selectedIndex = 0; // Assuming wishlist is at index 1 in bottom nav

  // Pricing plans for add to cart functionality
  final List<PricingPlan> pricingPlans = [
    PricingPlan(
      id: 'basic',
      name: 'Basic Plan',
      duration: '1 Month',
      price: 299,
      description: 'Perfect for beginners',
      features: ['Basic meal plan', 'Email support', '3 meals per day'],
    ),
    PricingPlan(
      id: 'premium',
      name: 'Premium Plan',
      duration: '3 Months',
      price: 799,
      description: 'Most popular choice',
      features: ['Premium meal plan', 'Priority support', '5 meals per day', 'Nutrition tracking', 'Custom recipes'],
    ),
    PricingPlan(
      id: 'pro',
      name: 'Pro Plan',
      duration: '6 Months',
      price: 1299,
      description: 'Best value for money',
      features: ['Pro meal plan', '24/7 support', 'Unlimited meals', 'Personal nutritionist', 'Custom recipes', 'Home delivery'],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _wishlistManager.addDemoWishlistItems();
  }

  void _showAddToCartDialog(cart.Gym gym) {
    DateTime? selectedStartDate;

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext dialogContext) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setState) {
            return Dialog(
              backgroundColor: Colors.transparent,
              child: Container(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.8,
                ),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFF1a1a1a),
                      Color(0xFF0d1b1e),
                      Color(0xFF0a1416),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: const Color(0xFF40E0D0).withAlpha((0.3 * 255).round()),
                    width: 1,
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              'Add ${gym.name} to Cart',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white.withAlpha((0.95 * 255).round()),
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () => Navigator.of(dialogContext).pop(),
                            icon: Icon(
                              Icons.close,
                              color: Colors.white.withAlpha((0.8 * 255).round()),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Date Picker Section
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      child: GestureDetector(
                        onTap: () async {
                          final DateTime? picked = await showDatePicker(
                            context: context,
                            initialDate: selectedStartDate ?? DateTime.now(),
                            firstDate: DateTime.now(),
                            lastDate: DateTime(DateTime.now().year + 1),
                            builder: (BuildContext context, Widget? child) {
                              return Theme(
                                data: ThemeData.dark().copyWith(
                                  colorScheme: const ColorScheme.dark(
                                    primary: Color(0xFF40E0D0),
                                    onPrimary: Colors.black,
                                    surface: Color(0xFF1a1a1a),
                                    onSurface: Colors.white,
                                  ),
                                  dialogTheme: const DialogThemeData(backgroundColor: Color(0xFF1a1a1a)),
                                ),
                                child: child!,
                              );
                            },
                          );

                          if (picked != null && picked != selectedStartDate) {
                            setState(() {
                              selectedStartDate = picked;
                            });
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                          decoration: BoxDecoration(
                            color: Colors.white.withAlpha((0.1 * 255).round()),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: const Color(0xFF40E0D0).withAlpha((0.3 * 255).round()),
                              width: 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.calendar_today, color: const Color(0xFF40E0D0).withAlpha((0.8 * 255).round()), size: 20),
                              const SizedBox(width: 10),
                              Text(
                                selectedStartDate == null
                                    ? 'Select Start Date'
                                    : 'Start Date: ${intl.DateFormat('dd MMM yyyy').format(selectedStartDate!)}',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.white.withAlpha((0.9 * 255).round()),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Flexible(
                      child: ListView.builder(
                        shrinkWrap: true,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        itemCount: pricingPlans.length,
                        itemBuilder: (context, index) {
                          final plan = pricingPlans[index];
                          return WishlistPricingPlanCard(
                            plan: plan,
                            onSelect: (selectedPlan) => _selectPlan(gym, selectedPlan, selectedStartDate, dialogContext),
                            isPopular: index == 1,
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _selectPlan(cart.Gym gym, PricingPlan selectedPlan, DateTime? startDate, BuildContext dialogContext) {
    if (startDate == null) {
      Get.snackbar(
        'Missing Date',
        'Please select a start date for your plan.',
        backgroundColor: Colors.red.withAlpha((0.8 * 255).round()),
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final cartPlan = cart.PricingPlan(
      id: selectedPlan.id,
      name: selectedPlan.name,
      duration: selectedPlan.duration,
      price: selectedPlan.price,
      features: selectedPlan.features,
    );

    cart.CartManager().addToCart(gym, cartPlan, startDate);
    Navigator.of(dialogContext).pop();

    Get.snackbar(
      'Added to Cart',
      '${gym.name} with ${selectedPlan.name} has been added to your cart',
      backgroundColor: const Color(0xFF40E0D0).withAlpha((0.8 * 255).round()),
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }

  // Widget _buildBottomNavBar() {
  //   return Container(
  //     decoration: BoxDecoration(
  //       color: const Color(0xFF1A1A1A),
  //       boxShadow: [
  //         BoxShadow(
  //           color: Colors.black.withAlpha((0.3 * 255).round()),
  //           blurRadius: 20,
  //           offset: const Offset(0, -5),
  //         ),
  //       ],
  //     ),
  //     child: BottomNavigationBar(
  //       backgroundColor: Colors.transparent,
  //       currentIndex: _selectedIndex,
  //       onTap: (index) {
  //         if (index == _selectedIndex) return;
  //
  //         setState(() {
  //           _selectedIndex = index;
  //         });
  //
  //         switch (index) {
  //           case 0: Get.offAll(() => StylishGymHomeComponent()); break;
  //           case 1: Get.to(() => SearchPage()); break;
  //           case 2: Get.to(() => cart.CartPage()); break;
  //           case 3: Get.to(() => MyProfilePage()); break;
  //         }
  //       },
  //       type: BottomNavigationBarType.fixed,
  //       selectedItemColor: const Color(0xFF00BCD4),
  //       unselectedItemColor: Colors.grey[600],
  //       selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
  //       unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500),
  //       elevation: 0,
  //       items: [
  //         BottomNavigationBarItem(
  //           icon: Container(
  //             padding: const EdgeInsets.all(8),
  //             decoration: BoxDecoration(
  //               color: _selectedIndex == 0
  //                   ? const Color(0xFF00BCD4).withAlpha((0.2 * 255).round())
  //                   : Colors.transparent,
  //               borderRadius: BorderRadius.circular(12),
  //             ),
  //             child: const Icon(Icons.home_filled),
  //           ),
  //           label: 'Home',
  //         ),
  //         BottomNavigationBarItem(
  //           icon: Container(
  //             padding: const EdgeInsets.all(8),
  //             decoration: BoxDecoration(
  //               color: _selectedIndex == 1
  //                   ? const Color(0xFF00BCD4).withAlpha((0.2 * 255).round())
  //                   : Colors.transparent,
  //               borderRadius: BorderRadius.circular(12),
  //             ),
  //             child: const Icon(Icons.search),
  //           ),
  //           label: 'Search',
  //         ),
  //         BottomNavigationBarItem(
  //           icon: Container(
  //             padding: const EdgeInsets.all(8),
  //             decoration: BoxDecoration(
  //               color: _selectedIndex == 2
  //                   ? const Color(0xFF00BCD4).withAlpha((0.2 * 255).round())
  //                   : Colors.transparent,
  //               borderRadius: BorderRadius.circular(12),
  //             ),
  //             child: const Icon(Icons.receipt_long),
  //           ),
  //           label: 'Orders',
  //         ),
  //         BottomNavigationBarItem(
  //           icon: Container(
  //             padding: const EdgeInsets.all(8),
  //             decoration: BoxDecoration(
  //               color: _selectedIndex == 3
  //                   ? const Color(0xFF00BCD4).withAlpha((0.2 * 255).round())
  //                   : Colors.transparent,
  //               borderRadius: BorderRadius.circular(12),
  //             ),
  //             child: const Icon(Icons.person_outline),
  //           ),
  //           label: 'Profile',
  //         ),
  //       ],
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF1a1a1a),
              Color(0xFF0d1b1e),
              Color(0xFF0a1416),
              Color(0xFF000000),
            ],
            stops: [0.0, 0.4, 0.7, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(Icons.arrow_back, color: Colors.white.withAlpha((0.95 * 255).round())),
                      onPressed: () => Get.back(),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      tooltip: 'Back',
                    ),
                    const SizedBox(width: 16.0),
                    Text(
                      'My Wishlist',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                        color: Colors.white.withAlpha((0.95 * 255).round()),
                      ),
                    ),
                    const Spacer(),
                    ValueListenableBuilder<int>(
                      valueListenable: _wishlistManager.wishlistCountNotifier,
                      builder: (context, count, child) {
                        return Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFF40E0D0).withAlpha((0.2 * 255).round()),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: const Color(0xFF40E0D0).withAlpha((0.4 * 255).round()),
                              width: 1,
                            ),
                          ),
                          child: Text(
                            '$count items',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xFF40E0D0),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ValueListenableBuilder<int>(
                  valueListenable: _wishlistManager.wishlistCountNotifier,
                  builder: (context, count, child) {
                    if (_wishlistManager.wishlistItems.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.favorite_border,
                              size: 80,
                              color: Colors.white.withAlpha((0.4 * 255).round()),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Your wishlist is empty',
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.white.withAlpha((0.6 * 255).round()),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Add your favorite gyms to see them here',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.white.withAlpha((0.4 * 255).round()),
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      );
                    }

                    return ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: _wishlistManager.wishlistItems.length,
                      itemBuilder: (context, index) {
                        final wishlistItem = _wishlistManager.wishlistItems[index];
                        return WishlistItemCard(
                          wishlistItem: wishlistItem,
                          onRemove: () {
                            _wishlistManager.removeFromWishlist(wishlistItem.id);
                          },
                          onAddToCart: () {
                            _showAddToCartDialog(wishlistItem.gym);
                          },
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      //bottomNavigationBar: _buildBottomNavBar(),
    );
  }
}

// Pricing Plan Model for local use
class PricingPlan {
  final String id;
  final String name;
  final String duration;
  final double price;
  final String description;
  final List<String> features;

  PricingPlan({
    required this.id,
    required this.name,
    required this.duration,
    required this.price,
    required this.description,
    required this.features,
  });

  String get formattedPrice => '₹${price.toStringAsFixed(0)}';
}

class WishlistItemCard extends StatelessWidget {
  final WishlistItem wishlistItem;
  final VoidCallback onRemove;
  final VoidCallback onAddToCart;

  const WishlistItemCard({
    super.key,
    required this.wishlistItem,
    required this.onRemove,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha((0.08 * 255).round()),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF40E0D0).withAlpha((0.2 * 255).round()),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha((0.2 * 255).round()),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: (wishlistItem.gym.type == 'Premium'
                      ? const Color(0xFF40E0D0)
                      : Colors.orange)
                      .withAlpha((0.3 * 255).round()),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: wishlistItem.gym.imageUrl.isNotEmpty && wishlistItem.gym.imageUrl.startsWith('assets/')
                    ? ClipOval(
                  child: Image.asset(
                    wishlistItem.gym.imageUrl,
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(
                        Icons.fitness_center,
                        color: wishlistItem.gym.type == 'Premium'
                            ? const Color(0xFF40E0D0)
                            : Colors.orange,
                        size: 30,
                      );
                    },
                  ),
                )
                    : Icon(
                  Icons.fitness_center,
                  color: wishlistItem.gym.type == 'Premium'
                      ? const Color(0xFF40E0D0)
                      : Colors.orange,
                  size: 30,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      wishlistItem.gym.name,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white.withAlpha((0.95 * 255).round()),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          size: 16,
                          color: Colors.amber,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${wishlistItem.gym.rating}',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white.withAlpha((0.7 * 255).round()),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Icon(
                          Icons.location_on,
                          size: 16,
                          color: const Color(0xFF40E0D0),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${wishlistItem.gym.distance} km',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white.withAlpha((0.7 * 255).round()),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: (wishlistItem.gym.type == 'Premium'
                            ? const Color(0xFF40E0D0)
                            : Colors.orange).withAlpha((0.2 * 255).round()),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        wishlistItem.gym.type,
                        style: TextStyle(
                          fontSize: 12,
                          color: wishlistItem.gym.type == 'Premium'
                              ? const Color(0xFF40E0D0)
                              : Colors.orange,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: onRemove,
                icon: Icon(
                  Icons.favorite,
                  color: Colors.red,
                  size: 24,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Added on ${intl.DateFormat('dd MMM yyyy').format(wishlistItem.addedDate)}',
            style: TextStyle(
              fontSize: 12,
              color: Colors.white.withAlpha((0.5 * 255).round()),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onAddToCart,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF40E0D0),
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'Add to Cart',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class WishlistPricingPlanCard extends StatelessWidget {
  final PricingPlan plan;
  final Function(PricingPlan) onSelect;
  final bool isPopular;

  const WishlistPricingPlanCard({
    super.key,
    required this.plan,
    required this.onSelect,
    this.isPopular = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha((0.08 * 255).round()),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isPopular
              ? const Color(0xFF40E0D0)
              : Colors.white.withAlpha((0.2 * 255).round()),
          width: isPopular ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha((0.2 * 255).round()),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          if (isPopular)
            Positioned(
              top: -1,
              right: 20,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF40E0D0),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'Most Popular',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          plan.name,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white.withAlpha((0.95 * 255).round()),
                          ),
                        ),
                        Text(
                          plan.duration,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white.withAlpha((0.6 * 255).round()),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      plan.formattedPrice,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF40E0D0),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  plan.description,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withAlpha((0.7 * 255).round()),
                  ),
                ),
                const SizedBox(height: 12),
                ...plan.features.take(3).map((feature) => Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    children: [
                      Icon(
                        Icons.check_circle,
                        size: 16,
                        color: const Color(0xFF40E0D0),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        feature,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.white.withAlpha((0.8 * 255).round()),
                        ),
                      ),
                    ],
                  ),
                )),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => onSelect(plan),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isPopular
                          ? const Color(0xFF40E0D0)
                          : Colors.white.withAlpha((0.1 * 255).round()),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      'Select Plan',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: isPopular
                            ? Colors.white
                            : const Color(0xFF40E0D0),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
