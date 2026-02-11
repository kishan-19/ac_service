import 'package:ac_service/model/jobs/JobDetailsResponseModel.dart';
import 'package:ac_service/network/base_class.dart';
import 'package:ac_service/utils/app_utils.dart';
import 'package:ac_service/widgets/PdfView.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../constant/colors.dart';
import '../../widgets/common_widget.dart';

class InvoiceFormScreen extends StatefulWidget {
  final JobData getSet;

  const InvoiceFormScreen({
    super.key,
    required this.getSet
  });

  @override
  BaseState<InvoiceFormScreen> createState() => _InvoiceFormScreenState();
}

class _InvoiceFormScreenState extends BaseState<InvoiceFormScreen> {
   JobData getSet = JobData();
  TextEditingController gstController = TextEditingController();
  TextEditingController discountController = TextEditingController();
  TextEditingController partsController = TextEditingController();
  TextEditingController remarksController = TextEditingController();

  bool isLoading = false;

  @override
  void initState() {
    getSet = (widget as InvoiceFormScreen).getSet;
    super.initState();
  }


  Future<Uint8List> _generatePdf2() async {
    final pdf = pw.Document();


    final logo = await loadPdfImage(
      'assets/images/ic_fine_cool_logo.png',
    );

    final serviceEngineerSign = await loadPdfNetworkImage(getSet.jobRequests?.last.technicianSignature ?? "");

    final customerSign = await loadPdfNetworkImage(getSet.jobRequests?.last.customerSignature ?? "");

    pdf.addPage(
      pw.Page(
        margin: const pw.EdgeInsets.all(16),
        build: (context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            mainAxisAlignment: pw.MainAxisAlignment.start,
            children: [

              pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.center,
                children: [
                  pw.Image(logo, width: 60),

                  pw.SizedBox(width: 50),

                  pw.Expanded(
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.end,
                      children: [
                        pw.Text(
                          "Fine Cool",
                          style: pw.TextStyle(
                              fontSize: 20,
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColors.red700
                          ),
                        ),
                        pw.Text(
                          "AIR CONDITIONER",
                          style: const pw.TextStyle(fontSize: 12),
                        ),
                        pw.SizedBox(height: 12),
                        pw.Text(
                            "Sales & Service, Repair, Maintenance Installation and Commissioning of all type of Air Conditioner & Refrigeration System AMC Contract Service",
                            style: pw.TextStyle(
                              fontSize: 10,
                              fontWeight: pw.FontWeight.bold,
                            ),
                            textAlign: pw.TextAlign.end
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              pw.SizedBox(height: 6),

              pw.Divider(color: PdfColors.red),

              pw.RichText(
                textAlign: pw.TextAlign.right,
                text: pw.TextSpan(
                  style: const pw.TextStyle(fontSize: 10,),
                  children: [
                    pw.TextSpan(
                      text:
                      "Shop No. 2, Ground Floor, White Gold App, Near Crescent School, Fazle Rabbi Park, Behind Ambar Tower, Sarkhej Road, Ahmedabad-380 055. ",
                    ),
                    pw.TextSpan(
                      text: "(M): 9924121467",
                      style:  pw.TextStyle(
                        color: PdfColors.black,
                        fontWeight: pw.FontWeight.bold
                      ),
                    ),
                  ],
                ),
              ),

              pw.SizedBox(height: 8),

              pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text("Call Report: Service / Complain",
                      style: const pw.TextStyle(fontSize: 10)
                  ),
                  pw.SizedBox(width: 200),
                  pw.Expanded(
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.end,
                      children: [
                        labelWithLine("Call No:", getSet.jobId ?? "-"),
                        labelWithLine("Date:", getSet.date ?? "-"),
                      ],
                    ),
                  )

                ],
              ),

              pw.SizedBox(height: 8),

              pw.Center(
                child: pw.Text(
                  "WARRANTY / PREVENTIVE / PREMIUM",
                  style: pw.TextStyle(
                      fontWeight: pw.FontWeight.bold, fontSize: 12),
                ),
              ),

              pw.SizedBox(height: 10),

              labelWithLine("Name:", getSet.name ?? "-"),

              pw.SizedBox(height: 8),

              labelWithLine("Address:", "${getSet.address}, ${getSet.city} , ${getSet.pincode}"),
              underlineText(""),
              underlineText(""),

              pw.SizedBox(height: 8),

              pw.Row(
                children: [
                  pw.Expanded(
                    child: labelWithLine("Contact No (M):", getSet.contactNo ?? "-"),
                  ),
                  pw.SizedBox(width: 10),
                  pw.Expanded(
                    child: labelWithLine("(R):", "-"),
                  ),
                ],
              ),

              pw.SizedBox(height: 12),

              pw.Table(
                border: pw.TableBorder.all(
                  color: PdfColors.red,
                  width: 1,
                ),
                columnWidths: {
                  0: const pw.FlexColumnWidth(2),
                  1: const pw.FlexColumnWidth(3),
                  2: const pw.FlexColumnWidth(3),
                },
                children: [

                  pw.TableRow(
                    children: [
                      tableHeaderCell("Machine/Capacity"),
                      tableHeaderCell("Location"),
                      tableHeaderCell("Complaint"),
                    ],
                  ),
                  if(getSet.variations != null && getSet.variations!.isNotEmpty)
                    ...getSet.variations!.map((item) =>
                        pw.TableRow(
                          children: [
                            tableBodyCell(item.variation ?? "-"),
                            tableBodyCell(item.location ?? "-"),
                            tableBodyCell(item.complains ?? "-"),
                          ],
                        )
                    )
                  else
                  for(int i = 0; i < 3; i++)
                     pw.TableRow(
                       children: [
                         tableBodyCell(""),
                         tableBodyCell(""),
                         tableBodyCell(""),
                       ],
                     ),
                   ],
                 ),

              pw.SizedBox(height: 10),

              labelWithLine("Solution :", remarksController.text),
              underlineText(""),
              underlineText(""),

              pw.SizedBox(height: 8),

              labelWithLine("Charge :", getSet.amount ?? "-"),

              pw.SizedBox(height: 30),

              pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Expanded(
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [

                        labelWithLineImage("Cust Sign.  :", customerSign),
                        pw.SizedBox(height: 6),
                        labelWithLine("Cust. Name :", getSet.name ?? "-"),
                        pw.SizedBox(height: 6),
                        labelWithLine("Date            :", DateFormat("dd, MMM yyyy").format(DateTime.now())),
                      ],
                    ),
                  ),
                  pw.SizedBox(width: 200),
                  pw.Expanded(
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        underlineImage(serviceEngineerSign),
                        pw.SizedBox(height: 10),
                        pw.Text("Service Engineer Sign"),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );

    return pdf.save();
  }

  Future<pw.MemoryImage> loadPdfImage(String path) async {
    final ByteData data = await rootBundle.load(path);
    final Uint8List bytes = data.buffer.asUint8List();
    return pw.MemoryImage(bytes);
  }

   Future<pw.MemoryImage?> loadPdfNetworkImage(String? url) async {
     if (url == null || url.isEmpty) return null;

     try {
       final response = await http.get(Uri.parse(url));
       if (response.statusCode == 200) {
         return pw.MemoryImage(response.bodyBytes);
       }
     } catch (e) {
       showToast("Failed to load signature", context);
     }
     return null;
   }

  pw.Widget tableHeaderCell(String text) {
    return pw.Container(
      padding: const pw.EdgeInsets.only(left: 6, right: 6, top: 8, bottom: 8),
      color: PdfColors.grey300,
      alignment: pw.Alignment.center,
      child: pw.Text(
        text,
        style: pw.TextStyle(
          fontSize: 10,
          fontWeight: pw.FontWeight.bold,
        ),
        textAlign: pw.TextAlign.center,
      ),
    );
  }

  pw.Widget tableBodyCell(String text) {
    return pw.Container(
      padding: const pw.EdgeInsets.only(left: 6, right: 6, top: 8, bottom: 8),
      alignment: pw.Alignment.centerLeft,
      child: pw.Text(
        text,
        style: const pw.TextStyle(fontSize: 10),
      ),
    );
  }

  pw.Widget underlineText(String text, {double width = double.infinity}) {
    return pw.Container(
      width: width,
      padding: const pw.EdgeInsets.only(top: 8, bottom: 4),
      decoration: const pw.BoxDecoration(
        border: pw.Border(
          bottom: pw.BorderSide(width: 1, color: PdfColors.red),
        ),
      ),
      child: pw.Text(text, style: const pw.TextStyle(fontSize: 10)),
    );
  }

   pw.Widget underlineImage(final imagePath, {double width = double.infinity})  {
     return pw.Container(
       width: width,
       padding: const pw.EdgeInsets.only(top: 8, bottom: 4),
       decoration: const pw.BoxDecoration(
         border: pw.Border(
           bottom: pw.BorderSide(width: 1, color: PdfColors.red),
         ),
       ),
       child: pw.Image(imagePath,height: 40,fit: pw.BoxFit.contain,),
     );
   }

  pw.Widget labelWithLine(String label, String value, {double width = double.infinity}) {
    return pw.Row(
      children: [
        pw.Text("$label "),
        pw.Expanded(child: underlineText(value)),
      ],
    );
  }
   pw.Widget labelWithLineImage(String label, final value, {double width = double.infinity}) {
     return pw.Row(
       children: [
         pw.Text("$label "),
         pw.Expanded(child: underlineImage(value)),
       ],
     );
   }
  /// Helper widget
  pw.Widget tableCell(String text, {bool isHeader = false}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(6),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          fontSize: 10,
          fontWeight: isHeader ? pw.FontWeight.bold : pw.FontWeight.normal,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: white,
        elevation: 0,
        centerTitle: false,
        titleSpacing: 0,
        leading: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            Navigator.pop(context);
          },
          child: getBackArrow(),
        ),
        title: getTitle("Invoice".toUpperCase()),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12.0,
                  vertical: 10,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: getCommonCard(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          commonIconAndValueBuild("ic_user_icon",getSet.name ??"-"),
                          const Gap(10),
                           commonIconAndValueBuild("ic_call",getSet.contactNo != "" ?  getSet.contactNo ?? "-" : "-"),
                          const Gap(10),
                          commonIconAndValueBuild("ic_service",getSet.serviceType ?? "-"),
                          const Gap(10),
                          commonIconAndValueBuild("ic_ac",getSet.acType ?? "-"),
                          const Gap(10),
                          commonIconAndValueBuild("ic_location","${getSet.address}, ${getSet.city} - ${getSet.pincode}"),
                          const Gap(10),
                          commonIconAndValueBuild("ic_rupee",getSet.amount ?? "-"),
                          const Gap(10),
                          commonIconAndValueBuild("ic_calendar",getSet.date ?? "-"),
                          if(getSet.variations != null && getSet.variations!.isNotEmpty)
                            Container(
                              margin: EdgeInsets.only(top: 10),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Expanded(child: titleWidget("Machine/Capacity")),
                                  const Gap(8),
                                  Expanded(child: titleWidget("Location")),
                                  const Gap(10),
                                  Expanded(child: titleWidget("Complaint")),
                                ],
                              ),
                            ),
                          if(getSet.variations != null && getSet.variations!.isNotEmpty)
                            Divider(color: brandColor,),
                          if(getSet.variations != null && getSet.variations!.isNotEmpty)
                            ListView.builder(
                              itemCount: getSet.variations?.length,
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                final data = getSet.variations?[index];
                                return Column(
                                  children: [
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Expanded(child: valueWidget(data?.variation == "" ? "-":data?.variation ?? "-")),
                                        const Gap(8),
                                        Expanded(child: valueWidget(data?.location == "" ? "-":data?.location ?? "-")),
                                        const Gap(10),
                                        Expanded(child: valueWidget(data?.complains == "" ? "-":data?.complains ?? "-")),
                                      ],
                                    ),
                                    Divider(color: brandColor,height: 12,)
                                  ],
                                );
                              },),
                        ],
                      ),
                    ),
                    const Gap(14),
                    TextFormField(
                      cursorColor: black,
                      maxLines: 6,
                      minLines: 2,
                      controller: remarksController,
                      onTapOutside: (value) {
                        FocusManager.instance.primaryFocus?.unfocus();
                      },
                      decoration: InputDecoration(labelText: "Add Remarks",alignLabelWithHint: true,),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(8),
            child: getCommonButton("Submit", isLoading, () async {
              if(isOnline) {
                setState(() {
                  isLoading = true;
                });
                final pdfData = await _generatePdf2();
                startActivity(
                  context,
                  PdfView(
                      fileName: "Fine_Cool${getSet.jobId}", pdfData: pdfData),
                );
                setState(() {
                  isLoading = false;
                });
              }else{
                noInterNet(context);
              }
            }),
          ),
        ],
      ),
    );
  }
  @override
  void castStatefulWidget() {
    widget is InvoiceFormScreen;
  }
}