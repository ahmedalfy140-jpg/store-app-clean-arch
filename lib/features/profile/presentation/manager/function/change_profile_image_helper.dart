import 'package:flutter/material.dart';
import 'package:store_app_clean_arch/features/profile/presentation/manager/function/profile_image_manager.dart';


class ChangeProfileImageHelper {
  final ProfileImageManager _profileImageManager =
      ProfileImageManager();

  Future<void> changeProfileImage({
    required BuildContext context,
    required VoidCallback onStart,
    required Function(String?) onSuccess,
    required VoidCallback onFinish,
  }) async {
    onStart();

    try {
      final imageUrl =
          await _profileImageManager.changeProfileImage();

      if (imageUrl == null) {
        onFinish();
        return;
      }

      onSuccess(imageUrl);
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to upload image: $e'),
        ),
      );
    } finally {
      onFinish();
    }
  }
}