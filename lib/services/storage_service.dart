import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';

/// Firebase Storage service for uploading files
class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  /// Upload profile image and return the download URL
  Future<String?> uploadProfileImage(String userId, File imageFile) async {
    try {
      // Create a unique filename
      final fileName = 'profile_$userId.jpg';
      final ref = _storage.ref().child('profile_images').child(fileName);

      // Upload the file
      final uploadTask = await ref.putFile(
        imageFile,
        SettableMetadata(contentType: 'image/jpeg'),
      );

      // Get download URL
      if (uploadTask.state == TaskState.success) {
        final downloadUrl = await ref.getDownloadURL();
        return downloadUrl;
      }
      return null;
    } catch (e) {
      print('Error uploading profile image: $e');
      return null;
    }
  }

  /// Delete profile image
  Future<bool> deleteProfileImage(String userId) async {
    try {
      final fileName = 'profile_$userId.jpg';
      final ref = _storage.ref().child('profile_images').child(fileName);
      await ref.delete();
      return true;
    } catch (e) {
      print('Error deleting profile image: $e');
      return false;
    }
  }
}
