import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:epo_design/widgets/buy_credits_dialog.dart';
import 'package:epo_design/widgets/sell_credits_dialog.dart';

class CarbonTradesDashboard extends StatefulWidget {
  const CarbonTradesDashboard({super.key});

  @override
  State<CarbonTradesDashboard> createState() => _CarbonTradesDashboardState();
}

class _CarbonTradesDashboardState extends State<CarbonTradesDashboard> {
  int selectedPeriod = 30; // 30 days by default

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF507d54),
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: const Color(0xFF507d54),
        title: const Text(
          'Carbon Credits Dashboard',
          style: TextStyle(color: Colors.white),
        ),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Stats Cards Row
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    'Total Credits',
                    '2,450',
                    'Available for trading',
                    Icons.account_balance,
                    Colors.black,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatCard(
                    'Current Value',
                    '\$112,525',
                    'Up 8.2% this month',
                    Icons.trending_up,
                    Colors.blue,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Price Chart Section
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Price History',
                    style: TextStyle(
                      color: Color(0xFF507d54),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Time Period Selector
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildPeriodButton('7D', 7),
                      _buildPeriodButton('30D', 30),
                      _buildPeriodButton('3M', 90),
                      _buildPeriodButton('1Y', 365),
                    ],
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 200,
                    child: LineChart(_mainChart()),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Recent Transactions
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white, // Changed from Color(0xFF232B39)
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Recent Transactions',
                    style: TextStyle(
                      color: Color(0xFF507d54), // Changed from Colors.white
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildTransactionItem(
                    'Bought',
                    '150 Credits',
                    '\$6,750',
                    DateTime.now().subtract(const Duration(hours: 2)),
                    true,
                  ),
                  _buildTransactionItem(
                    'Sold',
                    '300 Credits',
                    '\$13,200',
                    DateTime.now().subtract(const Duration(days: 1)),
                    false,
                  ),
                  _buildTransactionItem(
                    'Bought',
                    '75 Credits',
                    '\$3,375',
                    DateTime.now().subtract(const Duration(days: 2)),
                    true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Quick Actions
            Row(
              children: [
                Expanded(
                  child: _buildActionButton(
                    'Buy Credits',
                    Icons.add_circle_outline,
                    const Color(0xFF1FE374),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildActionButton(
                    'Sell Credits',
                    Icons.remove_circle_outline,
                    Colors.red,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 40),

            // Footer
            Container(
              padding: const EdgeInsets.all(20),
              child: const Text(
                'EPO - Growing the future vertically',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushNamed(context, '/home');
              break;
            case 1:
              Navigator.pushNamed(context, '/ecommerce');
              break;
            case 2:
              // Already on Trades
              break;
            case 3:
              Navigator.pushNamed(context, '/iot');
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, color: Color(0xFF507d54)),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart, color: Color(0xFF507d54)),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.currency_bitcoin, color: Color(0xFF507d54)),
            label: 'Trades',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.sensors, color: Color(0xFF507d54)),
            label: 'IoT',
          ),
        ],
        selectedItemColor: const Color(0xFF507d54),
        unselectedItemColor: const Color(0xFF507d54),
        backgroundColor: Colors.white,
        selectedLabelStyle: const TextStyle(
          color: Color(0xFF507d54),
          fontWeight: FontWeight.bold,
        ),
        unselectedLabelStyle: const TextStyle(
          color: Color(0xFF507d54),
        ),
        type: BottomNavigationBarType.fixed,
      ),
    );
  }

  Widget _buildStatCard(String title, String value, String subtitle, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 24),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.black54,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              color: Colors.black45,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPeriodButton(String text, int days) {
    final isSelected = selectedPeriod == days;
    return GestureDetector(
      onTap: () => setState(() => selectedPeriod = days),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF507d54) : const Color(0xFF507d54).withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFF507d54)),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black54,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  LineChartData _mainChart() {
    return LineChartData(
      gridData: FlGridData(show: false),
      titlesData: FlTitlesData(show: false),
      borderData: FlBorderData(show: false),
      minX: 0,
      maxX: 6,
      minY: 0,
      maxY: 6,
      lineBarsData: [
        LineChartBarData(
          spots: const [
            FlSpot(0, 3),
            FlSpot(1, 2),
            FlSpot(2, 4),
            FlSpot(3, 3),
            FlSpot(4, 5),
            FlSpot(5, 3),
            FlSpot(6, 4),
          ],
          isCurved: true,
          color: const Color(0xFF507d54),
          barWidth: 3,
          isStrokeCapRound: true,
          dotData: FlDotData(show: false),
          belowBarData: BarAreaData(
            show: true,
            color: Colors.black.withOpacity(0.1),
          ),
        ),
      ],
    );
  }

  Widget _buildTransactionItem(String type, String amount, String value, DateTime date, bool isBuy) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.black12)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isBuy ? const Color(0xFF507d54).withOpacity(0.2) : Colors.red.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              isBuy ? Icons.add_circle_outline : Icons.remove_circle_outline,
              color: isBuy ? const Color(0xFF507d54) : Colors.red,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$type $amount',
                  style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  _formatDate(date),
                  style: const TextStyle(
                    color: Colors.black45,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: isBuy ? const Color(0xFF507d54) : Colors.red,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(String text, IconData icon, Color color) {
    return ElevatedButton(
      onPressed: () {
        if (text == 'Sell Credits') {
          showDialog(context: context, builder: (_) => const SellCreditsDialog());
        } else if (text == 'Buy Credits') {
          showDialog(context: context, builder: (_) => const BuyCreditsDialog());
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: color.withOpacity(0.1),
        foregroundColor: color,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: color),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon),
          const SizedBox(width: 8),
          Text(text),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}