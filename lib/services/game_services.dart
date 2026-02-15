import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/game_model.dart';

class GameServices {

  Future<List<GameModel>> fetchGames() async {
    final url =
        "https://www.cheapshark.com/api/1.0/deals?storeID=1&upperPrice=50";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);

      return data.take(30).map((e) {
        return GameModel(
          id: e['dealID'] ?? "",
          name: e['title'] ?? "İsimsiz",
          image: e['thumb'] ?? "",
          salePrice: e['salePrice'] ?? "0",
          normalPrice: e['normalPrice'] ?? "0",
          savings: e['savings'] ?? "0",
        );
      }).toList();
    } else {
      throw Exception("API Hata");
    }
  }

  Future<Map<String, dynamic>> fetchGameDetail(String dealID) async {
    final url =
        "https://www.cheapshark.com/api/1.0/deals?id=$dealID";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Detay API Hata");
    }
  }
}
