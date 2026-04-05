import 'package:flutter/material.dart';

class PintoOnlineWidget extends StatelessWidget {
  const PintoOnlineWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cor = const Color(0xFF090129);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(Icons.menu, size: 35, color: cor),
          Image.asset(
            'assets/Logo UseDev.png', // ✅ mantido nome original da pasta
            height: 50,
          ),
          Row(
            children: [
              Icon(Icons.person_outline, size: 50, color: cor),
              const SizedBox(width: 15),
              Icon(
                Icons.shopping_cart_outlined,
                size: 50,
                color: cor,
              ),
            ],
          ),
        ],
      ),
    );
  }
}