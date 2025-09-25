import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gym_app/pages/home_page.dart';
import 'package:gym_app/pages/myprofile_page.dart';
import 'package:gym_app/pages/search_page.dart';
import 'package:intl/intl.dart' as intl;

// Gym Model
class Gym {
  final String id;
  final String name;
  final double rating;
  final double distance;
  final String type;
  final String imageUrl;

  Gym({
    required this.id,
    required this.name,
    required this.rating,
    required this.distance,
    required this.type,
    required this.imageUrl,
  });
}

// Pricing Plan Model
class PricingPlan {
  final String id;
  final String name;
  final String duration;
  final double price;
  final List<String> features;

  PricingPlan({
    required this.id,
    required this.name,
    required this.duration,
    required this.price,
    required this.features,
  });

  String get formattedPrice => '₹${price.toStringAsFixed(0)}';
}

// Cart Item Model
class CartItem {
  final String id;
  final Gym gym;
  final PricingPlan plan;
  int quantity;
  DateTime addedDate;
  DateTime? startDate;

  CartItem({
    required this.id,
    required this.gym,
    required this.plan,
    this.quantity = 1,
    required this.addedDate,
    this.startDate,
  });

  double get totalPrice => plan.price * quantity;
  String get formattedTotalPrice => '₹${totalPrice.toStringAsFixed(0)}';
}

// Order History Model
class OrderHistory {
  final String id;
  final List<CartItem> items;
  final DateTime orderDate;
  final double totalAmount;
  final String status;

  OrderHistory({
    required this.id,
    required this.items,
    required this.orderDate,
    required this.totalAmount,
    required this.status,
  });

  String get formattedTotal => '₹${totalAmount.toStringAsFixed(0)}';
  String get formattedDate => intl.DateFormat('dd MMM yyyy, hh:mm a').format(orderDate);
}

// Cart Manager - Enhanced with history functionality
class CartManager {
  static final CartManager _instance = CartManager._internal();
  factory CartManager() => _instance;
  CartManager._internal();

  final List<CartItem> _cartItems = [];
  final List<OrderHistory> _orderHistory = [];
  final ValueNotifier<int> _cartCountNotifier = ValueNotifier(0);

  List<CartItem> get cartItems => List.unmodifiable(_cartItems);
  List<OrderHistory> get orderHistory => List.unmodifiable(_orderHistory);
  ValueNotifier<int> get cartCountNotifier => _cartCountNotifier;
  int get cartCount => _cartItems.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal => _cartItems.fold(0.0, (sum, item) => sum + item.totalPrice);
  double get deliveryCharge => 0.0;
  double get discount => 10.0;
  double get total => subtotal + deliveryCharge - discount;

  void addToCart(Gym gym, PricingPlan plan, DateTime? startDate) {
    final existingItemIndex = _cartItems.indexWhere(
            (item) => item.gym.id == gym.id && item.plan.id == plan.id && item.startDate == startDate
    );

    if (existingItemIndex != -1) {
      _cartItems[existingItemIndex].quantity++;
    } else {
      final cartItem = CartItem(
        id: '${gym.id}_${plan.id}_${DateTime.now().millisecondsSinceEpoch}',
        gym: gym,
        plan: plan,
        addedDate: DateTime.now(),
        startDate: startDate,
      );
      _cartItems.add(cartItem);
    }
    _updateCartCount();
  }

  void removeFromCart(String cartItemId) {
    _cartItems.removeWhere((item) => item.id == cartItemId);
    _updateCartCount();
  }

  void updateQuantity(String cartItemId, int newQuantity) {
    if (newQuantity <= 0) {
      removeFromCart(cartItemId);
      return;
    }

    final itemIndex = _cartItems.indexWhere((item) => item.id == cartItemId);
    if (itemIndex != -1) {
      _cartItems[itemIndex].quantity = newQuantity;
      _updateCartCount();
    }
  }

  void updateStartDate(String cartItemId, DateTime newStartDate) {
    final itemIndex = _cartItems.indexWhere((item) => item.id == cartItemId);
    if (itemIndex != -1) {
      _cartItems[itemIndex].startDate = newStartDate;
      _updateCartCount(); 
    }
  }

  void clearCart() {
    if (_cartItems.isNotEmpty) {
      final order = OrderHistory(
        id: 'order_${DateTime.now().millisecondsSinceEpoch}',
        items: List.from(_cartItems),
        orderDate: DateTime.now(),
        totalAmount: total,
        status: 'Confirmed',
      );
      _orderHistory.insert(0, order); 
    }
    _cartItems.clear();
    _updateCartCount();
  }

  void _updateCartCount() {
    _cartCountNotifier.value = cartCount;
  }

  void reorder(OrderHistory order, {DateTime? newStartDate}) {
    for (var item in order.items) {
      for (int i = 0; i < item.quantity; i++) {
         addToCart(item.gym, item.plan, newStartDate ?? item.startDate);
      }
    }
  }

  void addDemoItems() {
    final demoGym1 = Gym(
      id: '1',
      name: 'PowerFlex Fitness Center',
      rating: 4.8,
      distance: 0.5,
      type: 'Premium',
      imageUrl: 'assets/gym1.png',
    );

    final demoGym2 = Gym(
      id: '2',
      name: 'Iron Beast Gym',
      rating: 4.6,
      distance: 1.2,
      type: 'Standard',
      imageUrl: 'assets/gym2.png',
    );

    final premiumPlan = PricingPlan(
      id: 'premium',
      name: 'Premium Plan',
      duration: '3 Months',
      price: 799,
      features: ['Premium access', 'Personal trainer', '5 meals/day'],
    );

    final basicPlan = PricingPlan(
      id: 'basic',
      name: 'Basic Plan',
      duration: '1 Month',
      price: 299,
      features: ['Basic access', 'Email support', '3 meals/day'],
    );

    addToCart(demoGym1, premiumPlan, DateTime.now().add(const Duration(days: 7)));
    addToCart(demoGym2, basicPlan, DateTime.now().add(const Duration(days: 14)));
    _addDemoHistory();
  }

  void _addDemoHistory() {
    final demoGym3 = Gym(
      id: '3',
      name: 'Muscle Factory',
      rating: 4.5,
      distance: 0.8,
      type: 'Premium',
      imageUrl: 'assets/gym3.png',
    );
    final basicPlan = PricingPlan(
      id: 'basic',
      name: 'Basic Plan',
      duration: '1 Month',
      price: 299,
      features: ['Basic access', 'Email support', '3 meals/day'],
    );

    final standardPlan = PricingPlan(
      id: 'standard',
      name: 'Standard Plan',
      duration: '2 Months',
      price: 549,
      features: ['Standard access', 'Group classes', '4 meals/day'],
    );

    final demoOrderItem = CartItem(
      id: 'demo_order_1',
      gym: demoGym3,
      plan: standardPlan,
      quantity: 1,
      addedDate: DateTime.now().subtract(const Duration(days: 15)),
      startDate: DateTime.now().subtract(const Duration(days: 10)),
    );
    final demoOrderItem2 = CartItem(
      id: 'demo_order_2',
      gym: demoGym3,
      plan: basicPlan,
      quantity: 2,
      addedDate: DateTime.now().subtract(const Duration(days: 20)),
      startDate: DateTime.now().subtract(const Duration(days: 15)),
    );

    final demoOrder = OrderHistory(
      id: 'demo_order_001',
      items: [demoOrderItem, demoOrderItem2],
      orderDate: DateTime.now().subtract(const Duration(days: 15)),
      totalAmount: (549 * 1) + (299 * 2) - 10,
      status: 'Active',
    );
    _orderHistory.add(demoOrder);
  }
}

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> with TickerProviderStateMixin {
  final CartManager _cartManager = CartManager();
  int _selectedIndex = 2;
  int _selectedTab = 0;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        setState(() {
          _selectedTab = _tabController.index;
        });
      } else if (_tabController.index != _selectedTab) {
         setState(() {
          _selectedTab = _tabController.index;
        });
      }
    });
    if (_cartManager.cartItems.isEmpty && _cartManager.orderHistory.isEmpty) {
      _cartManager.addDemoItems();
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<DateTime?> _promptForNewStartDateForReorder(BuildContext context) async {
    return await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(), 
      lastDate: DateTime(2101),
      helpText: 'Select Start Date For Reorder',
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: ColorScheme.dark(
              primary: const Color(0xFF40E0D0),
              onPrimary: Colors.black, 
              onSurface: Colors.white.withAlpha((0.8 * 255).round()),
            ),
            dialogBackgroundColor: const Color(0xFF1a1a1a),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xFF40E0D0),
              ),
            ),
          ),
          child: child!,
        );
      },
    );
  }

  Future<void> _reorderOrder(OrderHistory order) async {
    final DateTime? newStartDate = await _promptForNewStartDateForReorder(context);
    if (newStartDate != null) {
      _cartManager.reorder(order, newStartDate: newStartDate);
      _tabController.animateTo(0);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Items from order #${order.id.substring(order.id.length - 6)} added to cart with new start date.'),
            backgroundColor: const Color(0xFF40E0D0),
          ),
        );
         setState(() {}); // To refresh the cart content if needed
      }
    } else {
       if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Reorder cancelled. No start date selected.'),
            backgroundColor: Colors.orange,
          ),
        );
      }
    }
  }

  void _placeOrder() {
    if (_cartManager.cartItems.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Your cart is empty!'), backgroundColor: Colors.red),
      );
      return;
    }
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1a1a1a),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: const Color(0xFF40E0D0).withAlpha((0.3 * 255).round()), width: 1),
          ),
          title: Text('Confirm Order', style: TextStyle(color: Colors.white.withAlpha((0.95 * 255).round()), fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Are you sure you want to place this order?', style: TextStyle(color: Colors.white.withAlpha((0.8 * 255).round()))),
              const SizedBox(height: 16),
              Text('Total: ₹${_cartManager.total.toStringAsFixed(0)}', style: const TextStyle(color: Color(0xFF40E0D0), fontWeight: FontWeight.bold, fontSize: 18)),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.of(context).pop(), child: Text('Cancel', style: TextStyle(color: Colors.white.withAlpha((0.7 * 255).round())))),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                _cartManager.clearCart();
                if(mounted){
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Order placed successfully!'), backgroundColor: Color(0xFF40E0D0)));
                  setState(() {});
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF40E0D0), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
              child: const Text('Confirm', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  Widget _buildTabBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(color: Colors.white.withAlpha((0.1 * 255).round()), borderRadius: BorderRadius.circular(12)),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(color: const Color(0xFF40E0D0), borderRadius: BorderRadius.circular(12)),
        labelPadding: EdgeInsets.zero,
        indicatorPadding: EdgeInsets.zero,
        indicatorSize: TabBarIndicatorSize.tab,
        labelColor: Colors.white,
        unselectedLabelColor: Colors.white.withAlpha((0.6 * 255).round()),
        labelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
        tabs: const [Tab(text: 'Cart'), Tab(text: 'History')],
      ),
    );
  }

  Widget _buildCartContent() {
    return ValueListenableBuilder<int>(
      valueListenable: _cartManager.cartCountNotifier,
      builder: (context, cartCount, child) {
        if (_cartManager.cartItems.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.shopping_cart_outlined, size: 80, color: Colors.white.withAlpha((0.4 * 255).round())),
                const SizedBox(height: 16),
                Text('Your cart is empty', style: TextStyle(fontSize: 20, color: Colors.white.withAlpha((0.6 * 255).round()), fontWeight: FontWeight.w500)),
                const SizedBox(height: 8),
                Text('Add some gym memberships to get started', style: TextStyle(fontSize: 14, color: Colors.white.withAlpha((0.4 * 255).round()))),
              ],
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          itemCount: _cartManager.cartItems.length,
          itemBuilder: (context, index) {
            final cartItem = _cartManager.cartItems[index];
            return CartItemCard(
              cartItem: cartItem,
              onQuantityChanged: (newQuantity) {
                _cartManager.updateQuantity(cartItem.id, newQuantity);
                // setState(() {}); // ValueListenableBuilder handles rebuild for cart count related changes
              },
              onRemove: () {
                _cartManager.removeFromCart(cartItem.id);
                // setState(() {}); // ValueListenableBuilder handles rebuild
              },
              onStartDateChanged: (newDate) {
                 _cartManager.updateStartDate(cartItem.id, newDate);
                 setState(() {}); // Date change needs explicit rebuild if not tied to cartCountNotifier directly for display.
              },
            );
          },
        );
      },
    );
  }

  Widget _buildHistoryContent() {
    if (_cartManager.orderHistory.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.history, size: 80, color: Colors.white.withAlpha((0.4 * 255).round())),
            const SizedBox(height: 16),
            Text('No order history', style: TextStyle(fontSize: 20, color: Colors.white.withAlpha((0.6 * 255).round()), fontWeight: FontWeight.w500)),
            const SizedBox(height: 8),
            Text('Your previous orders will appear here', style: TextStyle(fontSize: 14, color: Colors.white.withAlpha((0.4 * 255).round()))),
          ],
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: _cartManager.orderHistory.length,
      itemBuilder: (context, index) {
        final order = _cartManager.orderHistory[index];
        return OrderHistoryCard(order: order, onReorder: () => _reorderOrder(order));
      },
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha((0.3 * 255).round()), blurRadius: 20, offset: const Offset(0, -5))],
      ),
      child: BottomNavigationBar(
        backgroundColor: Colors.transparent,
        currentIndex: _selectedIndex,
        onTap: (index) {
          if (index == _selectedIndex) return;
          setState(() => _selectedIndex = index);
          switch (index) {
            case 0: Get.offAll(() => StylishGymHomeComponent()); break;
            case 1: Get.to(() => SearchPage()); break;
            case 2: break;
            case 3: Get.to(() => MyProfilePage()); break;
          }
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF00BCD4),
        unselectedItemColor: Colors.grey[600],
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500),
        elevation: 0,
        items: List.generate(4, (i) => BottomNavigationBarItem(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: _selectedIndex == i ? const Color(0xFF00BCD4).withAlpha((0.2 * 255).round()) : Colors.transparent, borderRadius: BorderRadius.circular(12)),
            child: Icon([Icons.home_filled, Icons.search, Icons.receipt_long, Icons.person_outline][i]),
          ),
          label: ['Home', 'Search', 'Orders', 'Profile'][i],
        )),
      ),
    );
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
              padding: const EdgeInsets.all(20.0),
              child: Row(
                children: [
                  Text('Orders', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w600, color: Colors.white.withAlpha((0.95 * 255).round()))),
                ],
              ),
            ),
            _buildTabBar(),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildCartContent(),
                  _buildHistoryContent(),
                ],
              ),
            ),
            if (_selectedTab == 0)
              ValueListenableBuilder<int>(
                valueListenable: _cartManager.cartCountNotifier,
                builder: (context, cartCount, child) {
                  if (_cartManager.cartItems.isEmpty) return const SizedBox.shrink();
                  return Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(color: Colors.white.withAlpha((0.05 * 255).round()), borderRadius: const BorderRadius.only(topLeft: Radius.circular(24), topRight: Radius.circular(24))),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Payment summary', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white.withAlpha((0.95 * 255).round()))),
                        const SizedBox(height: 16),
                        _buildSummaryRow('Sub total', '₹${_cartManager.subtotal.toStringAsFixed(0)}'),
                        _buildSummaryRow('Discount', '-₹${_cartManager.discount.toStringAsFixed(0)}', isDiscount: true),
                        const SizedBox(height: 16),
                        Divider(color: Colors.white.withAlpha((0.2 * 255).round())),
                        const SizedBox(height: 8),
                        _buildSummaryRow('Total', '₹${_cartManager.total.toStringAsFixed(0)}', isTotal: true),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _placeOrder,
                            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF7BA05B), padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                            child: const Text('Place order', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white)),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    ),
    bottomNavigationBar: _buildBottomNavBar(),
  );
}

  Widget _buildSummaryRow(String label, String value, {bool isDiscount = false, bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: isTotal ? 18 : 16, fontWeight: isTotal ? FontWeight.bold : FontWeight.normal, color: Colors.white.withAlpha((0.7 * 255).round()))),
          Text(value, style: TextStyle(fontSize: isTotal ? 18 : 16, fontWeight: isTotal ? FontWeight.bold : FontWeight.w500, color: isDiscount ? Colors.green : isTotal ? const Color(0xFF40E0D0) : Colors.white.withAlpha((0.9 * 255).round()))),
        ],
      ),
    );
  }
}

class CartItemCard extends StatelessWidget {
  final CartItem cartItem;
  final Function(int) onQuantityChanged;
  final VoidCallback onRemove;
  final Function(DateTime) onStartDateChanged;

  const CartItemCard({
    super.key,
    required this.cartItem,
    required this.onQuantityChanged,
    required this.onRemove,
    required this.onStartDateChanged, 
  });

  Future<void> _selectDate(BuildContext context, CartItem item, Function(DateTime) onSelected) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: item.startDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: ColorScheme.dark(
              primary: const Color(0xFF40E0D0),
              onPrimary: Colors.black,
              onSurface: Colors.white.withAlpha((0.8 * 255).round()),
            ),
            dialogBackgroundColor: const Color(0xFF1a1a1a),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(foregroundColor: const Color(0xFF40E0D0)),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != item.startDate) {
      onSelected(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha((0.08 * 255).round()),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF40E0D0).withAlpha((0.2 * 255).round()), width: 1),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha((0.2 * 255).round()), blurRadius: 8, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 50, height: 50,
                decoration: BoxDecoration(color: (cartItem.gym.type == 'Premium' ? const Color(0xFF40E0D0) : Colors.orange).withAlpha((0.3 * 255).round()), borderRadius: BorderRadius.circular(25)),
                child: Icon(Icons.fitness_center, color: cartItem.gym.type == 'Premium' ? const Color(0xFF40E0D0) : Colors.orange, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(cartItem.gym.name, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white.withAlpha((0.95 * 255).round()))),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(color: const Color(0xFF6366F1).withAlpha((0.2 * 255).round()), borderRadius: BorderRadius.circular(8)),
                      child: Text('${cartItem.plan.name} - ${cartItem.plan.duration}', style: const TextStyle(fontSize: 12, color: Color(0xFF6366F1), fontWeight: FontWeight.w500)),
                    ),
                  ],
                ),
              ),
              IconButton(onPressed: onRemove, icon: Icon(Icons.delete_outline, color: Colors.red.withAlpha((0.7 * 255).round()))),
            ],
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () => _selectDate(context, cartItem, onStartDateChanged),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Row(
                children: [
                  Icon(Icons.calendar_today, color: Colors.white.withAlpha((0.7 * 255).round()), size: 16),
                  const SizedBox(width: 8),
                  Text(
                    cartItem.startDate != null 
                        ? 'Starts: ${intl.DateFormat('dd MMM yyyy').format(cartItem.startDate!)}'
                        : 'Set Start Date',
                    style: TextStyle(fontSize: 14, color: Colors.white.withAlpha((0.8 * 255).round())),
                  ),
                  const SizedBox(width: 8),
                  Icon(Icons.edit, color: const Color(0xFF40E0D0), size: 16),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  _buildQuantityButton(context, Icons.remove, () => { if (cartItem.quantity > 1) onQuantityChanged(cartItem.quantity - 1) }),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                    child: Text('${cartItem.quantity}', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white.withAlpha((0.95 * 255).round()))),
                  ),
                  _buildQuantityButton(context, Icons.add, () => onQuantityChanged(cartItem.quantity + 1)),
                ],
              ),
              Text(cartItem.formattedTotalPrice, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF40E0D0))),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: const Color(0xFF6366F1).withAlpha((0.1 * 255).round()), borderRadius: BorderRadius.circular(8)),
            child: Text('Features: ${cartItem.plan.features.join(', ')}', style: TextStyle(fontSize: 12, color: const Color(0xFF6366F1).withAlpha((0.8 * 255).round()))),
          ),
        ],
      ),
    );
  }

  Widget _buildQuantityButton(BuildContext context, IconData icon, VoidCallback onPressed) {
    return Container(
      width: 32, height: 32,
      decoration: BoxDecoration(color: Colors.white.withAlpha((0.1 * 255).round()), borderRadius: BorderRadius.circular(8)),
      child: IconButton(padding: EdgeInsets.zero, onPressed: onPressed, icon: Icon(icon, color: Colors.white.withAlpha((0.8 * 255).round()), size: 16)),
    );
  }
}

class OrderHistoryCard extends StatelessWidget {
  final OrderHistory order;
  final VoidCallback onReorder;

  const OrderHistoryCard({super.key, required this.order, required this.onReorder});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha((0.08 * 255).round()),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF40E0D0).withAlpha((0.2 * 255).round()), width: 1),
        boxShadow: [BoxShadow(color: Colors.black.withAlpha((0.2 * 255).round()), blurRadius: 8, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Order #${order.id.substring(order.id.length - 6)}', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white.withAlpha((0.95 * 255).round()))),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: order.status == 'Active' ? Colors.green.withAlpha((0.2 * 255).round()) : const Color(0xFF40E0D0).withAlpha((0.2 * 255).round()), borderRadius: BorderRadius.circular(8)),
                child: Text(order.status, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: order.status == 'Active' ? Colors.green : const Color(0xFF40E0D0))),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(order.formattedDate, style: TextStyle(fontSize: 14, color: Colors.white.withAlpha((0.6 * 255).round()))),
          const SizedBox(height: 12),
          ...order.items.map((item) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: [
                Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(color: (item.gym.type == 'Premium' ? const Color(0xFF40E0D0) : Colors.orange).withAlpha((0.3 * 255).round()), borderRadius: BorderRadius.circular(20)),
                  child: Icon(Icons.fitness_center, color: item.gym.type == 'Premium' ? const Color(0xFF40E0D0) : Colors.orange, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.gym.name, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.white.withAlpha((0.9 * 255).round()))),
                      Text('${item.plan.name} - ${item.plan.duration}', style: TextStyle(fontSize: 12, color: Colors.white.withAlpha((0.6 * 255).round()))),
                    ],
                  ),
                ),
                Text(item.formattedTotalPrice, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF40E0D0))),
              ],
            ),
          )).toList(),
          const SizedBox(height: 12),
          Divider(color: Colors.white.withAlpha((0.2 * 255).round())),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total Amount', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white.withAlpha((0.8 * 255).round()))),
              Text(order.formattedTotal, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF40E0D0))),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onReorder,
              icon: const Icon(Icons.refresh, color: Colors.white, size: 20),
              label: const Text('Reorder', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF40E0D0).withOpacity(0.8), padding: const EdgeInsets.symmetric(vertical: 12), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
            ),
          ),
        ],
      ),
    );
  }
}
