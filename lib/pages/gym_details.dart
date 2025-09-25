import 'package:collection/collection.dart'; // Added import
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gym_app/pages/cart_page.dart' as cart;
import 'package:gym_app/pages/wishlist_page.dart';
import 'package:intl/intl.dart' as intl; // Import for date formatting

// Pricing Plan Model (remains local to this page for plan selection)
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

class GymDetailPage extends StatefulWidget {
  final cart.Gym gym; // Accept Gym object

  const GymDetailPage({super.key, required this.gym});

  @override
  State<GymDetailPage> createState() => _GymDetailPageState();
}

class _GymDetailPageState extends State<GymDetailPage> {
  bool isFavorited = false;
  DateTime? _selectedStartDate; // State for the selected start date

  // Sample pricing plans (can be customized or fetched per gym if needed)
  final List<PricingPlan> pricingPlans = [
    PricingPlan(
      id: 'basic',
      name: 'Basic Plan',
      duration: '1 Month',
      price: 299,
      description: 'Perfect for beginners',
      features: [
        'Basic meal plan',
        'Email support',
        '3 meals per day',
      ],
    ),
    PricingPlan(
      id: 'premium',
      name: 'Premium Plan',
      duration: '3 Months',
      price: 799,
      description: 'Most popular choice',
      features: [
        'Premium meal plan',
        'Priority support',
        '5 meals per day',
        'Nutrition tracking',
        'Custom recipes',
      ],
    ),
    PricingPlan(
      id: 'pro',
      name: 'Pro Plan',
      duration: '6 Months',
      price: 1299,
      description: 'Best value for money',
      features: [
        'Pro meal plan',
        '24/7 support',
        'Unlimited meals',
        'Personal nutritionist',
        'Custom recipes',
        'Home delivery',
      ],
    ),
  ];

  void _toggleFavorite() {
    setState(() {
      isFavorited = !isFavorited;
    });
    // Add to wishlist when favorited
    if (isFavorited) {
      WishlistManager().addToWishlist(widget.gym);
    } else {
      // Find and remove from wishlist
      final wishlistItems = WishlistManager().wishlistItems;
      // Use firstWhereOrNull from package:collection
      final item = wishlistItems.firstWhereOrNull((item) => item.gym.id == widget.gym.id);
      if (item != null) {
        WishlistManager().removeFromWishlist(item.id);
      }
    }
  }


  void _showPricingDialog() {
    showDialog(
      context: context, // This context is from _GymDetailPageState
      barrierDismissible: true,
      builder: (BuildContext dialogContext) { // This is the context for the dialog itself
        return StatefulBuilder( // Use StatefulBuilder to manage dialog's internal state
          builder: (BuildContext context, StateSetter setState) { // This context is from StatefulBuilder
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
                          Text(
                            'Choose Your Plan',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white.withAlpha((0.95 * 255).round()),
                            ),
                          ),
                          IconButton(
                            onPressed: () => Navigator.of(dialogContext).pop(), // Use dialogContext to pop the dialog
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
                          // ignore: avoid_print
                          print('Date picker tapped!'); // Diagnostic print
                          final DateTime? picked = await showDatePicker(
                            context: context, // Use context from StatefulBuilder for showDatePicker
                            initialDate: _selectedStartDate ?? DateTime.now(),
                            firstDate: DateTime.now(),
                            lastDate: DateTime(DateTime.now().year + 1), // Corrected lastDate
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
                          // ignore: avoid_print
                          print('Date picked: $picked'); // Diagnostic print
                          if (picked != null && picked != _selectedStartDate) {
                            setState(() { // This setState is from StatefulBuilder
                              _selectedStartDate = picked;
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
                                _selectedStartDate == null
                                    ? 'Select Start Date'
                                    : 'Start Date: ${intl.DateFormat('dd MMM yyyy').format(_selectedStartDate!)}',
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
                          return PricingPlanCard(
                            plan: plan,
                            onSelect: (selectedPlan) => _selectPlan(selectedPlan, _selectedStartDate),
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

  void _selectPlan(PricingPlan selectedPlan, DateTime? startDate) {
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

    final cartGym = cart.Gym(
      id: widget.gym.id,
      name: widget.gym.name,
      rating: widget.gym.rating,
      distance: widget.gym.distance,
      type: widget.gym.type,
      imageUrl: widget.gym.imageUrl,
    );

    final cartPlan = cart.PricingPlan(
      id: selectedPlan.id,
      name: selectedPlan.name,
      duration: selectedPlan.duration,
      price: selectedPlan.price,
      features: selectedPlan.features,
    );

    cart.CartManager().addToCart(cartGym, cartPlan, startDate);
    Get.to(() => cart.CartPage());
  }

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
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha((0.1 * 255).round()),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: InkWell(
                        onTap: () => Navigator.pop(context),
                        child: Icon(
                          Icons.arrow_back,
                          color: Colors.white.withAlpha((0.9 * 255).round()),
                          size: 24,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha((0.1 * 255).round()),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: InkWell(
                        onTap: _toggleFavorite,
                        child: Icon(
                          isFavorited ? Icons.favorite : Icons.favorite_border,
                          color: isFavorited ? Colors.red : Colors.white.withAlpha((0.9 * 255).round()),
                          size: 24,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 2,
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF40E0D0).withAlpha((0.1 * 255).round()),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(200),
                      topRight: Radius.circular(200),
                    ),
                    border: Border.all(
                      color: const Color(0xFF40E0D0).withAlpha((0.2 * 255).round()),
                      width: 1,
                    ),
                  ),
                  child: Center(
                    child: widget.gym.imageUrl.isNotEmpty && widget.gym.imageUrl.startsWith('assets/')
                        ? ClipOval(
                            child: Image.asset(
                              widget.gym.imageUrl,
                              width: 150,
                              height: 150,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Icon(
                                  Icons.fitness_center,
                                  size: 100,
                                  color: const Color(0xFF40E0D0).withAlpha((0.6 * 255).round()),
                                );
                              },
                            ),
                          )
                        : Icon(
                            Icons.fitness_center,
                            size: 100,
                            color: const Color(0xFF40E0D0).withAlpha((0.6 * 255).round()),
                          ),
                  ),
                ),
              ),
              Expanded(
                flex: 3,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withAlpha((0.05 * 255).round()),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                widget.gym.name,
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white.withAlpha((0.95 * 255).round()),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Type: ${widget.gym.type}',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white.withAlpha((0.7 * 255).round()),
                          ),
                        ),
                         const SizedBox(height: 8),
                        Text(
                          'Distance: ${widget.gym.distance} km',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white.withAlpha((0.7 * 255).round()),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'More details about ${widget.gym.name} can be shown here. This gym is rated ${widget.gym.rating} stars.',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white.withAlpha((0.7 * 255).round()),
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 30),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _showPricingDialog,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF40E0D0),
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'Choose Membership Plan',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PricingPlanCard extends StatelessWidget {
  final PricingPlan plan;
  final Function(PricingPlan) onSelect;
  final bool isPopular;

  const PricingPlanCard({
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
                            fontSize: 20,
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
                        fontSize: 24,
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
                const SizedBox(height: 16),
                ...plan.features.map((feature) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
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
                          fontSize: 14,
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
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      'Select Plan',
                      style: TextStyle(
                        fontSize: 16,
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
