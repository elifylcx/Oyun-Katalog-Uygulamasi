import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import '../models/game_model.dart';
import '../services/game_services.dart';
import 'favorites_screen.dart';
import 'cart_screen.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  List<GameModel> allGames = [];
  List<GameModel> filteredGames = [];
  List<GameModel> favoriteGames = [];
  List<GameModel> cartGames = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadGames();
  }

  Future<void> loadGames() async {
    final games = await GameServices().fetchGames();
    setState(() {
      allGames = games;
      filteredGames = games;
      isLoading = false;
    });
  }

  void searchGame(String query) {
    setState(() {
      filteredGames = allGames
          .where((game) =>
          game.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  void toggleFavorite(GameModel game) {
    setState(() {
      if (favoriteGames.contains(game)) {
        favoriteGames.remove(game);
      } else {
        favoriteGames.add(game);
      }
    });
  }

  void toggleCart(GameModel game) {
    setState(() {
      if (cartGames.contains(game)) {
        cartGames.remove(game);
      } else {
        cartGames.add(game);
      }
    });
  }

  Widget buildHome() {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return SafeArea(   // 👈 ÖNEMLİ
      child: Column(
        children: [

          // SEARCH
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
            child: TextField(
              onChanged: searchGame,
              decoration: InputDecoration(
                hintText: "Oyun ara...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey.shade200,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 2),
            child: Row(
              children: [
                const Icon(Icons.local_fire_department, color: Colors.red,size: 35,),
                const SizedBox(width: 6),
                const Text(
                  "CheapShark İle Oyun Fırsatları",
                  style: TextStyle(
                  color: Colors.white60,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                "assets/kapak.jpg",
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(height: 20),
          Center(
            child:Container(
              width: 250,
                height: 1,
              color: Colors.red,
            ),
          ),
          const SizedBox(height: 15),
          // GRID
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: filteredGames.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 0.63,
                crossAxisSpacing: 8,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (context, index) {
                final game = filteredGames[index];
                final isFav = favoriteGames.contains(game);
                final isInCart = cartGames.contains(game);

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailScreen(
                          game: game,
                          onToggleCart: toggleCart,
                          isInitiallyInCart: isInCart,
                        )

                      ),
                    );
                  },
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [

                        Expanded(
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(12)),
                            child: Image.network(
                              game.image,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(6),
                          child: Column(
                            children: [
                              Text(
                                game.name,
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w500),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "${game.salePrice} ₺",
                                style: const TextStyle(
                                    color: Colors.green,
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            IconButton(
                              onPressed: () => toggleFavorite(game),
                              icon: Icon(
                                favoriteGames.contains(game)
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                size: 25,
                                color: Colors.red,
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                toggleCart(game);

                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      isInCart
                                          ? "Sepetten çıkarıldı"
                                          : "Sepete eklendi",
                                    ),
                                    duration: const Duration(seconds: 1),
                                  ),
                                );
                              },
                              icon: Icon(
                                isInCart
                                    ? Icons.shopping_cart
                                    : Icons.add_shopping_cart,
                                color: Colors.black,
                                size: 24,
                              ),
                            ),

                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget body;

    if (currentIndex == 0) {
      body = buildHome();
    } else if (currentIndex == 1) {
      body = FavoritesScreen(
        favorites: favoriteGames,
        cartGames: cartGames,
        onRemoveFavorite: toggleFavorite,
        onToggleCart: toggleCart,
        onBack: () {
          setState(() {
            currentIndex = 0;
          });
        },
      );

    } else {
      body = CartScreen(
        cartGames: cartGames,
        onRemove: toggleCart,
        onBack: () {
          setState(() {
            currentIndex = 0; //
          });
        },
      );

    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: body,
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Colors.transparent,
        color: Colors.black,
        buttonBackgroundColor: Colors.lightGreen,
        height: 60,
        index: currentIndex,
        animationDuration: const Duration(milliseconds: 400),
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: const [
          Icon(Icons.home, color: Colors.white),
          Icon(Icons.favorite, color: Colors.deepOrangeAccent),
          Icon(Icons.shopping_cart, color: Colors.white),
        ],
      ),

    );
  }
}
