import 'package:flutter/material.dart';
//import 'package:pixy/views/ocr/image_picker_example.dart';
import '../ocr/ocr.dart';
import '../pdf/pdf.dart';
import 'button.dart';

class ButtonGrid extends StatelessWidget {
  const ButtonGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 20,
      mainAxisSpacing: 20,
      childAspectRatio: 1,
      children: [
        Button(
          label: 'OCR',
          color: Colors.blueAccent,
          onTap: () => _onImageTap(context),
        ),
        Button(
          label: 'PDF',
          color: Colors.deepOrange,
          onTap: () => _onPdfTap(context),
        ),
      ],
    );
  }

  static void _onImageTap(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const Ocr()),
    );
  }

  static void _onPdfTap(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const Pdf()),
    );
  }
}
