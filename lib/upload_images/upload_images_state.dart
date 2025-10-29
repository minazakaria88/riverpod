

import 'package:equatable/equatable.dart';

enum UploadStatus { idle, uploading, success, error }

class UploadImagesState extends Equatable {
  final String ? firstImage;
  final String ? secondImage;
  final String ? thirdImage;
  final UploadStatus uploadStatus;
  final String? errorMessage;


  const UploadImagesState({
    this.firstImage,
    this.secondImage,
    this.thirdImage,
    this.uploadStatus = UploadStatus.idle,
    this.errorMessage,
  });


  UploadImagesState copyWith({
    String ? firstImage,
    String ? secondImage,
    String ? thirdImage,
    UploadStatus? uploadStatus,
    String? errorMessage,
  }) {
    return UploadImagesState(
      firstImage: firstImage ?? this.firstImage,
      secondImage: secondImage ?? this.secondImage,
      thirdImage: thirdImage ?? this.thirdImage,
      uploadStatus: uploadStatus ?? this.uploadStatus,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }


  bool get isComplete => firstImage != null && secondImage != null && thirdImage != null;



  @override
  List<Object?> get props => [
    firstImage,
    secondImage,
    thirdImage,
    uploadStatus,
    errorMessage,
  ];

}