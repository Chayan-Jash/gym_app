import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';


// User Profile Data Model
class UserProfileData {
  String firstName;
  String lastName;
  String email;
  String phoneNumber;
  String dateOfBirth;
  String gender;
  String address;
  String city;
  String state;
  String pinCode;
  String country;
  String bio;
  String jobTitle;
  String company;
  String website;
  bool emailNotifications;
  bool pushNotifications;
  bool smsNotifications;
  String language;
  String timezone;
  String profileImageUrl;
  DateTime lastUpdated;

  UserProfileData({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phoneNumber,
    required this.dateOfBirth,
    required this.gender,
    required this.address,
    required this.city,
    required this.state,
    required this.pinCode,
    required this.country,
    required this.bio,
    required this.jobTitle,
    required this.company,
    required this.website,
    this.emailNotifications = true,
    this.pushNotifications = true,
    this.smsNotifications = false,
    this.language = 'English',
    this.timezone = 'Asia/Kolkata',
    this.profileImageUrl = '',
    required this.lastUpdated,
  });

  String get fullName => '$firstName $lastName';

  UserProfileData copyWith({
    String? firstName,
    String? lastName,
    String? email,
    String? phoneNumber,
    String? dateOfBirth,
    String? gender,
    String? address,
    String? city,
    String? state,
    String? pinCode,
    String? country,
    String? bio,
    String? jobTitle,
    String? company,
    String? website,
    bool? emailNotifications,
    bool? pushNotifications,
    bool? smsNotifications,
    String? language,
    String? timezone,
    String? profileImageUrl,
    DateTime? lastUpdated,
  }) {
    return UserProfileData(
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      gender: gender ?? this.gender,
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      pinCode: pinCode ?? this.pinCode,
      country: country ?? this.country,
      bio: bio ?? this.bio,
      jobTitle: jobTitle ?? this.jobTitle,
      company: company ?? this.company,
      website: website ?? this.website,
      emailNotifications: emailNotifications ?? this.emailNotifications,
      pushNotifications: pushNotifications ?? this.pushNotifications,
      smsNotifications: smsNotifications ?? this.smsNotifications,
      language: language ?? this.language,
      timezone: timezone ?? this.timezone,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }
}

class MyProfilePage extends StatefulWidget {
  const MyProfilePage({super.key});

  @override
  State<MyProfilePage> createState() => _MyProfilePageState();
}

class _MyProfilePageState extends State<MyProfilePage>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  final _scrollController = ScrollController();

  bool _isEditingPersonalInfo = false;
  bool _isLoadingPersonalInfo = false;
  final _personalInfoFormKey = GlobalKey<FormState>(); // Separate form key

  bool _isEditingAddressInfo = false;
  bool _isLoadingAddressInfo = false;
  final _addressInfoFormKey = GlobalKey<FormState>(); // Separate form key

  // Sample user data - in real app, this would come from API/database
  late UserProfileData _userData;

  // Form controllers
  final Map<String, TextEditingController> _controllers = {};

  @override
  void initState() {
    super.initState();

    _initializeUserData();
    _initializeControllers();
    _setupAnimations();
  }

  void _initializeUserData() {
    _userData = UserProfileData(
      firstName: 'Jane',
      lastName: 'Cooper',
      email: 'jane.cooper@example.com',
      phoneNumber: '+91 98765 43210',
      dateOfBirth: '15/01/1992',
      gender: 'Female',
      address: '123 Main Street, Apartment 4B',
      city: 'Mumbai',
      state: 'Maharashtra',
      pinCode: '400001',
      country: 'India',
      bio:
          'Passionate fitness enthusiast and wellness coach. Love exploring new gyms and helping others achieve their fitness goals.',
      jobTitle: 'Fitness Coach',
      company: 'FitLife Studios',
      website: 'www.janecooperfitness.com',
      lastUpdated: DateTime.now(),
    );
  }

  void _initializeControllers() {
    _controllers['firstName'] = TextEditingController(text: _userData.firstName);
    _controllers['lastName'] = TextEditingController(text: _userData.lastName);
    _controllers['email'] = TextEditingController(text: _userData.email);
    _controllers['phoneNumber'] =
        TextEditingController(text: _userData.phoneNumber);
    _controllers['dateOfBirth'] =
        TextEditingController(text: _userData.dateOfBirth);
    _controllers['address'] = TextEditingController(text: _userData.address);
    _controllers['city'] = TextEditingController(text: _userData.city);
    _controllers['state'] = TextEditingController(text: _userData.state);
    _controllers['pinCode'] = TextEditingController(text: _userData.pinCode);
    _controllers['country'] = TextEditingController(text: _userData.country);
    _controllers['bio'] = TextEditingController(text: _userData.bio);
    _controllers['jobTitle'] = TextEditingController(text: _userData.jobTitle);
    _controllers['company'] = TextEditingController(text: _userData.company);
    _controllers['website'] = TextEditingController(text: _userData.website);
  }

  void _setupAnimations() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _scrollController.dispose();
    _controllers.values.forEach((controller) => controller.dispose());
    super.dispose();
  }

  Future<void> _savePersonalInfo() async {
    if (_personalInfoFormKey.currentState!.validate()) {
      setState(() => _isLoadingPersonalInfo = true);

      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      setState(() {
        _userData = _userData.copyWith(
          firstName: _controllers['firstName']!.text,
          lastName: _controllers['lastName']!.text,
          email: _controllers['email']!.text,
          phoneNumber: _controllers['phoneNumber']!.text,
          dateOfBirth: _controllers['dateOfBirth']!.text,
          lastUpdated: DateTime.now(),
        );
        _isLoadingPersonalInfo = false;
        _isEditingPersonalInfo = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Personal information updated successfully!'),
          backgroundColor: Color(0xFF40E0D0),
        ),
      );
    }
  }

  void _cancelPersonalInfo() {
    setState(() {
      _controllers['firstName']!.text = _userData.firstName;
      _controllers['lastName']!.text = _userData.lastName;
      _controllers['email']!.text = _userData.email;
      _controllers['phoneNumber']!.text = _userData.phoneNumber;
      _controllers['dateOfBirth']!.text = _userData.dateOfBirth;
      _isEditingPersonalInfo = false;
      _isLoadingPersonalInfo = false; // Ensure loading state is off
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Personal information changes cancelled.'),
        backgroundColor: Colors.blueGrey,
      ),
    );
  }

  Future<void> _saveAddressInfo() async {
    if (_addressInfoFormKey.currentState!.validate()) {
      setState(() => _isLoadingAddressInfo = true);

      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      setState(() {
        _userData = _userData.copyWith(
          address: _controllers['address']!.text,
          city: _controllers['city']!.text,
          state: _controllers['state']!.text,
          pinCode: _controllers['pinCode']!.text,
          country: _controllers['country']!.text,
          lastUpdated: DateTime.now(),
        );
        _isLoadingAddressInfo = false;
        _isEditingAddressInfo = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Address information updated successfully!'),
          backgroundColor: Color(0xFF40E0D0),
        ),
      );
    }
  }

  void _cancelAddressInfo() {
    setState(() {
      _controllers['address']!.text = _userData.address;
      _controllers['city']!.text = _userData.city;
      _controllers['state']!.text = _userData.state;
      _controllers['pinCode']!.text = _userData.pinCode;
      _controllers['country']!.text = _userData.country;
      _isEditingAddressInfo = false;
      _isLoadingAddressInfo = false; // Ensure loading state is off
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Address information changes cancelled.'),
        backgroundColor: Colors.blueGrey,
      ),
    );
  }

  void _showChangePasswordDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        final currentPasswordController = TextEditingController();
        final newPasswordController = TextEditingController();
        final confirmPasswordController = TextEditingController();
        bool obscureCurrentPassword = true;
        bool obscureNewPassword = true;
        bool obscureConfirmPassword = true;

        return StatefulBuilder(
          builder: (context, setState) {
            return Dialog(
              backgroundColor: Colors.transparent,
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFF1a1a1a),
                      Color(0xFF0d1b1e),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: const Color(0xFF40E0D0).withOpacity(0.3),
                    width: 1,
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Change Password',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white.withOpacity(0.95),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Current Password
                    TextFormField(
                      controller: currentPasswordController,
                      obscureText: obscureCurrentPassword,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        labelText: 'Current Password',
                        labelStyle:
                            TextStyle(color: Colors.white.withOpacity(0.7)),
                        filled: true,
                        fillColor: Colors.white.withOpacity(0.1),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            obscureCurrentPassword
                                ? Icons.visibility
                                : Icons.visibility_off,
                            color: Colors.white.withOpacity(0.6),
                          ),
                          onPressed: () {
                            setState(() {
                              obscureCurrentPassword = !obscureCurrentPassword;
                            });
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // New Password
                    TextFormField(
                      controller: newPasswordController,
                      obscureText: obscureNewPassword,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        labelText: 'New Password',
                        labelStyle:
                            TextStyle(color: Colors.white.withOpacity(0.7)),
                        filled: true,
                        fillColor: Colors.white.withOpacity(0.1),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            obscureNewPassword
                                ? Icons.visibility
                                : Icons.visibility_off,
                            color: Colors.white.withOpacity(0.6),
                          ),
                          onPressed: () {
                            setState(() {
                              obscureNewPassword = !obscureNewPassword;
                            });
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Confirm Password
                    TextFormField(
                      controller: confirmPasswordController,
                      obscureText: obscureConfirmPassword,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        labelText: 'Confirm New Password',
                        labelStyle:
                            TextStyle(color: Colors.white.withOpacity(0.7)),
                        filled: true,
                        fillColor: Colors.white.withOpacity(0.1),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            obscureConfirmPassword
                                ? Icons.visibility
                                : Icons.visibility_off,
                            color: Colors.white.withOpacity(0.6),
                          ),
                          onPressed: () {
                            setState(() {
                              obscureConfirmPassword = !obscureConfirmPassword;
                            });
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    Row(
                      children: [
                        Expanded(
                          child: TextButton(
                            onPressed: () => Navigator.of(context).pop(),
                            child: Text(
                              'Cancel',
                              style:
                                  TextStyle(color: Colors.white.withOpacity(0.7)),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              // Validate passwords
                              if (newPasswordController.text ==
                                  confirmPasswordController.text) {
                                Navigator.of(context).pop();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content:
                                        Text('Password changed successfully!'),
                                    backgroundColor: Color(0xFF40E0D0),
                                  ),
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Passwords do not match!'),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF40E0D0),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Text(
                              'Update',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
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
              Color(0xFF1a1a1a), // Dark at top
              Color(0xFF0d1b1e), // Darker teal
              Color(0xFF0a1416), // Very dark teal
              Color(0xFF000000), // Black at bottom
            ],
            stops: [0.0, 0.4, 0.7, 1.0],
          ),
        ),
        child: SafeArea(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: Column(
                children: [
                  // Header (removed global edit button)
                  _buildHeader(),

                  // Profile Content
                  Expanded(
                    child: SingleChildScrollView(
                      controller: _scrollController,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          // Profile Image Section
                          _buildProfileImageSection(),
                          const SizedBox(height: 24),

                          // Personal Information Section
                          _buildSectionCard(
                            title: 'Personal Information',
                            icon: Icons.person_outline,
                            isEditing: _isEditingPersonalInfo,
                            isLoading: _isLoadingPersonalInfo,
                            onEdit: () =>
                                setState(() => _isEditingPersonalInfo = true),
                            onSave: _savePersonalInfo,
                            onCancel: _cancelPersonalInfo,
                            formKey: _personalInfoFormKey,
                            children: [
                              _buildFormRow([
                                _buildTextFormField(
                                    'firstName',
                                    'First Name',
                                    Icons.person,
                                    _isEditingPersonalInfo),
                                _buildTextFormField(
                                    'lastName',
                                    'Last Name',
                                    Icons.person,
                                    _isEditingPersonalInfo),
                              ]),
                              _buildTextFormField('email', 'Email Address',
                                  Icons.email_outlined, _isEditingPersonalInfo),
                              _buildTextFormField(
                                  'phoneNumber',
                                  'Phone Number',
                                  Icons.phone_outlined,
                                  _isEditingPersonalInfo),
                              _buildFormRow([
                                _buildTextFormField(
                                  'dateOfBirth',
                                  'Date of Birth',
                                  Icons.calendar_today,
                                  _isEditingPersonalInfo,
                                  readOnly: true,
                                  onTap: () => _selectDate(
                                      _isEditingPersonalInfo), // Pass editing state
                                ),
                                _buildDropdownField(
                                    'Gender',
                                    _userData.gender,
                                    ['Male', 'Female', 'Other'],
                                    (value) => setState(
                                          () => _userData.gender = value!,
                                        ),
                                    _isEditingPersonalInfo),
                              ]),
                            ],
                          ),
                          const SizedBox(height: 16),

                          // Address Information Section
                          _buildSectionCard(
                            title: 'Address Information',
                            icon: Icons.location_on_outlined,
                            isEditing: _isEditingAddressInfo,
                            isLoading: _isLoadingAddressInfo,
                            onEdit: () =>
                                setState(() => _isEditingAddressInfo = true),
                            onSave: _saveAddressInfo,
                            onCancel: _cancelAddressInfo,
                            formKey: _addressInfoFormKey,
                            children: [
                              _buildTextFormField('address', 'Address',
                                  Icons.home_outlined, _isEditingAddressInfo,
                                  maxLines: 2),
                              _buildFormRow([
                                _buildTextFormField('city', 'City',
                                    Icons.location_city, _isEditingAddressInfo),
                                _buildTextFormField('state', 'State',
                                    Icons.map_outlined, _isEditingAddressInfo),
                              ]),
                              _buildFormRow([
                                _buildTextFormField(
                                    'pinCode',
                                    'Pin Code',
                                    Icons.local_post_office,
                                    _isEditingAddressInfo),
                                _buildTextFormField('country', 'Country',
                                    Icons.public, _isEditingAddressInfo),
                              ]),
                            ],
                          ),
                          const SizedBox(height: 16),

                          // Professional Information (remains read-only)
                          // _buildSectionCard(
                          //   title: 'Professional Information',
                          //   icon: Icons.work_outline,
                          //   isEditing: false, // Always read-only
                          //   children: [
                          //     _buildTextFormField('jobTitle', 'Job Title',
                          //         Icons.badge_outlined, false),
                          //     _buildTextFormField(
                          //         'company',
                          //         'Company',
                          //         Icons.business_outlined,
                          //         false),
                          //     _buildTextFormField('website', 'Website',
                          //         Icons.language_outlined, false),
                          //     _buildTextFormField('bio', 'Bio',
                          //         Icons.description_outlined, false,
                          //         maxLines: 3),
                          //   ],
                          // ),
                          //const SizedBox(height: 16),

                          // Security Section
                          _buildSectionCard(
                            title: 'Security & Privacy',
                            icon: Icons.security_outlined,
                            isEditing: false, // Not editable via these controls
                            children: [
                              _buildSecurityOption(
                                'Change Password',
                                'Update your account password',
                                Icons.lock_outline,
                                _showChangePasswordDialog,
                              ),
                              _buildSecurityOption(
                                'Two-Factor Authentication',
                                'Add an extra layer of security',
                                Icons.verified_user_outlined,
                                () =>
                                    _showComingSoonDialog('Two-Factor Authentication'),
                              ),
                              _buildSecurityOption(
                                'Login Activity',
                                'Review recent account activity',
                                Icons.history_outlined,
                                () => _showComingSoonDialog('Login Activity'),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          // Notification Preferences
                          _buildSectionCard(
                            title: 'Notification Preferences',
                            icon: Icons.notifications_outlined,
                            isEditing: false, // Not editable via these controls
                            children: [
                              _buildNotificationSwitch(
                                'Email Notifications',
                                'Receive updates via email',
                                _userData.emailNotifications,
                                (value) =>
                                    setState(() => _userData.emailNotifications = value),
                              ),
                              _buildNotificationSwitch(
                                'Push Notifications',
                                'Receive mobile notifications',
                                _userData.pushNotifications,
                                (value) =>
                                    setState(() => _userData.pushNotifications = value),
                              ),
                              _buildNotificationSwitch(
                                'SMS Notifications',
                                'Receive updates via SMS',
                                _userData.smsNotifications,
                                (value) =>
                                    setState(() => _userData.smsNotifications = value),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          // App Preferences
                          _buildSectionCard(
                            title: 'App Preferences',
                            icon: Icons.settings_outlined,
                            isEditing: false, // Not editable via these controls
                            children: [
                              _buildPreferenceOption(
                                'Language',
                                _userData.language,
                                Icons.language_outlined,
                                () => _showLanguageSelector(),
                              ),
                              _buildPreferenceOption(
                                'Time Zone',
                                _userData.timezone,
                                Icons.access_time_outlined,
                                () => _showTimezoneSelector(),
                              ),
                              _buildPreferenceOption(
                                'Data & Privacy',
                                'Manage your data preferences',
                                Icons.privacy_tip_outlined,
                                () => _showComingSoonDialog('Data & Privacy'),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          // Account Actions
                          _buildSectionCard(
                            title: 'Account Actions',
                            icon: Icons.account_circle_outlined,
                            isEditing: false, // Not editable via these controls
                            children: [
                              _buildAccountAction(
                                'Download My Data',
                                'Export your account information',
                                Icons.download_outlined,
                                () => _showComingSoonDialog('Data Export'),
                              ),
                              _buildAccountAction(
                                'Deactivate Account',
                                'Temporarily deactivate your account',
                                Icons.pause_circle_outline,
                                () => _showDeactivateDialog(),
                                isDestructive: true,
                              ),
                              _buildAccountAction(
                                'Delete Account',
                                'Permanently delete your account',
                                Icons.delete_outline,
                                () => _showDeleteAccountDialog(),
                                isDestructive: true,
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),

                          // Last Updated Info
                          _buildLastUpdatedInfo(),
                          const SizedBox(height: 32),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: InkWell(
              onTap: () => Navigator.pop(context),
              child: Icon(
                Icons.arrow_back,
                color: Colors.white.withOpacity(0.9),
                size: 24,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              'My Profile',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white.withOpacity(0.95),
              ),
            ),
          ),
          // Removed global edit/save/cancel buttons from header
        ],
      ),
    );
  }

  Widget _buildProfileImageSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF40E0D0).withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      const Color(0xFF40E0D0).withOpacity(0.3),
                      Colors.white.withOpacity(0.1),
                    ],
                  ),
                  border: Border.all(
                    color: const Color(0xFF40E0D0).withOpacity(0.5),
                    width: 3,
                  ),
                ),
                child: Icon(
                  Icons.person,
                  size: 60,
                  color: Colors.white.withOpacity(0.8),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFF40E0D0),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white.withOpacity(0.2),
                      width: 2,
                    ),
                  ),
                  child: InkWell(
                    // Allow image picker if either section is editing (can be refined)
                    onTap: () => _showImagePicker(),
                    child: const Icon(
                      Icons.camera_alt_outlined,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            _userData.fullName,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white.withOpacity(0.95),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            _userData.email,
            style: TextStyle(
              fontSize: 16,
              color: const Color(0xFF40E0D0).withOpacity(0.8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
    required bool isEditing,
    bool isLoading = false,
    VoidCallback? onEdit,
    VoidCallback? onSave,
    VoidCallback? onCancel,
    GlobalKey<FormState>? formKey,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withOpacity(0.1),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Form(
        key: formKey, // Apply form key here
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF40E0D0).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    icon,
                    color: const Color(0xFF40E0D0),
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white.withOpacity(0.95),
                    ),
                  ),
                ),
                if (!isEditing && onEdit != null)
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF40E0D0).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: InkWell(
                      onTap: onEdit,
                      child: Icon(
                        Icons.edit_outlined,
                        color: const Color(0xFF40E0D0),
                        size: 24,
                      ),
                    ),
                  ),
                if (isEditing) ...[
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: InkWell(
                      onTap: onCancel,
                      child: Icon(
                        Icons.close,
                        color: Colors.red.withOpacity(0.8),
                        size: 24,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: InkWell(
                      onTap: isLoading ? null : onSave,
                      child: isLoading
                          ? SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.green.withOpacity(0.8),
                                ),
                              ),
                            )
                          : Icon(
                              Icons.check,
                              color: Colors.green.withOpacity(0.8),
                              size: 24,
                            ),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildFormRow(List<Widget> children) {
    return Row(
      children: children.map((child) {
        final index = children.indexOf(child);
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              right: index < children.length - 1 ? 12 : 0,
            ),
            child: child,
          ),
        );
      }).toList(),
    );
  }

  Widget _buildTextFormField(
      String key, String label, IconData icon, bool isSectionCurrentlyEditing,
      {int maxLines = 1, bool readOnly = false, VoidCallback? onTap}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: _controllers[key],
        readOnly: !isSectionCurrentlyEditing || readOnly, // Use section editing state
        onTap: onTap,
        maxLines: maxLines,
        style: TextStyle(
          color: Colors.white
              .withOpacity(isSectionCurrentlyEditing ? 0.95 : 0.7),
        ),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(
            color: Colors.white.withOpacity(0.6),
          ),
          prefixIcon: Icon(
            icon,
            color: const Color(0xFF40E0D0).withOpacity(0.7),
            size: 20,
          ),
          filled: true,
          fillColor:
              Colors.white.withOpacity(isSectionCurrentlyEditing ? 0.1 : 0.05),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: Colors.white.withOpacity(0.1),
              width: 1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: const Color(0xFF40E0D0).withOpacity(0.5),
              width: 2,
            ),
          ),
        ),
        validator: (value) {
          if (isSectionCurrentlyEditing && (value == null || value.isEmpty)) {
            return 'This field is required';
          }
          if (isSectionCurrentlyEditing && key == 'email' && !value!.contains('@')) {
            return 'Please enter a valid email';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildDropdownField(
    String label,
    String value,
    List<String> options,
    Function(String?) onChanged,
    bool isSectionCurrentlyEditing, // New parameter
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: DropdownButtonFormField<String>(
        value: value,
        onChanged: isSectionCurrentlyEditing ? onChanged : null,
        style: TextStyle(
          color: Colors.white
              .withOpacity(isSectionCurrentlyEditing ? 0.95 : 0.7),
        ),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(
            color: Colors.white.withOpacity(0.6),
          ),
          prefixIcon: Icon(
            Icons.person_outline,
            color: const Color(0xFF40E0D0).withOpacity(0.7),
            size: 20,
          ),
          filled: true,
          fillColor:
              Colors.white.withOpacity(isSectionCurrentlyEditing ? 0.1 : 0.05),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: Colors.white.withOpacity(0.1),
              width: 1,
            ),
          ),
        ),
        dropdownColor: const Color(0xFF1a1a1a),
        items: options.map((String option) {
          return DropdownMenuItem<String>(
            value: option,
            child: Text(
              option,
              style: const TextStyle(color: Colors.white),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSecurityOption(
    String title,
    String subtitle,
    IconData icon,
    VoidCallback onTap,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.white.withOpacity(0.1),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.orange.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    icon,
                    color: Colors.orange.withOpacity(0.8),
                    size: 20,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white.withOpacity(0.6),
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: Colors.white.withOpacity(0.5),
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationSwitch(
    String title,
    String subtitle,
    bool value,
    Function(bool) onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Colors.white.withOpacity(0.1),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ),
            Switch(
              value: value,
              onChanged: onChanged,
              activeColor: const Color(0xFF40E0D0),
              activeTrackColor: const Color(0xFF40E0D0).withOpacity(0.3),
              inactiveThumbColor: Colors.white.withOpacity(0.6),
              inactiveTrackColor: Colors.white.withOpacity(0.1),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPreferenceOption(
    String title,
    String value,
    IconData icon,
    VoidCallback onTap,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.white.withOpacity(0.1),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF7BA05B).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    icon,
                    color: const Color(0xFF7BA05B),
                    size: 20,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        value,
                        style: TextStyle(
                          fontSize: 14,
                          color: const Color(0xFF40E0D0).withOpacity(0.8),
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: Colors.white.withOpacity(0.5),
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAccountAction(
    String title,
    String subtitle,
    IconData icon,
    VoidCallback onTap, {
    bool isDestructive = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isDestructive
                    ? Colors.red.withOpacity(0.3)
                    : Colors.white.withOpacity(0.1),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isDestructive
                        ? Colors.red.withOpacity(0.2)
                        : Colors.blue.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    icon,
                    color: isDestructive
                        ? Colors.red.withOpacity(0.8)
                        : Colors.blue.withOpacity(0.8),
                    size: 20,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: isDestructive
                              ? Colors.red.withOpacity(0.9)
                              : Colors.white.withOpacity(0.9),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white.withOpacity(0.6),
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: Colors.white.withOpacity(0.5),
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLastUpdatedInfo() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            Icons.info_outline,
            color: Colors.white.withOpacity(0.5),
            size: 16,
          ),
          const SizedBox(width: 8),
          Text(
            'Last updated: ${_formatDateTime(_userData.lastUpdated)}',
            style: TextStyle(
              fontSize: 12,
              color: Colors.white.withOpacity(0.5),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.day}/${dateTime.month}/${dateTime.year} at ${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  Future<void> _selectDate(bool isSectionCurrentlyEditing) async {
    if (!isSectionCurrentlyEditing) return;

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(1992, 1, 15),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: Color(0xFF40E0D0),
              surface: Color(0xFF1a1a1a),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _controllers['dateOfBirth']!.text =
            '${picked.day}/${picked.month}/${picked.year}';
      });
    }
  }

  void _showImagePicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF1a1a1a),
                Color(0xFF0d1b1e),
              ],
            ),
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(20),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Change Profile Picture',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white.withOpacity(0.95),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildImagePickerOption(
                    'Camera',
                    Icons.camera_alt_outlined,
                    () {
                      Navigator.of(context).pop();
                      _showComingSoonDialog('Camera');
                    },
                  ),
                  _buildImagePickerOption(
                    'Gallery',
                    Icons.photo_library_outlined,
                    () {
                      Navigator.of(context).pop();
                      _showComingSoonDialog('Gallery');
                    },
                  ),
                  _buildImagePickerOption(
                    'Remove',
                    Icons.delete_outline,
                    () {
                      Navigator.of(context).pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Profile picture removed'),
                          backgroundColor: Color(0xFF40E0D0),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildImagePickerOption(String title, IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: const Color(0xFF40E0D0),
              size: 32,
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                color: Colors.white.withOpacity(0.9),
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showLanguageSelector() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        final languages = ['English', 'Hindi', 'Bengali', 'Spanish', 'French', 'German'];
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF1a1a1a),
                  Color(0xFF0d1b1e),
                ],
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: const Color(0xFF40E0D0).withOpacity(0.3),
                width: 1,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Select Language',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white.withOpacity(0.95),
                  ),
                ),
                const SizedBox(height: 20),
                ...languages.map((language) => ListTile(
                  title: Text(
                    language,
                    style: TextStyle(color: Colors.white.withOpacity(0.8)),
                  ),
                  leading: Radio<String>(
                    value: language,
                    groupValue: _userData.language,
                    onChanged: (value) {
                      setState(() {
                        _userData.language = value!;
                      });
                      Navigator.of(context).pop();
                    },
                    activeColor: const Color(0xFF40E0D0),
                  ),
                )),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showTimezoneSelector() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        final timezones = [
          'Asia/Kolkata',
          'America/New_York',
          'Europe/London',
          'Asia/Tokyo',
          'Australia/Sydney',
        ];
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF1a1a1a),
                  Color(0xFF0d1b1e),
                ],
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: const Color(0xFF40E0D0).withOpacity(0.3),
                width: 1,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Select Timezone',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white.withOpacity(0.95),
                  ),
                ),
                const SizedBox(height: 20),
                ...timezones.map((timezone) => ListTile(
                  title: Text(
                    timezone,
                    style: TextStyle(color: Colors.white.withOpacity(0.8)),
                  ),
                  leading: Radio<String>(
                    value: timezone,
                    groupValue: _userData.timezone,
                    onChanged: (value) {
                      setState(() {
                        _userData.timezone = value!;
                      });
                      Navigator.of(context).pop();
                    },
                    activeColor: const Color(0xFF40E0D0),
                  ),
                )),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showComingSoonDialog(String feature) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1a1a1a),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(
              color: const Color(0xFF40E0D0).withOpacity(0.3),
              width: 1,
            ),
          ),
          title: Text(
            'Coming Soon',
            style: TextStyle(
              color: Colors.white.withOpacity(0.95),
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Text(
            '$feature feature will be available soon!',
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
            ),
          ),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF40E0D0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'OK',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showDeactivateDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1a1a1a),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(
              color: Colors.orange.withOpacity(0.3),
              width: 1,
            ),
          ),
          title: Text(
            'Deactivate Account',
            style: TextStyle(
              color: Colors.orange.withOpacity(0.95),
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Text(
            'Are you sure you want to temporarily deactivate your account? You can reactivate it anytime by logging in.',
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Cancel',
                style: TextStyle(color: Colors.white.withOpacity(0.7)),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Account deactivated successfully'),
                    backgroundColor: Colors.orange,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Deactivate',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showDeleteAccountDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1a1a1a),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(
              color: Colors.red.withOpacity(0.3),
              width: 1,
            ),
          ),
          title: Text(
            'Delete Account',
            style: TextStyle(
              color: Colors.red.withOpacity(0.95),
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Are you sure you want to permanently delete your account?',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'This action cannot be undone and will:',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '• Delete all your personal data'
                '• Cancel all active subscriptions'
                '• Remove your profile permanently',
                style: TextStyle(
                  color: Colors.red.withOpacity(0.8),
                  fontSize: 14,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Cancel',
                style: TextStyle(color: Colors.white.withOpacity(0.7)),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                _showComingSoonDialog('Account Deletion');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Delete Forever',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }
}
