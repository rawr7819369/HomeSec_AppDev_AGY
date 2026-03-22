import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../constants/mock_data.dart';
import '../../utils/router.dart';
import '../../widgets/admin/face_list_tile.dart';

/// Registered Faces — grid of face cards with avatar, name, status badge, edit.
/// Matches Figma: 3-column grid, white cards, Active/Inactive badges, + FAB.
class RegisteredFacesScreen extends StatelessWidget {
  const RegisteredFacesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Registered Faces', style: AppTextStyles.h2),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.72,
                ),
                itemCount: MockData.mockFaces.length,
                itemBuilder: (context, index) {
                  final face = MockData.mockFaces[index];
                  return FaceListTile(
                    name: face['name'] as String,
                    avatarUrl: face['avatarUrl'] as String,
                    role: face['role'] as String,
                    isActive: face['role'] == 'Admin',
                    onEditTap: () {
                      Navigator.pushNamed(context, AppRouter.faceRegistrationForm);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, AppRouter.faceRegistration),
        backgroundColor: AppColors.primaryDark,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
