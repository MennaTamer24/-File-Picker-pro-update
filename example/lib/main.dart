import 'package:file_picker_pro/file_data.dart';
import 'package:file_picker_pro/file_picker.dart';
import 'package:file_picker_pro_example/custom_bottom_sheet.dart';
import 'package:file_picker_pro_example/view_body.dart';
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  FileData _fileData = FileData();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'File Picker Pro',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
              color: Colors.black,
            ),
          ),
        ),
        body: SafeArea(
          child: Column(
            children: [
              FilePicker(
                context: context,
                fileData: _fileData,
                onSelected: (data) {
                  setState(() {
                    _fileData = data;
                  });
                },
                customBottomSheetBuilder: (context, fileData, controller) {
                  return CustomBottomSheet(controller: controller);
                },
                viewBuilder: (context, fileData, openPicker) {
                  return GestureDetector(
                    onTap: openPicker,
                    child: ViewBody(fileData: _fileData),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
