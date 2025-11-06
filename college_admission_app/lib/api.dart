// lib/api.dart
// Put all backend URLs & API helpers here.

import 'dart:convert';
import 'package:http/http.dart' as http;

/// Replace this with your PC's IPv4 address when testing on a real phone.
/// Example: "http://192.168.1.8:5000"
/// When testing in Chrome on the same machine, you can use "http://localhost:5000".
const String backendHost = "http://192.168.1.8:5000";

Uri admissionsUri() => Uri.parse("$backendHost/api/admissions");

Future<http.Response> postAdmission(Map<String, dynamic> data) {
  return http.post(
    admissionsUri(),
    headers: { 'Content-Type': 'application/json' },
    body: jsonEncode(data),
  );
}
