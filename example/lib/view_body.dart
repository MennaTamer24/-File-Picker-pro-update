import 'dart:io';

import 'package:file_picker_pro/file_data.dart';
import 'package:flutter/material.dart';

class ViewBody extends StatelessWidget {
  final FileData fileData;

  const ViewBody({super.key, required this.fileData});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 180,
        height: 180,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: fileData.hasFile ? Colors.green : Colors.blueAccent,
            width: 2,
          ),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child:
            fileData.hasFile
                ? ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.file(File(fileData.filePath), fit: BoxFit.cover),
                      Positioned(
                        right: 10,
                        top: 10,
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: const BoxDecoration(
                            color: Colors.green,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
                )
                : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    CircleAvatar(
                      radius: 32,
                      backgroundColor: Color(0xffE8F0FE),
                      child: Icon(
                        Icons.cloud_upload_rounded,
                        color: Colors.blue,
                        size: 34,
                      ),
                    ),
                    SizedBox(height: 18),
                    Text(
                      "Upload File",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      "Tap to select",
                      style: TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                  ],
                ),
      ),
    );
  }
}
