import 'package:flutter/material.dart';
import '../widgets/game_card.dart';
import '../dialogs/processing_dialog.dart';

class TopUpPage extends StatefulWidget {
  const TopUpPage({super.key});

  @override
  State<TopUpPage> createState() => _TopUpPageState();
}

class _TopUpPageState extends State<TopUpPage> {
  String? selectedGame;
  final TextEditingController userIdController = TextEditingController();
  String? selectedDiamond;

  @override
  void dispose() {
    userIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.blue.shade900,
              Colors.green.shade800,
              Colors.blue.shade700,
            ],
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildHeader(),
              _buildMainHeader(),
              _buildGameCardsSection(),
              const SizedBox(height: 40),
              if (selectedGame != null) _buildTopUpSection(),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildFooter(),
    );
  }

  Widget _buildHeader() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue.shade900, Colors.blue.shade800],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '🎮 TOPUP NOLIMIT',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Platform Top Up Game Terpercaya',
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: Colors.green.shade200),
                ),
              ],
            ),
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.lime.shade400,
              ),
              padding: const EdgeInsets.all(12),
              child: Icon(
                Icons.account_balance_wallet,
                color: Colors.blue.shade900,
                size: 28,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMainHeader() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          const SizedBox(height: 12),
          Text(
            'Pilih Game Favorit Anda',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Dapatkan bonus spesial untuk setiap pembelian',
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(color: Colors.green.shade200),
          ),
        ],
      ),
    );
  }

  Widget _buildGameCardsSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'POPULER',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Colors.lime.shade300,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 16),
          // Responsive grid-like layout: Wrap will move cards to next line
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              GameCard(
                gameName: 'Free Fire',
                icon: Icons.local_fire_department,
                imageAsset: 'assets/images/freefire.jpg',
                color: Colors.orange,
                isSelected: selectedGame == 'Free Fire',
                onTap: () {
                  setState(() {
                    selectedGame = 'Free Fire';
                    selectedDiamond = null;
                    userIdController.clear();
                  });
                },
              ),
              GameCard(
                gameName: 'Mobile Legends',
                icon: Icons.sports_esports,
                imageAsset: 'assets/images/ml.jpg',
                color: Colors.purple,
                isSelected: selectedGame == 'Mobile Legends',
                onTap: () {
                  setState(() {
                    selectedGame = 'Mobile Legends';
                    selectedDiamond = null;
                    userIdController.clear();
                  });
                },
              ),
              GameCard(
                gameName: 'Roblox',
                icon: Icons.games,
                imageAsset: 'assets/images/roblox.jpg',
                color: Colors.red,
                isSelected: selectedGame == 'Roblox',
                onTap: () {
                  setState(() {
                    selectedGame = 'Roblox';
                    selectedDiamond = null;
                    userIdController.clear();
                  });
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTopUpSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.green.shade800, Colors.blue.shade700],
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.lime.shade300, width: 2),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Top Up $selectedGame',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            // Input ID Pemain
            Text(
              'ID Pemain',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Colors.green.shade200),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: userIdController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Masukkan ID $selectedGame Anda',
                hintStyle: TextStyle(color: Colors.white54),
                filled: true,
                fillColor: Colors.white.withOpacity(0.1),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.lime.shade300),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.lime.shade300),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.lime.shade400, width: 2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Pilih Diamond
            Text(
              'Pilih Jumlah Diamond',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Colors.green.shade200),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _buildDiamondButton('100 Diamond'),
                _buildDiamondButton('150 Diamond'),
                _buildDiamondButton('200 Diamond'),
              ],
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      userIdController.text.isNotEmpty &&
                          selectedDiamond != null
                      ? Colors.lime.shade400
                      : Colors.grey,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed:
                    userIdController.text.isNotEmpty && selectedDiamond != null
                    ? () => _showPaymentMethodDialog()
                    : null,
                child: Text(
                  'LANJUTKAN',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDiamondButton(String label) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedDiamond = label;
        });
      },
      child: Container(
        decoration: BoxDecoration(
          gradient: selectedDiamond == label
              ? LinearGradient(
                  colors: [Colors.lime.shade300, Colors.green.shade400],
                )
              : LinearGradient(
                  colors: [Colors.green.shade600, Colors.blue.shade600],
                ),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selectedDiamond == label
                ? Colors.lime.shade200
                : Colors.transparent,
            width: 2,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  void _showPaymentMethodDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => PaymentMethodDialog(
        gameName: selectedGame!,
        userId: userIdController.text,
        diamond: selectedDiamond!,
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue.shade900, Colors.blue.shade800],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 15,
            offset: const Offset(0, -8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildCompactFooterItem(Icons.security, 'Aman', 'Terpercaya'),
                _buildCompactFooterItem(Icons.flash_on, 'Instan', '24/7'),
                _buildCompactFooterItem(
                  Icons.support_agent,
                  'Support',
                  'Responsif',
                ),
              ],
            ),
            const SizedBox(height: 10),
            Container(height: 1, color: Colors.green.shade300.withOpacity(0.3)),
            const SizedBox(height: 8),
            Column(
              children: [
                Text(
                  '© 2024 TOPUP NOLIMIT. All rights reserved.',
                  style: Theme.of(
                    context,
                  ).textTheme.labelSmall?.copyWith(color: Colors.white70),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 6),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildFooterLink('Kebijakan Privasi'),
                      const SizedBox(width: 12),
                      _buildFooterLink('Syarat & Ketentuan'),
                      const SizedBox(width: 12),
                      _buildFooterLink('Hubungi Kami'),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompactFooterItem(IconData icon, String label, String subtitle) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.lime.shade400.withOpacity(0.2),
          ),
          padding: const EdgeInsets.all(8),
          child: Icon(icon, color: Colors.lime.shade400, size: 18),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 10,
          ),
        ),
        Text(
          subtitle,
          style: TextStyle(color: Colors.green.shade200, fontSize: 8),
        ),
      ],
    );
  }

  Widget _buildFooterLink(String text) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$text - Coming Soon'),
            backgroundColor: Colors.blue.shade700,
          ),
        );
      },
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFFB0E0E6),
          fontSize: 10,
          decoration: TextDecoration.underline,
        ),
      ),
    );
  }
}

class PaymentMethodDialog extends StatefulWidget {
  final String gameName;
  final String userId;
  final String diamond;

  const PaymentMethodDialog({
    super.key,
    required this.gameName,
    required this.userId,
    required this.diamond,
  });

  @override
  State<PaymentMethodDialog> createState() => _PaymentMethodDialogState();
}

class _PaymentMethodDialogState extends State<PaymentMethodDialog> {
  String? selectedPayment;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue.shade900, Colors.green.shade800],
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.5),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Pilih Metode Pembayaran',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Total: ${widget.diamond}',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: Colors.green.shade200),
              ),
              const SizedBox(height: 20),
              _buildPaymentOption(
                'gopay',
                'GoPay',
                Icons.account_balance_wallet,
              ),
              _buildPaymentOption('dana', 'DANA', Icons.card_giftcard),
              _buildPaymentOption('shopepay', 'ShopeePay', Icons.shopping_cart),
              _buildPaymentOption('qris', 'QRIS', Icons.qr_code_2),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey.shade700,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () => Navigator.pop(context),
                      child: const Text(
                        'Batal',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: selectedPayment != null
                            ? Colors.lime.shade400
                            : Colors.grey,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: selectedPayment != null
                          ? () => _showConfirmationDialog()
                          : null,
                      child: const Text(
                        'Lanjutkan',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentOption(String value, String label, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedPayment = value;
          });
        },
        child: Container(
          decoration: BoxDecoration(
            gradient: selectedPayment == value
                ? LinearGradient(
                    colors: [Colors.lime.shade300, Colors.green.shade400],
                  )
                : LinearGradient(
                    colors: [
                      Colors.blue.shade800.withOpacity(0.5),
                      Colors.green.shade700.withOpacity(0.5),
                    ],
                  ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selectedPayment == value
                  ? Colors.lime.shade200
                  : Colors.transparent,
              width: 2,
            ),
          ),
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.2),
                ),
                padding: const EdgeInsets.all(10),
                child: Icon(icon, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  label,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              if (selectedPayment == value)
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  padding: const EdgeInsets.all(4),
                  child: const Icon(Icons.check, color: Colors.black, size: 16),
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _showConfirmationDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => ConfirmationDialog(
        gameName: widget.gameName,
        userId: widget.userId,
        diamond: widget.diamond,
        paymentMethod: selectedPayment!,
      ),
    );
  }
}

class ConfirmationDialog extends StatelessWidget {
  final String gameName;
  final String userId;
  final String diamond;
  final String paymentMethod;

  const ConfirmationDialog({
    super.key,
    required this.gameName,
    required this.userId,
    required this.diamond,
    required this.paymentMethod,
  });

  String _getPaymentMethodLabel() {
    const labels = {
      'gopay': 'GoPay',
      'dana': 'DANA',
      'shopepay': 'ShopeePay',
      'qris': 'QRIS',
    };
    return labels[paymentMethod] ?? paymentMethod;
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue.shade900, Colors.green.shade800],
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.5),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Konfirmasi Top Up',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            Container(
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.lime.shade300.withOpacity(0.5),
                  width: 2,
                ),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildConfirmationRow('Game', gameName),
                  const SizedBox(height: 12),
                  _buildConfirmationRow('ID Pemain', userId),
                  const SizedBox(height: 12),
                  _buildConfirmationRow('Diamond', diamond),
                  const SizedBox(height: 12),
                  _buildConfirmationRow('Pembayaran', _getPaymentMethodLabel()),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Pastikan data sudah benar sebelum melanjutkan',
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: Colors.green.shade200),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey.shade700,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: const Text(
                      'Kembali',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.lime.shade400,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.pop(context);
                      _showProcessingDialog(context);
                    },
                    child: const Text(
                      'Konfirmasi',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConfirmationRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  void _showProcessingDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) =>
          ProcessingDialog(gameName: gameName, diamond: diamond),
    );
  }
}
