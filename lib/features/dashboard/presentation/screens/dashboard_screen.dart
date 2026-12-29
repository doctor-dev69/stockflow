import 'package:flutter/material.dart';
import 'package:stock_flow/core/constants/app_colors.dart';
import 'package:stock_flow/features/dashboard/presentation/widgets/dashboard_header.dart';
import 'package:stock_flow/features/dashboard/presentation/widgets/recent_transactions.dart';
import 'package:stock_flow/features/dashboard/presentation/widgets/sales_overview.dart';
import 'package:stock_flow/features/dashboard/presentation/widgets/summary_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const DashboardHeader(),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.all(4.0),
                child: GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: const [
                    SummaryCard(
                      title: 'Total Sales',
                      value: '\$12,345',
                      icon: Icons.attach_money,
                      iconColor: AppColors.green,
                    ),
                    SummaryCard(
                      title: 'Total Orders',
                      value: '1,234',
                      icon: Icons.shopping_cart,
                      iconColor: AppColors.navy,
                    ),
                    SummaryCard(
                      title: 'Total Customers',
                      value: '567',
                      icon: Icons.people,
                      iconColor: AppColors.navy,
                    ),
                    SummaryCard(
                      title: 'Total Products',
                      value: '89',
                      icon: Icons.inventory_2,
                      iconColor: AppColors.navy,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.0),
                // child: SalesOverview(),
                child: Column(
                  children: [
                    SalesOverview(),
                    SizedBox(height: 20),
                    RecentTransactions(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
