import 'package:flutter/material.dart';
import '../models/game_model.dart';

class DetailScreen extends StatefulWidget {
  final GameModel game;
  final Function(GameModel) onToggleCart;
  final bool isInitiallyInCart;

  const DetailScreen({
    super.key,
    required this.game,
    required this.onToggleCart,
    required this.isInitiallyInCart,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {

  late bool isInCart;

  @override
  void initState() {
    super.initState();
    isInCart = widget.isInitiallyInCart;
  }

  void handleCart() {
    widget.onToggleCart(widget.game);

    setState(() {
      isInCart = !isInCart;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(

        content: Text(
          isInCart
              ? "Sepete eklendi"
              : "Sepetten çıkarıldı",
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          color: Colors.white,
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(widget.game.name,style: TextStyle(color: Colors.white),),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Image.network(
              widget.game.image,
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    widget.game.name,
                    style: const TextStyle(
                      color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "${widget.game.salePrice} ₺",
                    style: const TextStyle(
                      fontSize: 20,
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(
                    "Normal Fiyat: ${widget.game.normalPrice} ₺",
                    style: const TextStyle(
                      decoration: TextDecoration.lineThrough,
                      color: Colors.grey,
                    ),
                  ),

                  Text(
                    "İndirim: ${widget.game.savings}",
                    style: const TextStyle(color: Colors.red),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "Açıklama",
                    style: TextStyle(
                      color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    "Bu oyun aksiyon dolu bir macera sunar. "
                        "Gelişmiş grafikler, sürükleyici hikaye ve "
                        "çevrimiçi çok oyunculu mod ile saatlerce "
                        "oynayabileceğiniz bir deneyim yaşarsınız.",
                    style: TextStyle(height: 1.5,color: Colors.white),
                  ),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isInCart ? Colors.yellow: Colors.yellow,
                        foregroundColor: Colors.black,
                      ),
                      onPressed: handleCart,
                      child: Text(
                        isInCart
                            ? "Sepetten Çıkar"
                            : "Sepete Ekle",
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
