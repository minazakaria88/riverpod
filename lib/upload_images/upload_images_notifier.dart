import 'dart:io';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:osolutions_riverpod/core/api/api_helper.dart';
import 'package:osolutions_riverpod/upload_images/upload_images_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'upload_images_notifier.g.dart';

@riverpod
class UploadImagesNotifier extends _$UploadImagesNotifier {
  @override
  Future<UploadImagesState> build() async {
    return UploadImagesState();
  }

  Future<XFile?> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.camera);
    return image;
  }

  void pickFirstImage()async
  {
    final image= await pickImage();
    if(image !=null)
      {
        state=AsyncData(state.value!.copyWith(firstImage: image.path));
      }
  }

  void pickSecondImage()async
  {
    final image= await pickImage();
    if(image !=null)
      {
        state=AsyncData(state.value!.copyWith(secondImage: image.path));
      }
  }

  void pickThirdImage()async
  {
    final image= await pickImage();
    if(image !=null)
      {
        state=AsyncData(state.value!.copyWith(thirdImage: image.path));
      }
  }

  Future<void> uploadImages() async {
    // Check if all images are selected
    if (!state.value!.isComplete) {
      state = AsyncData(
        state.value!.copyWith(
          uploadStatus: UploadStatus.error,
          errorMessage: 'Please select all three images',
        ),
      );
      return;
    }

    // Set uploading status
    state = AsyncData(
      state.value!.copyWith(
        uploadStatus: UploadStatus.uploading,
        errorMessage: null,
      ),
    );

    try {
      // Get API helper from provider
      final apiHelper = ref.read(apiHelperProvider);

      // Create FormData for multipart upload
      FormData formData = FormData.fromMap({
        'first_image': await MultipartFile.fromFile(
          state.value!.firstImage!,
          filename: state.value!.firstImage!.split('/').last,
        ),
        'second_image': await MultipartFile.fromFile(
          state.value!.secondImage!,
          filename: state.value!.secondImage!.split('/').last,
        ),
        'third_image': await MultipartFile.fromFile(
          state.value!.thirdImage!,
          filename: state.value!.thirdImage!.split('/').last,
        ),
      });

      // Make the API call - replace '/upload' with your actual endpoint
      final response = await apiHelper.postData(
        url: '/upload', // Replace with your actual endpoint
        data: formData,
      );

      // Handle successful upload
      if (response.statusCode == 200 || response.statusCode == 201) {
        state = AsyncData(
          state.value!.copyWith(
            uploadStatus: UploadStatus.success,
            errorMessage: null,
          ),
        );
      } else {
        state = AsyncData(
          state.value!.copyWith(
            uploadStatus: UploadStatus.error,
            errorMessage: 'Upload failed: ${response.statusMessage}',
          ),
        );
      }
    } catch (e) {
      // Handle errors
      state = AsyncData(
        state.value!.copyWith(
          uploadStatus: UploadStatus.error,
          errorMessage: 'Upload failed: $e',
        ),
      );
    }
  }

}
