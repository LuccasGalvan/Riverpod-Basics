import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_basics/providers/cart_provider.dart';

class CartScreen extends ConsumerStatefulWidget {
  const CartScreen({super.key});

  @override
  ConsumerState<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends ConsumerState<CartScreen> {
  bool showCoupon = true;

  @override
  Widget build(BuildContext context) {
    final cartProducts = ref.watch(cartProvider);
    final total = ref.watch(cartTotalProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Your Cart'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          children: [
            Expanded(
              child: cartProducts.isEmpty
                  ? const Center(child: Text('Time to start shopping!'))
                  : ListView.separated(
                      itemCount: cartProducts.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final product = cartProducts.elementAt(index);
                        return Row(
                          children: [
                            Image.asset(product.image, width: 60, height: 60),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                product.title,
                              ),
                            ),
                            Text('€${product.price}'),
                          ],
                        );
                      },
                    ),
            ),

            if (cartProducts.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text('Total price: €$total'),
            ],
          ],
        ),
      ),
    );
  }
}
