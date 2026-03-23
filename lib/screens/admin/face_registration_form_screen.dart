import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_text_styles.dart';
import '../../widgets/common/app_text_field.dart';
import '../../widgets/common/app_button.dart';
import '../../providers/auth_provider.dart';
import '../../providers/face_provider.dart';

/// Face Registration Form — Name, Relation dropdown, Access Level dropdown, Save.
/// Saves face to Firestore via FaceProvider.
class FaceRegistrationFormScreen extends StatefulWidget {
  const FaceRegistrationFormScreen({super.key});

  @override
  State<FaceRegistrationFormScreen> createState() =>
      _FaceRegistrationFormScreenState();
}

class _FaceRegistrationFormScreenState
    extends State<FaceRegistrationFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  String? _selectedRelation;
  String? _selectedAccessLevel;
  bool _isLoading = false;

  final _relations = ['Family', 'Friend', 'Colleague', 'Guest', 'Other'];
  final _accessLevels = ['Full Access', 'Limited Access', 'View Only'];

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  Future<void> _handleSave() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    try {
      final uid = context.read<AuthProvider>().currentUser?.uid ?? '';
      await context.read<FaceProvider>().registerFace(
            uid: uid,
            name: _nameCtrl.text.trim(),
            relation: _selectedRelation ?? 'Other',
            accessLevel: _selectedAccessLevel ?? 'View Only',
          );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Face registered successfully!'),
          backgroundColor: AppColors.success,
        ),
      );
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'),
          backgroundColor: AppColors.danger,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        title: const Text('Face Registration'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Face Registration Form', style: AppTextStyles.h3),
            const SizedBox(height: 16),

            // ── Form Card ──────────────────────────────
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.cardLight,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Name
                    AppTextField(
                      label: 'Name',
                      controller: _nameCtrl,
                      hintText: 'Enter name',
                      validator: (v) =>
                          v == null || v.isEmpty ? 'Name required' : null,
                    ),
                    const SizedBox(height: 20),

                    // Relation dropdown
                    Text('Relation',
                        style: AppTextStyles.body1
                            .copyWith(fontWeight: FontWeight.w500)),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: _selectedRelation,
                      hint: const Text('Select relation'),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: AppColors.backgroundInput,
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      items: _relations
                          .map((r) => DropdownMenuItem(
                                value: r,
                                child: Text(r),
                              ))
                          .toList(),
                      onChanged: (v) =>
                          setState(() => _selectedRelation = v),
                    ),
                    const SizedBox(height: 20),

                    // Access Level dropdown
                    Text('Access Level',
                        style: AppTextStyles.body1
                            .copyWith(fontWeight: FontWeight.w500)),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: _selectedAccessLevel,
                      hint: const Text('Select access level'),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: AppColors.backgroundInput,
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      items: _accessLevels
                          .map((l) => DropdownMenuItem(
                                value: l,
                                child: Text(l),
                              ))
                          .toList(),
                      onChanged: (v) =>
                          setState(() => _selectedAccessLevel = v),
                    ),
                    const SizedBox(height: 28),

                    // Save button
                    AppButton(
                      label: 'Save',
                      onPressed: _isLoading ? null : _handleSave,
                      isLoading: _isLoading,
                      isFullWidth: true,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
