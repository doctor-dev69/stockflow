import 'package:flutter/material.dart';
import 'package:stock_flow/core/constants/app_colors.dart';

class RecentTransactions extends StatelessWidget {
  const RecentTransactions({super.key});

  static const List<Map<String, dynamic>> transaction = [
    {
      "productName": "Product A",
      "transactionId": "#123456",
      "date": "2023-09-01",
      "amount": "\$100.00",
      "status": "Completed",
      "iconcolor": AppColors.green,
    },
    {
      "productName": "Product B",
      "transactionId": "#123457",
      "date": "2023-09-02",
      "amount": "\$50.00",
      "status": "Pending",
      "iconcolor": AppColors.orange,
    },
    {
      "productName": "Product C",
      "transactionId": "#123458",
      "date": "2023-09-03",
      "amount": "\$75.00",
      "status": "Failed",
      "iconcolor": AppColors.error,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Recent Transactions",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {
                    // Handle view all button press
                  },
                  child: Text(
                    "View All",
                    style: TextStyle(color: AppColors.green),
                  ),
                ),
              ],
            ),
            ...List.generate(transaction.length, (index) {
              final t = transaction[index];

              return Column(
                children: [
                  TransactionRow(
                    productName: t['productName'],
                    transactionId: t['transactionId'],
                    date: t['date'],
                    amount: t['amount'],
                    status: t['status'],
                    iconcolor: t['iconcolor'],
                  ),
                  if (index != transaction.length - 1)
                    const Divider(color: AppColors.border),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }
}

class TransactionRow extends StatelessWidget {
  final String productName;
  final String transactionId;
  final String date;
  final String amount;
  final String status;
  final Color iconcolor;

  const TransactionRow({
    super.key,
    required this.productName,
    required this.transactionId,
    required this.date,
    required this.amount,
    required this.status,
    required this.iconcolor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: iconcolor.withValues(alpha: 0.1),
            child: Icon(Icons.shopping_bag, color: iconcolor),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        productName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.navy,
                        ),
                      ),
                    ),
                    Text(
                      amount,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.navy,
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '$transactionId • $date',
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    Text(
                      status,
                      style: TextStyle(
                        fontSize: 14,
                        color: iconcolor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
