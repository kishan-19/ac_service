import 'dart:io';
import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import '../constant/colors.dart';
import '../utils/app_utils.dart';
import '../widgets/common_widget.dart';

class PdfView extends StatefulWidget {
  final Uint8List pdfData;
  final String fileName;
  final String title;

  const PdfView({
    super.key,
    required this.pdfData,
    required this.fileName,
    this.title = "Invoice Preview",
  });

  @override
  State<PdfView> createState() => _PdfViewState();
}

class _PdfViewState extends State<PdfView> {
  bool _isLoading = false;

  Future<void> _downloadPdf(BuildContext context) async {
      if(widget.pdfData.isEmpty){
        showSnackBar("PDF data is empty!", context);
        return;
      }
    try {
      setState(() {
        _isLoading = true;
      });

      final path = await FilePicker.platform.saveFile(
        bytes: widget.pdfData,
        dialogTitle: 'Save PDF as',
        fileName: "${widget.fileName}_${DateTime.now().millisecondsSinceEpoch}.pdf",
        type: FileType.custom,
        allowedExtensions: ['pdf'],
      );

      if (path == null) {
        setState(() => _isLoading = false);
        return; // user canceled
      }

      print("<><>> save path $path" );
      setState(() {
        _isLoading = false;
      });
      showSnackBar("PDF saved successfully!", context);
    }
    catch (e) {
      setState(() {
        _isLoading = false;
      });
      print(e.toString());
      showSnackBar("Failed to save PDF", context);
    }
  }

  Future<void> _sharePdf(BuildContext context) async {
      if (widget.pdfData.isEmpty) {
        showSnackBar("PDF data is empty!", context);
        return;
      }
    try {
      final tempDir = await getTemporaryDirectory();
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final tempFile = File('${tempDir.path}/${widget.fileName}_$timestamp.pdf');
      await tempFile.writeAsBytes(widget.pdfData);

      await Share.shareXFiles([XFile(tempFile.path)]);
    } catch (e) {
      print(e.toString());
      showSnackBar("Failed to share PDF", context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: getTitle(
          widget.title.toUpperCase(),),
        titleSpacing: 0,
        backgroundColor: white,
        leading: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => Navigator.pop(context),
          child: getBackArrow(),
        ),
        actionsPadding: const EdgeInsets.only(right: 12),
        actions: [
         _isLoading ?
           Container(
             width: 24,
               margin: EdgeInsets.only(top: 16,bottom:16,),
               child: CircularProgressIndicator(color: black,strokeWidth: 2.5,))
           :
            GestureDetector(
               behavior: HitTestBehavior.opaque,
               onTap: () async {
                 _downloadPdf(context);
               },
               child: const Icon(Icons.download, color: black),
            ),
          const Gap(16),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => _sharePdf(context),
            child: const Icon(Icons.share_rounded, color: black),
          ),
        ],
      ),
      body: SfPdfViewer.memory(widget.pdfData),
    );
  }
}
