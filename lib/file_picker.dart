import 'package:file_picker_pro/default_bottom_sheet.dart';
import 'package:file_picker_pro/file_data.dart';
import 'package:file_picker_pro/file_picker_controller.dart';
import 'package:file_picker_pro/files.dart';
import 'package:flutter/material.dart';

/// pre-define file picker widget
class FilePicker extends StatefulWidget {
  final BuildContext context;
  final FileData fileData;
  final Function(FileData fileData) onSelected;
  final Function(FileData fileData)? onOtherDeviceSelected;
  final Function(String message, int messageCode)? onCancel;
  final Function(FileData fileData)? onDeleted;
  final Function(FileData fileData)? onView;
  final bool camera;
  final bool gallery;
  final bool document;
  final bool otherDevice;
  final bool view;
  final bool delete;
  final bool crop;
  final int? maxFileSizeInMb;
  final bool cropOnlySquare;
  final String cropperToolbarTitle;
  final Color cropperToolbarColor;
  final Color cropperToolbarWidgetsColor;
  final List<String>? allowedExtensions;
  final double? width;
  final double? height;

  /// Default View
  final Widget? child;

  /// Custom View
  final Widget Function(
    BuildContext context,
    FileData fileData,
    VoidCallback openPicker,
  )?
  viewBuilder;

  /// Custom Bottom Sheet
  final Widget Function(
    BuildContext context,
    FileData fileData,
    FilePickerController controller,
  )?
  customBottomSheetBuilder;

  const FilePicker({
    super.key,
    required this.context,
    required this.fileData,
    required this.onSelected,
    this.onOtherDeviceSelected,
    this.onCancel,
    this.onDeleted,
    this.onView,
    this.camera = true,
    this.gallery = true,
    this.document = true,
    this.otherDevice = false,
    this.view = true,
    this.delete = true,
    this.crop = true,
    this.maxFileSizeInMb,
    this.cropOnlySquare = false,
    this.cropperToolbarTitle = Files.cropperToolbarTitle,
    this.cropperToolbarColor = Files.cropperToolbarColor,
    this.cropperToolbarWidgetsColor = Files.cropperToolbarWidgetsColor,
    this.allowedExtensions,
    this.width,
    this.height,
    this.child,
    this.viewBuilder,
    this.customBottomSheetBuilder,
  });

  @override
  State<FilePicker> createState() => _FilePickerState();
}

class _FilePickerState extends State<FilePicker> {
  final String _imgAttachment = "assets/img_attachment.png";
  final String _imgAttachmentAttached = "assets/img_attachment_attached.png";

  void _showPicker() {
    final fileData = FileData.clone(widget.fileData);

    final controller = FilePickerController(
      context: context,
      fileData: fileData,
      onSelected: (data) {
        widget.onSelected(data);
        Navigator.pop(context);
        setState(() {});
      },
      onCancel: widget.onCancel,
      onDeleted: (data) {
        widget.onSelected(data);
        widget.onDeleted?.call(data);
        Navigator.pop(context);
        setState(() {});
      },
      onView: widget.onView,
      crop: widget.crop,
      maxFileSizeInMb: widget.maxFileSizeInMb,
      cropOnlySquare: widget.cropOnlySquare,
      cropperToolbarTitle: widget.cropperToolbarTitle,
      cropperToolbarColor: widget.cropperToolbarColor,
      cropperToolbarWidgetsColor: widget.cropperToolbarWidgetsColor,
      allowedExtensions: widget.allowedExtensions,
    );

    showModalBottomSheet(
      context: context,
      builder: (_) {
        if (widget.customBottomSheetBuilder != null) {
          return widget.customBottomSheetBuilder!(
            context,
            fileData,
            controller,
          );
        }

        return DefaultBottomSheet(
          controller: controller,
          fileData: fileData,
          camera: widget.camera,
          gallery: widget.gallery,
          document: widget.document,
          otherDevice: widget.otherDevice,
          view: widget.view,
          delete: widget.delete,
          maxFileSizeInMb: widget.maxFileSizeInMb,
          onOtherDeviceSelected: () {
            widget.onOtherDeviceSelected?.call(fileData);
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.viewBuilder != null) {
      return widget.viewBuilder!(context, widget.fileData, _showPicker);
    }

    return GestureDetector(
      onTap: _showPicker,
      child:
          widget.child ??
          Container(
            width: widget.width,
            height: widget.height,
            padding: const EdgeInsets.all(10),
            color: Colors.grey,
            child: Center(
              child: assetImage(
                widget.fileData.hasFile
                    ? _imgAttachmentAttached
                    : _imgAttachment,
              ),
            ),
          ),
    );
  }
}
