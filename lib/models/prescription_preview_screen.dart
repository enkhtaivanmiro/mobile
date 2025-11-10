import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:flutter/services.dart' show rootBundle;
import 'package:printing/printing.dart';
import 'prescription.dart';

class PrescriptionPreviewScreen extends StatefulWidget {
  final Prescription prescription;
  PrescriptionPreviewScreen({required this.prescription});

  @override
  _PrescriptionPreviewScreenState createState() => _PrescriptionPreviewScreenState();
}

class _PrescriptionPreviewScreenState extends State<PrescriptionPreviewScreen> {
  late final Prescription presc;

  @override
  void initState() {
    super.initState();
    presc = widget.prescription;
  }

  // Build a styled text preview that visually resembles the official form
  Widget _buildStyledPreview() {
    return Card(
      elevation: 3,
      margin: EdgeInsets.all(12),
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with icon and title
            Row(
              children: [
                Image.asset('assets/med_icon.png', width: 48, height: 48),
                SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('А хавсралт (норматив)', style: TextStyle(fontWeight: FontWeight.bold)),
                    Text('Энгийн эмийн жорын маягт', style: TextStyle(color: Color(0xFF555555))),
                  ],
                ),
              ],
            ),
            SizedBox(height: 12),
            Text('Өвчтөний овог, нэр: ${presc.patientLastName} ${presc.patientFirstName}'),
            Text('Нас: ${presc.age}, Хүйс: ${presc.sex}, Онош: ${presc.diagnosis}'),
            Text('Рег. №: ${presc.regNumber}'),
            Divider(),
            Text('Жор (Rx):', style: TextStyle(fontWeight: FontWeight.bold)),
            ...presc.rxLines.asMap().entries.map((e) {
              final i = e.key;
              final rx = e.value;
              return Padding(
                padding: EdgeInsets.symmetric(vertical: 6),
                child: Text(
                    '${i + 1}. ${rx.name} — Тун: ${rx.dose}, Хэлбэр: ${rx.form}, Арга: ${rx.usage}, Хугацаа: ${rx.duration}, Олгосон: ${rx.source}'),
              );
            }).toList(),
            Divider(),
            Text('Жор бичсэн эмч: ${presc.doctorName}  Утас: ${presc.doctorPhone}'),
            Text('Эмнэлгийн нэр: ${presc.clinicName}'),
          ],
        ),
      ),
    );
  }

  Future<List<pw.Font>> _loadPdfFonts() async {
    try {
      final primaryFontData = await rootBundle.load('assets/fonts/NotoSansCyrillic-Regular.ttf');
      final fallbackFontData = await rootBundle.load('assets/fonts/NotoSans-Regular.ttf');
      print('Primary font (NotoSansCyrillic) loaded, size: ${primaryFontData.lengthInBytes} bytes');
      print('Fallback font (NotoSans) loaded, size: ${fallbackFontData.lengthInBytes} bytes');
      return [
        pw.Font.ttf(primaryFontData),
        pw.Font.ttf(fallbackFontData), // Fallback for any missing glyphs
      ];
    } catch (e) {
      print('Error loading fonts: $e');
      rethrow;
    }
  }

Future<Uint8List> _generatePdfData() async {
  final pdf = pw.Document();
  final fonts = await _loadPdfFonts();
  final primaryFont = fonts[0];
  final fallbackFont = fonts[1];

  pdf.addPage(
    pw.Page(
      pageFormat: PdfPageFormat.a4,
      margin: pw.EdgeInsets.all(24),
      build: (pw.Context context) {
        return pw.Container(
          child: pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // ---------------- URD TAL ----------------
              pw.Expanded(
                flex: 1,
                child: pw.Container(
                  decoration: pw.BoxDecoration(
                    border: pw.Border.all(width: 1),
                  ),
                  padding: pw.EdgeInsets.all(8),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Row(
                        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                        children: [
                          pw.Text('MNS 5376:2016',
                              style: pw.TextStyle(font: primaryFont, fontFallback: [fallbackFont], fontSize: 9)),
                          pw.Text('А хавсралт\n(норматив)',
                              textAlign: pw.TextAlign.right,
                              style: pw.TextStyle(font: primaryFont, fontFallback: [fallbackFont], fontSize: 9)),
                        ],
                      ),
                      pw.Center(
                        child: pw.Text('Энгийн эмийн жорын маягт',
                            style: pw.TextStyle(
                                font: primaryFont,
                                fontFallback: [fallbackFont],
                                fontSize: 11,
                                fontWeight: pw.FontWeight.bold)),
                      ),
                      pw.SizedBox(height: 4),
                      pw.Text('Энгийн эмийн жор',
                          style: pw.TextStyle(
                              font: primaryFont, fontFallback: [fallbackFont], fontSize: 10, fontWeight: pw.FontWeight.bold)),
                      pw.SizedBox(height: 6),
                      pw.Text('...... оны ...... сарын ......',
                          style: pw.TextStyle(font: primaryFont, fontFallback: [fallbackFont], fontSize: 10)),
                      pw.SizedBox(height: 6),
                      pw.Text(
                          'Өвчтөний овог, нэр: ${presc.patientLastName} ${presc.patientFirstName}\nНас: ${presc.age}   Хүйс: ${presc.sex}   Онош: ${presc.diagnosis}\nРегистрийн № ${presc.regNumber}',
                          style: pw.TextStyle(font: primaryFont, fontFallback: [fallbackFont], fontSize: 10)),
                      pw.SizedBox(height: 6),
                      pw.Text('Rp:',
                          style: pw.TextStyle(
                              font: primaryFont, fontFallback: [fallbackFont], fontSize: 10, fontWeight: pw.FontWeight.bold)),
                      pw.SizedBox(height: 4),
                      ...presc.rxLines.asMap().entries.map((e) {
                        final i = e.key;
                        final rx = e.value;
                        return pw.Padding(
                          padding: pw.EdgeInsets.only(bottom: 6),
                          child: pw.Text(
                            '${rx.name}, ${rx.dose}, ${rx.form}, ${rx.usage}, ${rx.duration}, ${rx.source}',
                            style: pw.TextStyle(font: primaryFont, fontFallback: [fallbackFont], fontSize: 9),
                          ),
                        );
                      }).toList(),
                      pw.Text('S:',
                          style: pw.TextStyle(
                              font: primaryFont, fontFallback: [fallbackFont], fontSize: 10, fontWeight: pw.FontWeight.bold)),
                      pw.SizedBox(height: 10),
                      pw.Text('#',
                          style: pw.TextStyle(
                              font: primaryFont, fontFallback: [fallbackFont], fontSize: 12, fontWeight: pw.FontWeight.bold)),
                      pw.SizedBox(height: 6),
                      pw.Text('Rp:',
                          style: pw.TextStyle(
                              font: primaryFont, fontFallback: [fallbackFont], fontSize: 10, fontWeight: pw.FontWeight.bold)),
                      pw.SizedBox(height: 4),
                      pw.Text('S:',
                          style: pw.TextStyle(
                              font: primaryFont, fontFallback: [fallbackFont], fontSize: 10, fontWeight: pw.FontWeight.bold)),
                      pw.SizedBox(height: 10),
                      pw.Text('#',
                          style: pw.TextStyle(
                              font: primaryFont, fontFallback: [fallbackFont], fontSize: 12, fontWeight: pw.FontWeight.bold)),
                      pw.SizedBox(height: 6),
                      pw.Text('Rp:',
                          style: pw.TextStyle(
                              font: primaryFont, fontFallback: [fallbackFont], fontSize: 10, fontWeight: pw.FontWeight.bold)),
                      pw.SizedBox(height: 4),
                      pw.Text('S:',
                          style: pw.TextStyle(
                              font: primaryFont, fontFallback: [fallbackFont], fontSize: 10, fontWeight: pw.FontWeight.bold)),
                      pw.SizedBox(height: 10),
                      pw.Text('#',
                          style: pw.TextStyle(
                              font: primaryFont, fontFallback: [fallbackFont], fontSize: 12, fontWeight: pw.FontWeight.bold)),
                      pw.SizedBox(height: 8),
                      pw.Text('Жор бичсэн эмчийн нэр, утас, тэмдэг:',
                          style: pw.TextStyle(font: primaryFont, fontFallback: [fallbackFont], fontSize: 9)),
                      pw.Text('${presc.doctorName}, ${presc.doctorPhone}',
                          style: pw.TextStyle(font: primaryFont, fontFallback: [fallbackFont], fontSize: 9)),
                      pw.SizedBox(height: 4),
                      pw.Text('Эмнэлгийн нэр: ${presc.clinicName}',
                          style: pw.TextStyle(font: primaryFont, fontFallback: [fallbackFont], fontSize: 9)),
                      pw.SizedBox(height: 8),
                      pw.Table(
                        border: pw.TableBorder.all(),
                        columnWidths: {
                          0: pw.FixedColumnWidth(20),
                          1: pw.FlexColumnWidth(),
                          2: pw.FlexColumnWidth(),
                          3: pw.FixedColumnWidth(70),
                        },
                        children: [
                          pw.TableRow(
                            children: [
                              pw.Padding(
                                padding: pw.EdgeInsets.all(3),
                                child: pw.Text('№',
                                    style: pw.TextStyle(font: primaryFont, fontFallback: [fallbackFont], fontSize: 8)),
                              ),
                              pw.Padding(
                                padding: pw.EdgeInsets.all(3),
                                child: pw.Text('Эмийн нэр, тун, хэлбэр',
                                    style: pw.TextStyle(font: primaryFont, fontFallback: [fallbackFont], fontSize: 8)),
                              ),
                              pw.Padding(
                                padding: pw.EdgeInsets.all(3),
                                child: pw.Text('Хэрэглэх арга, хугацаа',
                                    style: pw.TextStyle(font: primaryFont, fontFallback: [fallbackFont], fontSize: 8)),
                              ),
                              pw.Padding(
                                padding: pw.EdgeInsets.all(3),
                                child: pw.Text('Олгосон гарын үсэг',
                                    style: pw.TextStyle(font: primaryFont, fontFallback: [fallbackFont], fontSize: 8)),
                              ),
                            ],
                          ),
                          ...presc.rxLines.asMap().entries.map((e) {
                            final i = e.key;
                            final rx = e.value;
                            return pw.TableRow(
                              children: [
                                pw.Padding(
                                  padding: pw.EdgeInsets.all(3),
                                  child: pw.Text('${i + 1}',
                                      style: pw.TextStyle(font: primaryFont, fontFallback: [fallbackFont], fontSize: 8)),
                                ),
                                pw.Padding(
                                  padding: pw.EdgeInsets.all(3),
                                  child: pw.Text('${rx.name}, ${rx.dose}, ${rx.form}',
                                      style: pw.TextStyle(font: primaryFont, fontFallback: [fallbackFont], fontSize: 8)),
                                ),
                                pw.Padding(
                                  padding: pw.EdgeInsets.all(3),
                                  child: pw.Text('${rx.usage}, ${rx.duration}',
                                      style: pw.TextStyle(font: primaryFont, fontFallback: [fallbackFont], fontSize: 8)),
                                ),
                                pw.Padding(
                                  padding: pw.EdgeInsets.all(3),
                                  child: pw.Text('${rx.source}',
                                      style: pw.TextStyle(font: primaryFont, fontFallback: [fallbackFont], fontSize: 8)),
                                ),
                              ],
                            );
                          }).toList(),
                        ],
                      ),
                      pw.SizedBox(height: 8),
                      pw.Align(
                        alignment: pw.Alignment.center,
                        child: pw.Text('Урд тал',
                            style: pw.TextStyle(font: primaryFont, fontFallback: [fallbackFont], fontSize: 9)),
                      ),
                    ],
                  ),
                ),
              ),

              pw.SizedBox(width: 12),

              // ---------------- AR TAL ----------------
              pw.Expanded(
                flex: 1,
                child: pw.Container(
                  decoration: pw.BoxDecoration(
                    border: pw.Border.all(width: 1),
                  ),
                  padding: pw.EdgeInsets.all(8),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        'Энгийн эмийн жорын маягтад 3-аас илүүгүй эмийг бичиж бөгөөд энэхүү жор нь бичигдсэн өдрөөс хойш 7 хүртэлх хоногийн хугацаанд хүчинтэй.',
                        style: pw.TextStyle(font: primaryFont, fontFallback: [fallbackFont], fontSize: 9),
                      ),
                      pw.SizedBox(height: 6),
                      pw.Text(
                        'Жорыг стандартын дагуу бүрэн бичээгүй, эмийн нэр, тун хэмжээ зөрүүтэй, эмийн тамгагүй тохиолдолд хүчин төгөлдөр бусад тооцно.',
                        style: pw.TextStyle(font: primaryFont, fontFallback: [fallbackFont], fontSize: 9),
                      ),
                      pw.SizedBox(height: 6),
                      pw.Text(
                        'Жорыг иргэндээ хүлээн авсан жорын бүртгэлд бүртгэнэ.',
                        style: pw.TextStyle(font: primaryFont, fontFallback: [fallbackFont], fontSize: 9),
                      ),
                      pw.SizedBox(height: 6),
                      pw.Text(
                        'Жор бүрийн дорх мэдээллийг бүрэн бөглөж, эмийг олгоно.',
                        style: pw.TextStyle(font: primaryFont, fontFallback: [fallbackFont], fontSize: 9),
                      ),
                      pw.SizedBox(height: 12),
                      pw.Table(
                        border: pw.TableBorder.all(),
                        children: [
                          pw.TableRow(
                            children: [
                              pw.Padding(
                                padding: pw.EdgeInsets.all(4),
                                child: pw.Text('Жор хүлээн авсан',
                                    style: pw.TextStyle(font: primaryFont, fontFallback: [fallbackFont], fontSize: 8)),
                              ),
                              pw.Padding(
                                padding: pw.EdgeInsets.all(4),
                                child: pw.Text('Бэлтгэсэн',
                                    style: pw.TextStyle(font: primaryFont, fontFallback: [fallbackFont], fontSize: 8)),
                              ),
                              pw.Padding(
                                padding: pw.EdgeInsets.all(4),
                                child: pw.Text('Шалгасан',
                                    style: pw.TextStyle(font: primaryFont, fontFallback: [fallbackFont], fontSize: 8)),
                              ),
                              pw.Padding(
                                padding: pw.EdgeInsets.all(4),
                                child: pw.Text('Олгосон',
                                    style: pw.TextStyle(font: primaryFont, fontFallback: [fallbackFont], fontSize: 8)),
                              ),
                              pw.Padding(
                                padding: pw.EdgeInsets.all(4),
                                child: pw.Text('Огноо',
                                    style: pw.TextStyle(font: primaryFont, fontFallback: [fallbackFont], fontSize: 8)),
                              ),
                            ],
                          ),
                        ],
                      ),
                      pw.Spacer(),
                      pw.Text(
                        'Энэхүү хэсгийг жор бүрийн эмийн бүртгэлийн дагуу олгож эмийн тэмдэглэл, түүгээрэй зөрвөл эмийн хяналтын албанд хандана уу.',
                        style: pw.TextStyle(font: primaryFont, fontFallback: [fallbackFont], fontSize: 9),
                      ),
                      pw.SizedBox(height: 8),
                      pw.Align(
                        alignment: pw.Alignment.center,
                        child: pw.Text('Ар тал',
                            style: pw.TextStyle(font: primaryFont, fontFallback: [fallbackFont], fontSize: 9)),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    ),
  );

  return pdf.save();
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Жор урьдчилсан харалт'),
        actions: [
          IconButton(
            onPressed: () async {
              try {
                final bytes = await _generatePdfData();
                await Printing.sharePdf(bytes: bytes, filename: 'prescription.pdf');
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('PDF хуваалцахад алдаа гарлаа: $e')),
                );
              }
            },
            icon: Icon(Icons.share),
            tooltip: 'PDF хуваалцах',
          ),
          IconButton(
            onPressed: () async {
              try {
                final bytes = await _generatePdfData();
                await Printing.layoutPdf(onLayout: (format) async => bytes);
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('PDF хэвлэхэд алдаа гарлаа: $e')),
                );
              }
            },
            icon: Icon(Icons.print),
            tooltip: 'Принт хийх',
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildStyledPreview(),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: ElevatedButton(
                onPressed: () async {
                  try {
                    final bytes = await _generatePdfData();
                    await Printing.layoutPdf(onLayout: (format) async => bytes);
                  } catch (e) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('PDF хадгалах/хэвлэхэд алдаа гарлаа: $e')),
                    );
                  }
                },
                child: Text('PDF хэлбэрээр хадгалах / Принт'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}