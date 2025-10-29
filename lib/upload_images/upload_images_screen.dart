

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:osolutions_riverpod/upload_images/upload_images_notifier.dart';
import 'package:osolutions_riverpod/upload_images/upload_images_state.dart';

class UploadImagesScreen extends ConsumerWidget {
  const UploadImagesScreen({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final state = ref.watch(uploadImagesProvider);
    final notifier = ref.read(uploadImagesProvider.notifier);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Upload Images'),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if(state.value?.firstImage !=null)Image.file(File(state.value!.firstImage!)),
              ElevatedButton(
                child: const Text('Upload First Image'),
                onPressed: () {
                  notifier.pickFirstImage();
                },
              ),
              if(state.value?.secondImage !=null)Image.file(File(state.value!.secondImage!)),
              ElevatedButton(
                child: const Text('Upload Second Image'),
                onPressed: () {
                  notifier.pickSecondImage();
                },
              ),
              if(state.value?.thirdImage !=null)Image.file(File(state.value!.thirdImage!)),
              ElevatedButton(
                child: const Text('Upload Third Image'),
                onPressed: () {
                  notifier.pickThirdImage();
                },
              ),
              const SizedBox(height: 30),
              
              // Upload Status Indicator
              if (state.value?.uploadStatus == UploadStatus.uploading)
                const CircularProgressIndicator()
              else if (state.value?.uploadStatus == UploadStatus.success)
                const Column(
                  children: [
                    Icon(Icons.check_circle, color: Colors.green, size: 50),
                    SizedBox(height: 10),
                    Text('Images uploaded successfully!', 
                      style: TextStyle(color: Colors.green, fontSize: 16)),
                  ],
                )
              else if (state.value?.uploadStatus == UploadStatus.error)
                Column(
                  children: [
                    const Icon(Icons.error, color: Colors.red, size: 50),
                    const SizedBox(height: 10),
                    Text(
                      state.value?.errorMessage ?? 'Upload failed',
                      style: const TextStyle(color: Colors.red, fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              
              const SizedBox(height: 20),
              
              // Upload Button
              ElevatedButton.icon(
                icon: const Icon(Icons.cloud_upload),
                label: const Text('Upload All Images to Server'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                onPressed: state.value?.isComplete == true && 
                          state.value?.uploadStatus != UploadStatus.uploading
                    ? () async {
                        await notifier.uploadImages();
                      }
                    : null,
              ),
            ],
          ),
        ),
      ),

    );
  }
}

