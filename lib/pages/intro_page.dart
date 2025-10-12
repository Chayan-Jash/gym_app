import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gym_app/pages/home_page.dart';
import 'package:gym_app/pages/login_page.dart';

class FitnessHomePage extends StatefulWidget {
  const FitnessHomePage({super.key});

  @override
  _FitnessHomePageState createState() => _FitnessHomePageState();
}

class _FitnessHomePageState extends State<FitnessHomePage> {
  int _selectedIndex = 0; // For bottom navigation
  int _welcomePageIndex = 0; // For welcome section PageView
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    // Removed listener, will use onPageChanged in PageView.builder
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1A1A1A),
      body: SafeArea(
        child: Padding( // Replaced SingleChildScrollView with Padding
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section
              _buildHeader(),
              SizedBox(height: 24),

              // Welcome Message as PageView
              _buildWelcomeSectionPageView(), // Updated name
              SizedBox(height: 16), // Adjusted spacing if needed

              // Bottom Indicators for Welcome Section
              _buildWelcomePageIndicators(), // Updated name, placed after PageView
              SizedBox(height: 42),


              // Dining Room Section
              _buildDiningRoomSection(),
              SizedBox(height: 53),

              // Action Button
              _buildActionButton(),
              SizedBox(height: 24),

              // Note: Original _buildBottomIndicators was here. Replaced by _buildWelcomePageIndicators
            ],
          ),
        ),
      ),
      //bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Icon(
        //   Icons.menu,
        //   color: Colors.white,
        //   size: 28,
        // ),
        Text(
          'GYMYA',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        // CircleAvatar(
        //   radius: 20,
        //   backgroundColor: Colors.grey[700],
        //   child: Icon(
        //     Icons.person,
        //     color: Colors.white,
        //     size: 24,
        //   ),
        // ),
      ],
    );
  }

  Widget _buildWelcomePage(int index) {
    BoxDecoration pageDecoration = BoxDecoration(
      color: Color(0xFF2A2A2A),
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.black26,
          blurRadius: 8,
          offset: Offset(0, 4),
        ),
      ],
    );

    Widget pageContent;

    if (index == 0) {
      pageContent = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 180,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Color(0xFF3A3A3A),
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(
                image: AssetImage('assets/gym_equipment.jpg'), // Placeholder
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.3),
                  BlendMode.darken,
                ),
              ),
            ),
            child: Center(
              child: Icon(
                Icons.fitness_center, // Placeholder
                color: Colors.white70,
                size: 48,
              ),
            ),
          ),
          SizedBox(height: 20),
          Text(
            'Welcome to Page 1', // Placeholder
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 8),
          Text(
            'This is the content for the first page of the welcome section. Customize it as needed.', // Placeholder
            style: TextStyle(
              color: Colors.white70,
              fontSize: 16,
              height: 1.4,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      );
    }
    else if (index == 1) {
      pageContent = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 180,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Color(0xFF3A3A3A),
              borderRadius: BorderRadius.circular(12),
              // Example: Use a different asset or a solid color
              // image: DecorationImage(
              //   image: AssetImage('assets/page_2_image.jpg'),
              //   fit: BoxFit.cover,
              // ),
            ),
            child: Center(
              child: Icon(
                Icons.directions_run, // Different Icon
                color: Colors.white70,
                size: 48,
              ),
            ),
          ),
          SizedBox(height: 20),
          Text(
            'Discover New Workouts - Page 2', // Placeholder
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 8),
          Text(
            'Explore a variety of exercises and routines tailored for you on page 2.', // Placeholder
            style: TextStyle(
              color: Colors.white70,
              fontSize: 16,
              height: 1.4,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      );
    } else { // Assuming 3 pages, so index == 2
      pageContent = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 60), 
          Text(
            'Track Your Progress - Page 3', // Placeholder
            style: TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 16),
          Text(
            'Monitor your achievements and stay motivated on your fitness journey with page 3.', // Placeholder
            style: TextStyle(
              color: Colors.white70,
              fontSize: 17,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
           SizedBox(height: 60),
        ],
      );
    }

    return Container(
      padding: EdgeInsets.all(20),
      decoration: pageDecoration,
      child: pageContent,
    );
  }

  Widget _buildWelcomeSectionPageView() {
    double pageViewHeight = 390.0; // Estimated height for content consistency

    return Container(
      height: pageViewHeight,
      child: PageView.builder(
        controller: _pageController,
        itemCount: 3, // Ensure this matches the number of pages in _buildWelcomePageIndicators
        onPageChanged: (int index) {
          setState(() {
            _welcomePageIndex = index;
          });
        },
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 7.0), // Add some spacing between pages if desired
            child: _buildWelcomePage(index),
          );
        },
      ),
    );
  }

  Widget _buildDiningRoomSection() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Color(0xFFF5F5DC),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Dining room tables and chairs made of solid wood immediately bring an inviting vibe.',
            style: TextStyle(
              color: Color(0xFF5A5A5A),
              fontSize: 14,
              height: 1.4,
            ),
          ),
          SizedBox(height: 16),
          Text(
            'Build your unique dining room look',
            style: TextStyle(
              color: Color(0xFF2A2A2A),
              fontSize: 22,
              fontWeight: FontWeight.bold,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton() {
    return Container(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: () {
          Get.to(LoginPage());
          print('Next button pressed');
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFF8BC34A),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          elevation: 4,
        ),
        child: Text(
          'Next',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
            letterSpacing: 1,
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomePageIndicators() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) { // Ensure this matches itemCount in PageView.builder
        return Container(
          margin: EdgeInsets.symmetric(horizontal: 4),
          width: index == _welcomePageIndex ? 24 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: index == _welcomePageIndex ? Color(0xFF8BC34A) : Color(0xFF5A5A5A),
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }

  Widget _buildBottomNavigationBar() {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: Color(0xFF2A2A2A),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 8,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildNavItem(Icons.home, 0),
          _buildNavItem(Icons.search, 1),
          _buildNavItem(Icons.favorite_border, 2),
          _buildNavItem(Icons.person_outline, 3),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, int index) {
    bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        child: Icon(
          icon,
          color: isSelected ? Color(0xFF8BC34A) : Colors.white54,
          size: 28,
        ),
      ),
    );
  }
}
