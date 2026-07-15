import 'package:file_picker_pro/file_picker_controller.dart';
import 'package:flutter/material.dart';

class CustomBottomSheet extends StatelessWidget {
  final FilePickerController controller;

  const CustomBottomSheet({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        child: Wrap(
          alignment: WrapAlignment.center,
          spacing: 16,
          runSpacing: 16,
          children: [
            _ActionButton(
              icon: Icons.camera_alt,
              text: "Camera",
              color: Colors.blue,
              onTap: () async {
                Navigator.pop(context);
                await controller.pickCamera();
              },
            ),

            _ActionButton(
              icon: Icons.photo_library,
              text: "Gallery",
              color: Colors.green,
              onTap: () async {
                await controller.pickGallery();
              },
            ),

            _ActionButton(
              icon: Icons.insert_drive_file,
              text: "File",
              color: Colors.orange,
              onTap: () async {
                await controller.pickDocument();
              },
            ),

            if (controller.fileData.hasFile)
              _ActionButton(
                icon: Icons.visibility,
                text: "View",
                color: Colors.purple,
                onTap: () {
                  controller.viewFile();
                },
              ),

            if (controller.fileData.hasFile)
              _ActionButton(
                icon: Icons.delete,
                text: "Delete",
                color: Colors.red,
                onTap: () async {
                  await controller.deleteFile();
                },
              ),
          ],
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.text,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        width: 90,
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(
              text,
              style: TextStyle(color: color, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
