import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gym_app/pages/cart_page.dart'; // Ensures Gym model is available
import 'package:gym_app/pages/gym_details.dart';
import 'package:gym_app/pages/myprofile_page.dart';
import 'package:gym_app/pages/search_page.dart';
import 'package:gym_app/pages/wishlist_page.dart';

import 'gym_filter_page.dart';
import 'login_page.dart';
import 'notifications_page.dart';

class StylishGymHomeComponent extends StatefulWidget {
  final String? userEmail;
  final String? userName;
  final bool isGuest;

  const StylishGymHomeComponent({
    super.key, // Added key parameter
    this.userEmail,
    this.userName,
    this.isGuest = false,
  });

  @override
  State<StylishGymHomeComponent> createState() => _StylishGymHomeComponentState();
}

class _StylishGymHomeComponentState extends State<StylishGymHomeComponent> {
  int _selectedIndex = 0;
  Map<String, dynamic> filters = {};
  List<Map<String, dynamic>> filteredGymList = [];

  final List<Map<String, dynamic>> gymList = [
    {
      'id': 'gym1', // Added id
      'name': 'PowerFlex Fitness Center',
      'rating': 4.8,
      'distance': 0.5, // Changed to double
      'price': '₹120/day',
      'type': 'Premium',
      'image': 'assets/gym1.jpg'
    },
    {
      'id': 'gym2', // Added id
      'name': 'Iron Beast Gym',
      'rating': 4.6,
      'distance': 1.2, // Changed to double
      'price': '₹80/day',
      'type': 'Standard',
      'image': 'assets/gym2.jpg'
    },
    {
      'id': 'gym3', // Added id
      'name': 'Muscle Matrix Studio',
      'rating': 4.9,
      'distance': 0.8, // Changed to double
      'price': '₹150/day',
      'type': 'Premium',
      'image': 'assets/gym3.jpg'
    },
    {
      'id': 'gym4', // Added id
      'name': 'FitZone Athletic Club',
      'rating': 4.5,
      'distance': 2.1, // Changed to double
      'price': '₹100/day',
      'type': 'Standard',
      'image': 'assets/gym4.jpg'
    },
  ];

  @override
  void initState() {
    super.initState();
    filteredGymList = List.from(gymList);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: _buildGymList(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1A1A1A), Color(0xFF0A0A0A)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ShaderMask(
                    shaderCallback: (bounds) => const LinearGradient(
                      colors: [Colors.white, Color(0xFF00BCD4)],
                    ).createShader(bounds),
                    child: Text(
                      widget.isGuest ? 'Browse Gyms' : 'Welcome',
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.isGuest ? 'Guest User' : (widget.userName ?? 'User'),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF00BCD4),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Get.to(() => NotificationsPage());
                    },
                    child: _buildHeaderIcon(Icons.notifications_outlined),
                  ),
                  const SizedBox(width: 12),
                  GestureDetector(
                    onTap: () {
                      Get.to(() => WishlistPage());
                    },
                      child: _buildHeaderIcon(Icons.favorite)),
                  if (widget.isGuest) ...[
                    const SizedBox(width: 12),
                    GestureDetector(
                      onTap: () {
                        Get.to(() => LoginPage());
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: const Color(0xFF00BCD4),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          'Login',
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          _buildSearchBar(),
        ],
      ),
    );
  }

  Widget _buildHeaderIcon(IconData icon, {bool hasNotification = false}) {
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFF1E1E1E),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: const Color(0xFF00BCD4).withOpacity(0.2),
              width: 1,
            ),
          ),
          child: Icon(
            icon,
            color: Colors.white,
            size: 24,
          ),
        ),
        if (hasNotification)
          Positioned(
            right: 8,
            top: 8,
            child: Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: Colors.redAccent,
                shape: BoxShape.circle,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF00BCD4).withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => Get.to(() => SearchPage()),
              behavior: HitTestBehavior.opaque,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Icon(Icons.search, color: Color(0xFF00BCD4), size: 20),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Search gyms near you...',
                      style: TextStyle(
                        color: Colors.grey[400],
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
        ],
      ),
    );
  }

  void _applyFilters(Map<String, dynamic> selectedFilters) {
    setState(() {
      filters = selectedFilters;
      filteredGymList = gymList.where((gym) {
        final bool premiumSelected = filters['premium'] ?? false;
        final bool standardSelected = filters['standard'] ?? false;

        // If no filters are selected, show all gyms
        if (!premiumSelected && !standardSelected) {
          return true;
        }

        final gymType = gym['type'] as String;

        // If both are selected, also show all (or could be interpreted as AND)
        if (premiumSelected && standardSelected) {
          return true;
        }
        
        if (premiumSelected && gymType == 'Premium') {
          return true;
        }
        if (standardSelected && gymType == 'Standard') {
          return true;
        }

        return false;
      }).toList();
    });
  }

  Widget _buildGymList() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Nearby Gyms',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              GestureDetector(
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (context) => GymFilterSheet(
                      currentFilters: filters,
                      onApply: (selectedFilters) {
                        _applyFilters(selectedFilters);
                        Navigator.pop(context);
                      },
                    ),
                  );
                },
                child: const Text(
                  'Filters',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF00BCD4),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: filteredGymList.length,
              itemBuilder: (context, index) {
                return _buildStylishGymCard(filteredGymList[index], index);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStylishGymCard(Map<String, dynamic> gymData, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A1A1A), Color(0xFF2A2A2A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
        border: Border.all(
          color: gymData['type'] == 'Premium'
              ? const Color(0xFF00BCD4).withOpacity(0.3)
              : Colors.grey.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            final gym = Gym(
              id: gymData['id'],
              name: gymData['name'],
              rating: gymData['rating'],
              distance: gymData['distance'],
              type: gymData['type'],
              imageUrl: gymData['image'],
            );
            Get.to(() => GymDetailPage(gym: gym));
          },
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        gymData['name'],
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: gymData['type'] == 'Premium'
                            ? const Color(0xFF00BCD4).withOpacity(0.2)
                            : Colors.grey.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        gymData['type'],
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: gymData['type'] == 'Premium'
                              ? const Color(0xFF00BCD4)
                              : Colors.grey[300],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.amber.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 16),
                          const SizedBox(width: 4),
                          Text(
                            gymData['rating'].toString(),
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.amber,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Icon(Icons.location_on, color: Colors.grey[400], size: 16),
                    const SizedBox(width: 4),
                    Text(
                      '${gymData['distance']} km',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[400],
                      ),
                    ),
                    const Spacer(),
                    Text(
                      gymData['price'],
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: BottomNavigationBar(
        backgroundColor: Colors.transparent,
        currentIndex: _selectedIndex,
        onTap: (index) {
          if (index == _selectedIndex) return;
          setState(() {
            _selectedIndex = index;
          });
          switch (index) {
            case 0: 
              break;
            case 1: Get.to(() => SearchPage()); break;
            case 2: Get.to(() => CartPage()); break;
            case 3: Get.to(() => MyProfilePage()); break;
          }
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF00BCD4),
        unselectedItemColor: Colors.grey[600],
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500),
        elevation: 0,
        items: [
          _buildNavItem(Icons.home_filled, 'Home', 0),
          _buildNavItem(Icons.search, 'Search', 1),
          _buildNavItem(Icons.receipt_long, 'Orders', 2),
          _buildNavItem(Icons.person_outline, 'Profile', 3),
        ],
      ),
    );
  }

  BottomNavigationBarItem _buildNavItem(IconData icon, String label, int index) {
    return BottomNavigationBarItem(
      icon: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: _selectedIndex == index
              ? const Color(0xFF00BCD4).withOpacity(0.2)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon),
      ),
      label: label,
    );
  }
}
