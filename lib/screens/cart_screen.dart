import 'package:flutter/material.dart';
import '../models/game_model.dart';

class CartScreen extends StatelessWidget {
  final List<GameModel> cartGames;
  final Function(GameModel) onRemove;
  final VoidCallback onBack;

  const CartScreen({
    super.key,
    required this.cartGames,
    required this.onRemove,
    required this.onBack,
  });

  double calculateTotal() {
    double total = 0;

    for (var game in cartGames) {
      total += double.tryParse(game.salePrice) ?? 0;
    }

    return total;
  }
  @override
  Widget build(BuildContext context) {
    final totalPrice = calculateTotal();

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white,),
          onPressed: onBack,
        ),
        title: const Text("Sepetim",style: TextStyle(color: Colors.white),),
      ),

      body: cartGames.isEmpty
          ? const Center(child: Text("Sepet boş",style: TextStyle(color: Colors.white),))
          : Column(
        children: [

          Expanded(
            child: ListView.builder(
              itemCount: cartGames.length,
              itemBuilder: (context, index) {

                final game = cartGames[index];

                return ListTile(
                  leading: Image.network(game.image, width: 50),
                  title: Text(game.name,style: TextStyle(color: Colors.white),),
                  subtitle: Text("${game.salePrice} ₺",style: TextStyle(color: Colors.white),),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete,color: Colors.red,),
                    onPressed: () => onRemove(game),
                  ),
                );
              },
            ),
          ),

          // 🔥 TOPLAM ALANI
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              border: const Border(
                top: BorderSide(color: Colors.grey),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                const Text(
                  "Toplam Tutar:",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  "${totalPrice.toStringAsFixed(2)} ₺",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
