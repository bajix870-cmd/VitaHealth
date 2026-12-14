import 'package:flutter/material.dart';

class BillingPaymentScreen extends StatefulWidget {
  const BillingPaymentScreen({super.key});

  @override
  State<BillingPaymentScreen> createState() => _BillingPaymentScreenState();
}

class _BillingPaymentScreenState extends State<BillingPaymentScreen> {
  static const Color teal = Color(0xFF16B8A6);
  static const Color background = Color(0xFF0B1424);
  static const Color surface = Color(0xFF121D2F);
  static const Color muted = Color(0xFF9CAFC0);

  int selectedMethod = 0;
  bool saveCard = true;

  final cardholderController = TextEditingController();
  final cardNumberController = TextEditingController();
  final expiryController = TextEditingController();
  final cvvController = TextEditingController();
  final emailController = TextEditingController();
  final promoController = TextEditingController();

  @override
  void dispose() {
    cardholderController.dispose();
    cardNumberController.dispose();
    expiryController.dispose();
    cvvController.dispose();
    emailController.dispose();
    promoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width >= 850;

    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(28),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  const SizedBox(height: 30),
                  _buildStepper(),
                  const SizedBox(height: 30),
                  if (isWide)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 7, child: _buildPaymentForm()),
                        const SizedBox(width: 25),
                        Expanded(flex: 4, child: _buildInvoice()),
                      ],
                    )
                  else
                    Column(
                      children: [
                        _buildPaymentForm(),
                        const SizedBox(height: 25),
                        _buildInvoice(),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Text('Home', style: TextStyle(color: muted, fontSize: 12)),
            Icon(Icons.chevron_right, color: muted, size: 16),
            Text('Appointments', style: TextStyle(color: muted, fontSize: 12)),
            Icon(Icons.chevron_right, color: muted, size: 16),
            Text('Payment', style: TextStyle(color: teal, fontSize: 12)),
          ],
        ),
        const SizedBox(height: 22),
        const Text(
          'Billing & Payment',
          style: TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Complete your payment securely to confirm your appointment.',
          style: TextStyle(color: muted, fontSize: 13),
        ),
      ],
    );
  }

  Widget _buildStepper() {
    final steps = [
      ('01', 'Appointment Details'),
      ('02', 'Patient Information'),
      ('03', 'Billing & Payment'),
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: List.generate(steps.length, (index) {
          final active = index == 2;

          return Expanded(
            child: Row(
              children: [
                CircleAvatar(
                  radius: 17,
                  backgroundColor: active ? teal : teal.withValues(alpha: 0.15),
                  child: Icon(
                    index < 2 ? Icons.check : Icons.payment,
                    color: active ? Colors.white : teal,
                    size: 16,
                  ),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(
                    steps[index].$2,
                    style: TextStyle(
                      color: active ? teal : muted,
                      fontSize: 11,
                      fontWeight: active ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
                if (index != 2)
                  Container(
                    width: 18,
                    height: 1,
                    color: teal.withValues(alpha: 0.4),
                    margin: const EdgeInsets.only(right: 7),
                  ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildPaymentForm() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Select Payment Method',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),

          Row(
            children: [
              _methodTab(0, 'Card', Icons.credit_card),
              const SizedBox(width: 9),
              _methodTab(1, 'Digital Wallet', Icons.account_balance_wallet),
              const SizedBox(width: 9),
              _methodTab(2, 'Insurance', Icons.health_and_safety_outlined),
            ],
          ),

          const SizedBox(height: 28),

          if (selectedMethod == 0) ...[
            _fieldLabel('Cardholder Name'),
            _input(
              cardholderController,
              'Name as shown on card',
              Icons.person_outline,
            ),
            const SizedBox(height: 19),

            _fieldLabel('Card Number'),
            _input(
              cardNumberController,
              '0000 0000 0000 0000',
              Icons.credit_card,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 19),

            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _fieldLabel('Expiry Date'),
                      _input(expiryController, 'MM / YY', Icons.calendar_month),
                    ],
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _fieldLabel('CVV'),
                      _input(
                        cvvController,
                        '123',
                        Icons.lock_outline,
                        keyboardType: TextInputType.number,
                        obscure: true,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            CheckboxListTile(
              value: saveCard,
              onChanged: (value) {
                setState(() => saveCard = value ?? false);
              },
              activeColor: teal,
              checkColor: Colors.white,
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              title: const Text(
                'Save card for future payments',
                style: TextStyle(color: muted, fontSize: 12),
              ),
            ),
          ] else if (selectedMethod == 1) ...[
            const _PaymentInfoCard(
              icon: Icons.account_balance_wallet_outlined,
              title: 'Digital Wallet',
              description: 'Digital wallet integration will be available when the payment gateway is connected.',
            ),
          ] else ...[
            const _PaymentInfoCard(
              icon: Icons.health_and_safety_outlined,
              title: 'Health Insurance',
              description: 'Insurance provider verification will be available in a future update.',
            ),
          ],

          const SizedBox(height: 28),
          const Divider(color: Colors.white12),
          const SizedBox(height: 22),

          const Text(
            'Billing Information',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 18),

          _fieldLabel('Billing Email'),
          _input(
            emailController,
            'Enter your billing email',
            Icons.email_outlined,
            keyboardType: TextInputType.emailAddress,
          ),

          const SizedBox(height: 20),

          _fieldLabel('Promo Code'),
          Row(
            children: [
              Expanded(
                child: _input(
                  promoController,
                  'Enter promo code',
                  Icons.local_offer_outlined,
                ),
              ),
              const SizedBox(width: 10),
              OutlinedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Promo code validation will be added later.',
                      ),
                    ),
                  );
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: teal,
                  side: const BorderSide(color: teal),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 17,
                  ),
                ),
                child: const Text('Apply'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _methodTab(int index, String title, IconData icon) {
    final selected = selectedMethod == index;

    return Expanded(
      child: InkWell(
        onTap: () => setState(() => selectedMethod = index),
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 4),
          decoration: BoxDecoration(
            color: selected ? teal.withValues(alpha: 0.13) : background,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: selected ? teal : Colors.white12),
          ),
          child: Column(
            children: [
              Icon(icon, color: selected ? teal : muted, size: 21),
              const SizedBox(height: 8),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: selected ? teal : muted,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInvoice() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: teal.withValues(alpha: 0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Invoice Summary',
            style: TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 22),

          const Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: Color(0xFF203C4A),
                child: Icon(Icons.person, color: teal, size: 26),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Dr. Sarah Mansour',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Cardiology Consultation',
                      style: TextStyle(color: muted, fontSize: 11),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 22),
          const Divider(color: Colors.white12),
          const SizedBox(height: 18),

          _invoiceRow('Appointment Date', 'Wed, 17'),
          const SizedBox(height: 14),
          _invoiceRow('Appointment Time', '05:30 PM'),
          const SizedBox(height: 14),
          _invoiceRow('Consultation Type', 'Video Call'),

          const SizedBox(height: 22),
          const Divider(color: Colors.white12),
          const SizedBox(height: 18),

          _invoiceRow('Consultation Fee', '\$35.00'),
          const SizedBox(height: 13),
          _invoiceRow('Service Fee', '\$0.00'),
          const SizedBox(height: 13),
          _invoiceRow('Discount', '\$0.00'),

          const SizedBox(height: 20),
          const Divider(color: Colors.white12),
          const SizedBox(height: 20),

          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total Amount',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '\$35.00',
                style: TextStyle(
                  color: teal,
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 25),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _confirmPayment,
              style: ElevatedButton.styleFrom(
                backgroundColor: teal,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 17),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.lock_outline, size: 17),
                  SizedBox(width: 9),
                  Text(
                    'Pay \$35.00 & Confirm',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 17),

          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.shield_outlined, color: muted, size: 15),
              SizedBox(width: 7),
              Flexible(
                child: Text(
                  'Your payment information is protected.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: muted, fontSize: 10),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _confirmPayment() {
    if (selectedMethod == 0) {
      if (cardholderController.text.trim().isEmpty ||
          cardNumberController.text.trim().isEmpty ||
          expiryController.text.trim().isEmpty ||
          cvvController.text.trim().isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please complete your card information.'),
          ),
        );
        return;
      }
    }

    if (emailController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your billing email.')),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Payment gateway is not connected yet. No payment was processed.',
        ),
      ),
    );
  }

  Widget _fieldLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _input(
    TextEditingController controller,
    String hint,
    IconData icon, {
    TextInputType keyboardType = TextInputType.text,
    bool obscure = false,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscure,
      style: const TextStyle(color: Colors.white, fontSize: 12),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: muted, fontSize: 11),
        prefixIcon: Icon(icon, color: muted, size: 18),
        filled: true,
        fillColor: background,
        contentPadding: const EdgeInsets.all(15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(9),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _invoiceRow(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Text(
            title,
            style: const TextStyle(color: muted, fontSize: 11),
          ),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

class _PaymentInfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _PaymentInfoCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: const Color(0xFF0B1424),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        children: [
          Icon(icon, color: const Color(0xFF16B8A6), size: 38),
          const SizedBox(height: 15),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 9),
          Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF9CAFC0),
              fontSize: 12,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
