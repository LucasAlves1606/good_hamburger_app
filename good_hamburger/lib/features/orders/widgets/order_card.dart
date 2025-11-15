import 'package:flutter/material.dart';
import 'package:good_hamburger/data/models/order.dart';
import 'package:intl/intl.dart';

class OrderCard extends StatelessWidget {
  final Order order;

  const OrderCard({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final formattedDate = DateFormat('MMMd, yyyy - hh:mma').format(order.orderDate);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Order for: ${order.customerName}',
              style: textTheme.titleLarge,
            ),
            const SizedBox(height: 4),
            Text(
              formattedDate,
              style: textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
            ),
            const Divider(height: 24),
            Text(
              'Items:',
              style: textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            ...order.items.map((item) => Text('• ${item.name}')),
            const Divider(height: 24),
            _buildSummaryRow(
              context,
              'Subtotal:',
              '\$${order.subtotal.toStringAsFixed(2)}',
            ),
            _buildSummaryRow(
              context,
              'Discount:',
              '-\$${order.discountAmount.toStringAsFixed(2)}',
            ),
            _buildSummaryRow(
              context,
              'Total Paid:',
              '\$${order.total.toStringAsFixed(2)}',
              isTotal: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(
    BuildContext context,
    String label,
    String value, {
    bool isTotal = false,
  }) {
    final style = isTotal
        ? Theme.of(context).textTheme.titleMedium
        : Theme.of(context).textTheme.bodySmall;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: style),
        Text(
          value,
          style: style?.copyWith(
            fontWeight: isTotal ? FontWeight.bold : null,
          ),
        ),
      ],
    );
  }
}