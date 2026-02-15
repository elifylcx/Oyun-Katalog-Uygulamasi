import 'package:flutter/material.dart';
import '../models/game_model.dart';

class FavoritesScreen extends StatelessWidget {
  final List<GameModel> favorites;
  final List<GameModel> cartGames;
  final Function(GameModel) onRemoveFavorite;
  final Function(GameModel) onToggleCart;
  final VoidCallback onBack;

  const FavoritesScreen({
    super.key,
    required this.favorites,
    required this.cartGames,
    required this.onRemoveFavorite,
    required this.onToggleCart,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back,color: Colors.white,),
          onPressed: onBack,
        ),
        title: const Text("Favoriler",style: TextStyle(color: Colors.white),),
        
      ),
      body: favorites.isEmpty
          ? const Center(child: Text("Favoriler boş",style: TextStyle(color: Colors.white),))
          : ListView.builder(
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          final game = favorites[index];
          final bool isInCart = cartGames.contains(game);

          return Card(
            margin:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: Image.network(
                game.image,
                width: 50,
                fit: BoxFit.cover,
              ),
              title: Text(game.name),
              subtitle: Text(
                "${game.salePrice} ₺",
                style: const TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: Icon(
                      isInCart
                          ? Icons.shopping_cart
                          : Icons.add_shopping_cart,
                      color: Colors.black,
                      size: 24,
                    ),
                    onPressed: () {
                      onToggleCart(game);

                      ScaffoldMessenger.of(context)
                          .showSnackBar(
                        SnackBar(
                          content: Text(
                            isInCart
                                ? "Sepetten çıkarıldı"
                                : "Sepete eklendi",
                          ),
                          duration:
                          const Duration(seconds: 1),
                        ),
                      );
                    },
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.delete,
                      color: Colors.red,
                    ),
                    onPressed: () =>
                        onRemoveFavorite(game),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
