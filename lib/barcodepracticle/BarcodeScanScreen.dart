import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class BarcodeScanScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Scan Barcode')),
      body: MobileScanner(
        onDetect: (capture) {
          final barcode = capture.barcodes.first;
          final code = barcode.rawValue ?? "---";
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => SearchResultScreen(barcode: code),
            ),
          );
        },
      ),
    );
  }
}


class SearchResultScreen extends StatelessWidget {
  final String barcode;

  const SearchResultScreen({required this.barcode, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final googleSearchUrl = 'https://www.google.com/search?q=$barcode';
    final amazonSearchUrl = 'https://www.amazon.in/s?k=$barcode';
    final flipkartSearchUrl = 'https://www.flipkart.com/search?q=$barcode';

    return Scaffold(
      appBar: AppBar(title: Text('Barcode: $barcode')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Text('Scanned barcode: $barcode'),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => launchUrl(Uri.parse(googleSearchUrl)),
              child: Text('Search on Google'),
            ),
            ElevatedButton(
              onPressed: () => launchUrl(Uri.parse(amazonSearchUrl)),
              child: Text('Search on Amazon'),
            ),
            ElevatedButton(
              onPressed: () => launchUrl(Uri.parse(flipkartSearchUrl)),
              child: Text('Search on Flipkart'),
            ),
          ],
        ),
      ),
    );
  }
}