import 'dart:convert';
import 'package:cancer_awareness_web/features/quote.dart';
import 'package:http/http.dart' as http;


class QuoteService {
  static Future<Quote> fetchQuote() async {
    final response =
        await http.get(Uri.parse('https://api.quotable.io/random'));
         //static const String baseUrl = "http://YOUR_EC2_IP:8080/api";
         // static const String baseUrl = "http://localhost:8080/api";
          //static const String baseUrl = "http://10.0.2.2:8080/api";


    if (response.statusCode == 200) {
      return Quote.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to load quote");
    }
  }
}
