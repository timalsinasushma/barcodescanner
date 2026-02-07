class BarcodeService {
  static bool isValidBarcode(String barcode) {
    return barcode.isNotEmpty && barcode.length >= 8;
  }
}
