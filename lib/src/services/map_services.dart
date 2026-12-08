import 'package:google_api_headers/google_api_headers.dart';

class MapServices {
  static Future<Map<String, dynamic>> getHeaders() async {
    try{
      return await const GoogleApiHeaders().getHeaders();
    } catch(e) {
      return {};
    }
  }
}