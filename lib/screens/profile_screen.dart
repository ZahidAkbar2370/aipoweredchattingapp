import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../widgets/common_topbar.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final TextEditingController nameController =
      TextEditingController(text: "Muhammad Zahid");

  final TextEditingController emailController =
      TextEditingController(text: "zahid@example.com");

  final TextEditingController addressController =
      TextEditingController(text: "Layyah, Pakistan");

  final TextEditingController mobileController =
      TextEditingController(text: "+92 3001234567");

  final TextEditingController facebookController =
      TextEditingController();

  final TextEditingController instagramController =
      TextEditingController();

  final TextEditingController twitterController =
      TextEditingController();

  final TextEditingController linkedinController =
      TextEditingController();

  final TextEditingController youtubeController =
      TextEditingController();

  final TextEditingController tiktokController =
      TextEditingController();

  final TextEditingController threadsController =
      TextEditingController();

  final TextEditingController snapchatController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey.shade100,

        appBar: CommonTopBar(
          title: "Profile",
          showBack: true,

          onBack: () {
            Navigator.pop(context);
          },
        ),

        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [
              const SizedBox(height: 10),

              /// PROFILE IMAGE
              Stack(
                children: [
                  const CircleAvatar(
                    radius: 65,
                    backgroundImage: AssetImage(
                      "assets/user.png",
                    ),
                  ),

                  Positioned(
                    bottom: 0,
                    right: 0,

                    child: Container(
                      padding: const EdgeInsets.all(8),

                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),

                      child: const Icon(
                        Icons.camera_alt,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              /// NAME
              buildInputField(
                controller: nameController,
                label: "Full Name",
                icon: Icons.person,
              ),

              const SizedBox(height: 18),

              /// EMAIL
              buildInputField(
                controller: emailController,
                label: "Email Address",
                icon: Icons.email,
              ),

              const SizedBox(height: 18),

              /// ADDRESS
              buildInputField(
                controller: addressController,
                label: "Address",
                icon: Icons.location_on,
              ),

              const SizedBox(height: 18),

              /// MOBILE (NOT EDITABLE)
              buildInputField(
                controller: mobileController,
                label: "Mobile Number",
                icon: Icons.phone,
                enabled: false,
              ),

              const SizedBox(height: 30),



              /// SOCIAL MEDIA TITLE
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Social Media",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// FACEBOOK
              buildInputField(
                controller: facebookController,
                label: "Facebook",
                icon: Icons.facebook,
              ),

              const SizedBox(height: 18),

              /// INSTAGRAM
              buildInputField(
                controller: instagramController,
                label: "Instagram",
                icon: Icons.camera_alt,
              ),

              const SizedBox(height: 18),

              /// TWITTER
              buildInputField(
                controller: twitterController,
                label: "Twitter / X",
                icon: Icons.alternate_email,
              ),

              const SizedBox(height: 18),

              /// LINKEDIN
              buildInputField(
                controller: linkedinController,
                label: "LinkedIn",
                icon: Icons.work,
              ),

              const SizedBox(height: 18),

              /// YOUTUBE
              buildInputField(
                controller: youtubeController,
                label: "YouTube",
                icon: Icons.play_circle_fill,
              ),

              const SizedBox(height: 18),

              /// TIKTOK
              buildInputField(
                controller: tiktokController,
                label: "TikTok",
                icon: Icons.tiktok,
              ),

              const SizedBox(height: 18),

              /// threads
              buildInputField(
                controller: threadsController,
                label: "Threads",
                icon: Icons.alternate_email,
              ),

              const SizedBox(height: 18),

              /// snapchat
              buildInputField(
                controller: snapchatController,
                label: "Snapchat",
                icon: Icons.camera_alt,
              ),

              const SizedBox(height: 35),

              /// SAVE BUTTON
              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    elevation: 0,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),

                  onPressed: () {},

                  child: const Text(
                    "Update Profile",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildInputField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool enabled = true,
  }) {
    return TextField(
      controller: controller,
      enabled: enabled,

      decoration: InputDecoration(
        labelText: label,

        prefixIcon: Icon(
          icon,
          color: AppColors.primary,
        ),

        filled: true,
        fillColor: Colors.white,

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 18,
        ),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),

          borderSide: BorderSide(
            color: AppColors.primary,
            width: 2,
          ),
        ),
      ),
    );
  }
}