import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../providers/face_provider.dart';
import '../../utils/router.dart';
import '../../widgets/admin/face_list_tile.dart';
import '../../widgets/common/shimmer_list_tile.dart';
import '../../widgets/common/empty_state_widget.dart';

/// Registered Faces — real-time grid from FaceProvider.
/// Shows loading shimmer, empty state, and delete functionality.
class RegisteredFacesScreen extends StatelessWidget {
  const RegisteredFacesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final faceProv = context.watch<FaceProvider>();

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
              child: faceProv.isLoading
                  ? GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 0.72,
                      ),
                      itemCount: 6,
                      itemBuilder: (_, __) => const ShimmerListTile(),
                    )
                  : faceProv.faces.isEmpty
                      ? const EmptyStateWidget(
                          icon: Icons.people_outline,
                          title: 'No faces registered',
                          subtitle:
                              'Tap + to register a new face for recognition.',
                        )
                      : GridView.builder(
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            childAspectRatio: 0.72,
                          ),
                          itemCount: faceProv.faces.length,
                          itemBuilder: (context, index) {
                            final face = faceProv.faces[index];
                            return FaceListTile(
                              name: face.name,
                              avatarUrl: face.imageUrl ?? '',
                              role: face.role,
                              isActive: face.role == 'Admin',
                              onEditTap: () {
                                Navigator.pushNamed(
                                    context, AppRouter.faceRegistrationForm);
                              },
                            );
                          },
                        ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () =>
            Navigator.pushNamed(context, AppRouter.faceRegistration),
        backgroundColor: AppColors.primaryDark,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
