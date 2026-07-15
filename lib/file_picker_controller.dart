import 'package:file_picker_pro/file_data.dart';
import 'package:file_picker_pro/files.dart';
import 'package:flutter/material.dart';

class FilePickerController {
  final BuildContext context;
  final FileData fileData;
  final Function(FileData) onSelected;
  final Function(String, int)? onCancel;
  final Function(FileData)? onDeleted;
  final Function(FileData)? onView;
  final bool crop;
  final int? maxFileSizeInMb;
  final bool cropOnlySquare;
  final String cropperToolbarTitle;
  final Color cropperToolbarColor;
  final Color cropperToolbarWidgetsColor;
  final List<String>? allowedExtensions;

  FilePickerController({
    required this.context,
    required this.fileData,
    required this.onSelected,
    this.onCancel,
    this.onDeleted,
    this.onView,
    required this.crop,
    this.maxFileSizeInMb,
    required this.cropOnlySquare,
    required this.cropperToolbarTitle,
    required this.cropperToolbarColor,
    required this.cropperToolbarWidgetsColor,
    this.allowedExtensions,
  });

  Future<void> pickCamera() async {
    await Files.filePickerOptions(
      context: context,
      fileData: fileData,
      fileMode: FileMode.camera,
      crop: crop,
      maxFileSizeInMB: maxFileSizeInMb,
      cropOnlySquare: cropOnlySquare,
      cropperToolbarTitle: cropperToolbarTitle,
      cropperToolbarColor: cropperToolbarColor,
      cropperToolbarWidgetsColor: cropperToolbarWidgetsColor,
      onSelected: onSelected,
      onCancel: onCancel,
    );
  }

  Future<void> pickGallery() async {
    await Files.filePickerOptions(
      context: context,
      fileData: fileData,
      fileMode: FileMode.gallery,
      crop: crop,
      maxFileSizeInMB: maxFileSizeInMb,
      cropOnlySquare: cropOnlySquare,
      cropperToolbarTitle: cropperToolbarTitle,
      cropperToolbarColor: cropperToolbarColor,
      cropperToolbarWidgetsColor: cropperToolbarWidgetsColor,
      onSelected: onSelected,
      onCancel: onCancel,
    );
  }

  Future<void> pickDocument() async {
    await Files.filePickerOptions(
      context: context,
      fileData: fileData,
      fileMode: FileMode.file,
      maxFileSizeInMB: maxFileSizeInMb,
      onSelected: onSelected,
      onCancel: onCancel,
      allowedExtensions: allowedExtensions,
    );
  }

  Future<void> deleteFile() async {
    await Files.deleteFile(
      fileData: fileData,
      onDeleted: (updatedFileData) {
        onDeleted?.call(updatedFileData);
      },
    );
  }

  void viewFile() {
    if (onView != null) {
      onView!(fileData);
    } else {
      Files.viewFile(fileData: fileData);
    }
  }
}
