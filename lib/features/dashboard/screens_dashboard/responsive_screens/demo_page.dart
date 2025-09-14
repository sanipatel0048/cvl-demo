import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_storage/get_storage.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class PrinterPage extends StatefulWidget {
  const PrinterPage({super.key});

  @override
  State<PrinterPage> createState() => _PrinterPageState();
}

class _PrinterPageState extends State<PrinterPage> {
  final storage = GetStorage();
  static const _printerKey = 'default_printer_id'; // we’ll store url ?? name

  List<Printer> printers = [];
  Printer? selectedPrinter;

  @override
  void initState() {
    super.initState();
    _loadPrinters();
  }

  Future<void> _loadPrinters() async {
    final savedId = storage.read<String>(_printerKey); // may be null
    final availablePrinters = await Printing.listPrinters();

    Printer? def;
    if (availablePrinters.isNotEmpty) {
      if (savedId != null) {
        // Find by url (preferred) or name
        final idx = availablePrinters.indexWhere((p) => (p.url) == savedId);
        def = idx == -1 ? null : availablePrinters[idx];
      }

      // If not found, try system default; else fallback to first
      def ??= availablePrinters.firstWhere(
        (p) => (p.isDefault),
        orElse: () => availablePrinters.first,
      );
    }

    setState(() {
      printers = availablePrinters;
      selectedPrinter = def; // may be null if none installed
    });
  }

  Future<Uint8List> _generatePdf() async {
    final pdf = pw.Document();
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (_) => pw.Center(
          child: pw.Text('Hello Printer!', style: pw.TextStyle(fontSize: 40)),
        ),
      ),
    );
    return pdf.save();
  }

  Future<void> _printPdf() async {
    if (selectedPrinter == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('No printer selected')));
      return;
    }

    // Persist chosen printer id for next run
    await storage.write(_printerKey, selectedPrinter!.url);

    final bytes = await _generatePdf();
    await Printing.directPrintPdf(
      printer: selectedPrinter!,
      onLayout: (_) async => bytes,
    );
  }

  void _handleBack() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return KeyboardListener(
      focusNode: FocusNode(),
      onKeyEvent: (e) {
        if (e.logicalKey == LogicalKeyboardKey.escape) {
          _handleBack();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: _handleBack,
          ),
          title: const Text('Windows Printer Test'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Select Printer:'),
              DropdownButton<Printer>(
                value: selectedPrinter,
                isExpanded: true,
                items: printers
                    .map((p) => DropdownMenuItem(value: p, child: Text(p.name)))
                    .toList(),
                onChanged: (p) async {
                  setState(() => selectedPrinter = p);
                  if (p != null) {
                    await storage.write(_printerKey, p.url);
                  }
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                icon: const Icon(Icons.print),
                label: const Text('Print PDF'),
                onPressed: _printPdf,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
