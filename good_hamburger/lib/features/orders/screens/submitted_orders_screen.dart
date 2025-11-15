import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:good_hamburger/features/orders/providers/order_provider.dart';
import 'package:good_hamburger/features/orders/widgets/order_card.dart';

class SubmittedOrdersScreen extends ConsumerWidget {
  const SubmittedOrdersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orders = ref.watch(orderProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Submitted Orders'),
      ),
      body: orders.isEmpty
          ? const Center(
              child: Text(
                'You have no submitted orders yet.',
                style: TextStyle(fontSize: 18, color: Color.fromARGB(255, 0, 0, 0)),
              ),
            )
          : ListView.builder(
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                return OrderCard(order: order);
              },
            ),
    );
  }
}