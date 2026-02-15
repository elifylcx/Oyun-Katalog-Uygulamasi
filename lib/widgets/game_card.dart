import 'package:flutter/material.dart';
import '../models/game_model.dart';

class GameCard extends StatelessWidget {
  final GameModel game;
  final bool isFavorite;
  final bool isInCart;
  final VoidCallback onFavoriteToggle;
  final VoidCallback onCartToggle;
  final VoidCallback onTap;

  const GameCard({
    super.key,
    required this.game,
    required this.isFavorite,
    required this.isInCart,
    required this.onFavoriteToggle,
    required this.onCartToggle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      child: ListTile(
        leading: Image.network(
          game.image,
          width: 60,
          errorBuilder: (_, __, ___) =>
          const Icon(Icons.image_not_supported),
        ),
        title: Text(game.name),
        subtitle:
        Text("\$${game.salePrice}"),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: Icon(
                isFavorite
                    ? Icons.favorite
                    : Icons.favorite_border,
                color: Colors.red,
              ),
              onPressed: onFavoriteToggle,
            ),
            IconButton(
              icon: Icon(
                isInCart
                    ? Icons.shopping_cart
                    : Icons.add_shopping_cart,
                color: Colors.blue,
              ),
              onPressed: onCartToggle,
            ),
          ],
        ),
        onTap: onTap,
      ),
    );
  }
}
