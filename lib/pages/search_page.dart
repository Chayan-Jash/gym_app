import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gym_app/pages/cart_page.dart';
import 'package:gym_app/pages/home_page.dart';
import 'package:gym_app/pages/myprofile_page.dart'; // Ensure MyProfilePage is imported

class SearchPage extends StatefulWidget {
  @override
  _SearchPageState createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  bool _isSearchFocused = false;
  int _selectedIndex = 1; // Search page is at index 1

  final List<String> recentSearches = [
    "Lomo saltado.",
    "Lomo saltado.",
    "Lomo saltado.",
    "Lomo saltado.",
  ];

  List<String> searchResults = [];
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _searchFocusNode.addListener(() {
      setState(() {
        _isSearchFocused = _searchFocusNode.hasFocus;
      });
    });

    _searchController.addListener(() {
      if (_searchController.text.isNotEmpty) {
        _performSearch(_searchController.text);
      } else {
        setState(() {
          searchResults.clear();
          _isSearching = false;
        });
      }
    });
  }

  //  Copied and adapted from home_page.dart
  // Widget _buildBottomNavBar() {
  //   return Container(
  //     decoration: BoxDecoration(
  //       color: Color(0xFF1A1A1A),
  //       boxShadow: [
  //         BoxShadow(
  //           color: Colors.black.withOpacity(0.3),
  //           blurRadius: 20,
  //           offset: Offset(0, -5),
  //         ),
  //       ],
  //     ),
  //     child: BottomNavigationBar(
  //       backgroundColor: Colors.transparent,
  //       currentIndex: _selectedIndex,
  //       onTap: (index) {
  //         if (index == _selectedIndex) return; // Do nothing if already on the selected tab
  //
  //         setState(() {
  //           _selectedIndex = index;
  //         });
  //
  //         switch (index) {
  //           case 0: // Home
  //             Get.offAll(() => StylishGymHomeComponent()); // Use offAll to avoid building up stack
  //             break;
  //           case 1: // Search
  //             // Already on Search page, do nothing or Get.offAll(() => SearchPage()); if you want to ensure it reloads
  //             break;
  //           case 2: // Orders
  //             // TODO: Implement Orders page navigation
  //             // Get.to(() => OrdersPage());
  //             _showSnackBar('Orders page not implemented yet');
  //             break;
  //           case 3: // Profile
  //             // TODO: Implement Profile page navigation
  //             // Get.to(() => ProfilePage());
  //             _showSnackBar('Profile page not implemented yet');
  //             break;
  //         }
  //       },
  //       type: BottomNavigationBarType.fixed,
  //       selectedItemColor: Color(0xFF00BCD4),
  //       unselectedItemColor: Colors.grey[600],
  //       selectedLabelStyle: TextStyle(fontWeight: FontWeight.w600),
  //       unselectedLabelStyle: TextStyle(fontWeight: FontWeight.w500),
  //       elevation: 0,
  //       items: [
  //         BottomNavigationBarItem(
  //           icon: Container(
  //             padding: EdgeInsets.all(8),
  //             decoration: BoxDecoration(
  //               color: _selectedIndex == 0
  //                   ? Color(0xFF00BCD4).withOpacity(0.2)
  //                   : Colors.transparent,
  //               borderRadius: BorderRadius.circular(12),
  //             ),
  //             child: Icon(Icons.home_filled),
  //           ),
  //           label: 'Home',
  //         ),
  //         BottomNavigationBarItem(
  //           icon: Container(
  //             padding: EdgeInsets.all(8),
  //             decoration: BoxDecoration(
  //               color: _selectedIndex == 1
  //                   ? Color(0xFF00BCD4).withOpacity(0.2)
  //                   : Colors.transparent,
  //               borderRadius: BorderRadius.circular(12),
  //             ),
  //             // Removed nested GestureDetector as onTap of BottomNavigationBar handles it
  //             child: Icon(Icons.search),
  //           ),
  //           label: 'Search',
  //         ),
  //         BottomNavigationBarItem(
  //           icon: Container(
  //             padding: EdgeInsets.all(8),
  //             decoration: BoxDecoration(
  //               color: _selectedIndex == 2
  //                   ? Color(0xFF00BCD4).withOpacity(0.2)
  //                   : Colors.transparent,
  //               borderRadius: BorderRadius.circular(12),
  //             ),
  //             child: Icon(Icons.receipt_long),
  //           ),
  //           label: 'Orders',
  //         ),
  //         BottomNavigationBarItem(
  //           icon: Container(
  //             padding: EdgeInsets.all(8),
  //             decoration: BoxDecoration(
  //               color: _selectedIndex == 3
  //                   ? Color(0xFF00BCD4).withOpacity(0.2)
  //                   : Colors.transparent,
  //               borderRadius: BorderRadius.circular(12),
  //             ),
  //             child: Icon(Icons.person_outline),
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
      backgroundColor: Color(0xFF2B2B2B),
      appBar: AppBar(
        backgroundColor: Color(0xFF2B2B2B),
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            } else {
              // If cannot pop (e.g., direct navigation), go to home
              Get.offAll(() => StylishGymHomeComponent());
            }
          }
        ),
        title: Text(
          'Search',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search Bar
          Padding(
            padding: EdgeInsets.all(16),
            child: Container(
              decoration: BoxDecoration(
                color: Color(0xFF3A3A3A),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _isSearchFocused ? Colors.green : Colors.transparent,
                  width: 1,
                ),
              ),
              child: TextField(
                controller: _searchController,
                focusNode: _searchFocusNode,
                style: TextStyle(color: Colors.white, fontSize: 16),
                decoration: InputDecoration(
                  hintText: 'Search',
                  hintStyle: TextStyle(
                    color: Colors.grey[500],
                    fontSize: 16,
                  ),
                  prefixIcon: Icon(
                    Icons.search,
                    color: _isSearchFocused ? Colors.green : Colors.grey[500],
                    size: 22,
                  ),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: Icon(
                            Icons.clear,
                            color: Colors.grey[500],
                            size: 20,
                          ),
                          onPressed: () {
                            _searchController.clear();
                            setState(() {
                              searchResults.clear();
                              _isSearching = false;
                            });
                          },
                        )
                      : null,
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                ),
              ),
            ),
          ),

          // Content Area
          Expanded(
            child: _searchController.text.isEmpty
                ? _buildRecentSearches()
                : _buildSearchResults(),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNavBar(), // Added bottom navigation bar
    );
  }

  Widget _buildRecentSearches() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Recent search header
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Recent search',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              TextButton(
                onPressed: _clearAllRecentSearches,
                child: Text(
                  'Clear all',
                  style: TextStyle(
                    color: Colors.grey[400],
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 8),

        // Recent search items
        Expanded(
          child: recentSearches.isEmpty
              ? _buildEmptyRecentSearches()
              : ListView.builder(
                  itemCount: recentSearches.length,
                  itemBuilder: (context, index) {
                    return _buildRecentSearchItem(recentSearches[index], index);
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildRecentSearchItem(String searchTerm, int index) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: () => _selectRecentSearch(searchTerm),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 0, vertical: 12),
            child: Row(
              children: [
                Icon(
                  Icons.history,
                  color: Colors.grey[500],
                  size: 20,
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Text(
                    searchTerm,
                    style: TextStyle(
                      color: Colors.grey[400],
                      fontSize: 16,
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(
                    Icons.close,
                    color: Colors.grey[500],
                    size: 18,
                  ),
                  onPressed: () => _removeRecentSearch(index),
                  constraints: BoxConstraints(
                    minWidth: 32,
                    minHeight: 32,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyRecentSearches() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search,
            color: Colors.grey[600],
            size: 48,
          ),
          SizedBox(height: 16),
          Text(
            'No recent searches',
            style: TextStyle(
              color: Colors.grey[500],
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResults() {
    if (_isSearching) {
      return Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
        ),
      );
    }

    if (searchResults.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off,
              color: Colors.grey[600],
              size: 48,
            ),
            SizedBox(height: 16),
            Text(
              'No results found',
              style: TextStyle(
                color: Colors.grey[500],
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Try different keywords',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 14,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 16),
      itemCount: searchResults.length,
      itemBuilder: (context, index) {
        return _buildSearchResultItem(searchResults[index]);
      },
    );
  }

  Widget _buildSearchResultItem(String result) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: Color(0xFF3A3A3A),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: () => _selectSearchResult(result),
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(
                  Icons.search,
                  color: Colors.green,
                  size: 20,
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    result,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Copied and adapted from home_page.dart
  Widget _buildBottomNavBar() {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xFF1A1A1A),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 20,
            offset: Offset(0, -5),
          ),
        ],
      ),
      child: BottomNavigationBar(
        backgroundColor: Colors.transparent,
        currentIndex: _selectedIndex,
        onTap: (index) {
          if (index == _selectedIndex) return; // Do nothing if already on the selected tab

          setState(() {
            _selectedIndex = index;
          });

          switch (index) {
            case 0: // Home
              Get.offAll(() => StylishGymHomeComponent()); // Use offAll to avoid building up stack
              break;
            case 1: // Search
            // Already on Search page, do nothing or Get.offAll(() => SearchPage()); if you want to ensure it reloads
              break;
            case 2: // Orders
            // TODO: Implement Orders page navigation
              Get.to(() => CartPage());
              //_showSnackBar('Orders page not implemented yet');
              break;
            case 3: // Profile
            // TODO: Implement Profile page navigation
              Get.to(() => MyProfilePage());
              //_showSnackBar('Profile page not implemented yet');
              break;
          }
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Color(0xFF00BCD4),
        unselectedItemColor: Colors.grey[600],
        selectedLabelStyle: TextStyle(fontWeight: FontWeight.w600),
        unselectedLabelStyle: TextStyle(fontWeight: FontWeight.w500),
        elevation: 0,
        items: [
          BottomNavigationBarItem(
            icon: Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: _selectedIndex == 0
                    ? Color(0xFF00BCD4).withOpacity(0.2)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.home_filled),
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: _selectedIndex == 1
                    ? Color(0xFF00BCD4).withOpacity(0.2)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              // Removed nested GestureDetector as onTap of BottomNavigationBar handles it
              child: Icon(Icons.search),
            ),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: _selectedIndex == 2
                    ? Color(0xFF00BCD4).withOpacity(0.2)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.receipt_long),
            ),
            label: 'Orders',
          ),
          BottomNavigationBarItem(
            icon: Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: _selectedIndex == 3
                    ? Color(0xFF00BCD4).withOpacity(0.2)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.person_outline),
            ),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  void _performSearch(String query) {
    setState(() {
      _isSearching = true;
    });

    // Simulate search delay
    Future.delayed(Duration(milliseconds: 500), () {
      setState(() {
        _isSearching = false;
        // Mock search results
        searchResults = [
          '$query - Recipe 1',
          '$query - Recipe 2',
          '$query - Recipe 3',
          '$query - Ingredients',
          '$query - Cooking tips',
        ];
      });
    });
  }

  void _selectRecentSearch(String searchTerm) {
    _searchController.text = searchTerm;
    _searchFocusNode.requestFocus();
  }

  void _selectSearchResult(String result) {
    // Add to recent searches if not already there
    if (!recentSearches.contains(_searchController.text)) {
      setState(() {
        recentSearches.insert(0, _searchController.text);
        if (recentSearches.length > 10) {
          recentSearches.removeLast();
        }
      });
    }

    // TODO: Navigate to result details or handle selection
    _showSnackBar('Selected: $result');
  }

  void _removeRecentSearch(int index) {
    setState(() {
      recentSearches.removeAt(index);
    });
  }

  void _clearAllRecentSearches() {
    setState(() {
      recentSearches.clear();
    });
    _showSnackBar('Recent searches cleared');
  }

  void _showSnackBar(String message) {
    if (mounted) { // Ensure the widget is still in the tree
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }
}
