import 'package:firebase_auth/firebase_auth.dart';


import 'package:store_app_clean_arch/features/profile/presentation/manager/profile_image_picker.dart';
import 'package:store_app_clean_arch/features/profile/data/services/cloudinary_service.dart';

class ProfileImageManager {
  final ProfileImagePicker _imagePicker = ProfileImagePicker();
  final CloudinaryService _cloudinaryService = CloudinaryService();
  

  Future<String?> changeProfileImage() async {
    try {
      // 1. Pick image from gallery
      final image = await _imagePicker.pickImage();

      if (image == null) return null;

      // 2. Get current Firebase user
      final user = FirebaseAuth.instance.currentUser;

      if (user == null) {
        throw Exception('User is not logged in');
      }

      // 3. Upload image to Cloudinary
      final imageUrl =
          await _cloudinaryService.uploadProfileImage(image);

      // 4. Update Firebase user photo URL
      await user.updatePhotoURL(imageUrl);
      await user.reload();

      return imageUrl;
    } catch (e) {
      rethrow;
    }
  }
}