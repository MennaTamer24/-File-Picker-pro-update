import 'package:file_picker_pro/file_data.dart';
import 'package:file_picker_pro/file_picker_controller.dart';
import 'package:flutter/material.dart';

final double _vert = 30;
final double _imageSize = 40;
final double _gap = 10;
final String _imgFileSelectionCamera = "assets/img_selection_camera.png";
final String _imgFileSelectionGallery = "assets/img_selection_gallery.png";
final String _imgFileSelectionDocument = "assets/img_selection_document.png";
final String _imgFileSelectionDelete = "assets/img_selection_delete.png";
final String _imgFileSelectionView = "assets/img_selection_view.png";
final String _imgFileSelectionMC = "assets/img_selection_mc.png";

class DefaultBottomSheet extends StatelessWidget {
  final FilePickerController controller;
  final FileData fileData;
  final bool camera;
  final bool gallery;
  final bool document;
  final bool otherDevice;
  final bool view;
  final bool delete;
  final int? maxFileSizeInMb;
  final VoidCallback? onOtherDeviceSelected;

  const DefaultBottomSheet({
    super.key,
    required this.controller,
    required this.fileData,
    required this.camera,
    required this.gallery,
    required this.document,
    required this.otherDevice,
    required this.view,
    required this.delete,
    this.maxFileSizeInMb,
    this.onOtherDeviceSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Visibility(
                    visible: (view && fileData.hasFile),
                    child: GestureDetector(
                      onTap: controller.viewFile,
                      child: Column(
                        children: [
                          assetImage(
                            _imgFileSelectionView,
                            width: _imageSize,
                            height: _imageSize,
                          ),
                          SizedBox(height: _gap),
                          const Text("View"),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: _vert),
                  Visibility(
                    visible: camera,
                    child: GestureDetector(
                      onTap: controller.pickCamera,
                      child: Column(
                        children: [
                          assetImage(
                            _imgFileSelectionCamera,
                            width: _imageSize,
                            height: _imageSize,
                          ),
                          SizedBox(height: _gap),
                          const Text("Camera"),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Visibility(
                    visible: (delete && fileData.hasFile),
                    child: GestureDetector(
                      onTap: controller.deleteFile,
                      child: Column(
                        children: [
                          assetImage(
                            _imgFileSelectionDelete,
                            width: _imageSize,
                            height: _imageSize,
                          ),
                          SizedBox(height: _gap),
                          const Text("Delete"),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: _vert),
                  Visibility(
                    visible: gallery,
                    child: GestureDetector(
                      onTap: controller.pickGallery,
                      child: Column(
                        children: [
                          assetImage(
                            _imgFileSelectionGallery,
                            width: _imageSize,
                            height: _imageSize,
                          ),
                          SizedBox(height: _gap),
                          const Text("Gallery"),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  SizedBox(height: _vert),
                  Visibility(
                    visible: otherDevice,
                    child: GestureDetector(
                      onTap: () {
                        onOtherDeviceSelected?.call();
                        Navigator.pop(context);
                      },
                      child: Column(
                        children: [
                          assetImage(
                            _imgFileSelectionMC,
                            width: _imageSize,
                            height: _imageSize,
                          ),
                          SizedBox(height: _gap),
                          const Text("Other Device"),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: _vert),
                  Visibility(
                    visible: document,
                    child: GestureDetector(
                      onTap: controller.pickDocument,
                      child: Column(
                        children: [
                          assetImage(
                            _imgFileSelectionDocument,
                            width: _imageSize,
                            height: _imageSize,
                          ),
                          SizedBox(height: _gap),
                          const Text("File"),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: _vert),
          Visibility(
            visible: (maxFileSizeInMb != null),
            child: Text(
              "* File must be less than $maxFileSizeInMb MB",
              style: const TextStyle(fontSize: 10, color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}

Widget assetImage(String path, {double? width, double? height}) {
  return Image.asset(
    path,
    width: width,
    height: height,
    package: 'file_picker_pro',
  );
}
