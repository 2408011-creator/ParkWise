
import 'dart:async';
import 'package:flutter/material.dart';

const Color navy = Color(0xFF123B70);
const Color blue = Color(0xFF1976D2);
const Color skyBlue = Color(0xFF81D4FA);
const Color lightBlue = Color(0xFFEAF6FF);
const Color white = Colors.white;
const Color green = Color(0xFF2EAD69);
const Color red = Color(0xFFE05252);

void main() {
  runApp(const ParkWiseApp());
}

// --------------------------------------------------
// APP
// --------------------------------------------------

class ParkWiseApp extends StatelessWidget {
  const ParkWiseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ParkWise',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: lightBlue,
        colorScheme: ColorScheme.fromSeed(
          seedColor: navy,
          primary: navy,
          secondary: skyBlue,
        ),
      ),
      home: const ParkWiseSplash(),
    );
  }
}

// --------------------------------------------------
// LOGO
// --------------------------------------------------

Widget parkWiseLogo({double size = 52}) {
  return Image.asset(
    'assets/images/logo.png',
    height: size,
    width: size,
    fit: BoxFit.contain,
  );
}

// --------------------------------------------------
// SPLASH SCREEN
// --------------------------------------------------

class ParkWiseSplash extends StatefulWidget {
  const ParkWiseSplash({super.key});

  @override
  State<ParkWiseSplash> createState() => _ParkWiseSplashState();
}

class _ParkWiseSplashState extends State<ParkWiseSplash> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const MainScreen(),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightBlue,
      body: Center(
        child: Container(
          width: double.infinity,
          margin: const EdgeInsets.symmetric(horizontal: 25),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: white,
            borderRadius: BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                color: blue.withValues(alpha: 0.12),
                blurRadius: 20,
                spreadRadius: 2,
              ),
            ],
          ),
          child: parkWiseLogo(size: 150),
        ),
      ),
    );
  }
}

// --------------------------------------------------
// MAIN NAVIGATION
// --------------------------------------------------

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  final List<bool> slotAvailability = [
    true,
    false,
    true,
    false,
    true,
    true,
  ];

  String ticketNumber = '';
  String paymentMethod = 'UPI';
  bool paymentCompleted = false;

  int get availableSlots =>
      slotAvailability.where((slot) => slot).length;

  void openPage(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(
        availableSlots: availableSlots,
        onViewSlots: () => openPage(1),
        onGoToPayment: () => openPage(2),
      ),
      SlotsPage(
        slots: slotAvailability,
      ),
      PaymentPage(
        ticketNumber: ticketNumber,
        paymentMethod: paymentMethod,
        paymentCompleted: paymentCompleted,
        onTicketChanged: (value) {
          setState(() {
            ticketNumber = value;
            paymentCompleted = false;
          });
        },
        onPaymentMethodChanged: (value) {
          setState(() {
            paymentMethod = value;
          });
        },
        onScanTicket: () {
          setState(() {
            ticketNumber = 'PW1024';
            paymentCompleted = false;
          });

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Demo ticket detected: PW1024'),
            ),
          );
        },
        onPayment: () {
          if (ticketNumber.trim().isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'Please scan or enter your ticket number.',
                ),
              ),
            );
            return;
          }

          setState(() {
            paymentCompleted = true;
          });

          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: const Text('Payment Successful!'),
                content: Text(
                  'Ticket: $ticketNumber\n'
                  'Amount: ₹60\n'
                  'Method: $paymentMethod',
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text('Done'),
                  ),
                ],
              );
            },
          );
        },
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFDDF3FF),
        surfaceTintColor: const Color(0xFFDDF3FF),
        elevation: 1,
        toolbarHeight: 85,
        automaticallyImplyLeading: false,
        titleSpacing: 18,
        title: Align(
          alignment: Alignment.centerLeft,
          child: Image.asset(
            'assets/images/logo.png',
            height: 68,
            width: 190,
            fit: BoxFit.contain,
            alignment: Alignment.centerLeft,
          ),
        ),
      ),
      body: pages[selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        backgroundColor: white,
        indicatorColor: skyBlue.withValues(alpha: 0.4),
        onDestinationSelected: openPage,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.local_parking_outlined),
            selectedIcon: Icon(Icons.local_parking),
            label: 'Slots',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long),
            label: 'Ticket & Pay',
          ),
        ],
      ),
    );
  }
}

// --------------------------------------------------
// HOME PAGE
// --------------------------------------------------

class HomePage extends StatelessWidget {
  final int availableSlots;
  final VoidCallback onViewSlots;
  final VoidCallback onGoToPayment;

  const HomePage({
    super.key,
    required this.availableSlots,
    required this.onViewSlots,
    required this.onGoToPayment,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [navy, blue],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Welcome to ParkWise',
                  style: TextStyle(
                    color: white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Smart parking made simple.',
                  style: TextStyle(
                    color: skyBlue,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 25),
                Row(
                  children: [
                    const Icon(
                      Icons.local_parking,
                      color: white,
                      size: 40,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        '$availableSlots / 6 Slots Available',
                        style: const TextStyle(
                          color: white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          const Text(
            'Quick Access',
            style: TextStyle(
              color: navy,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: quickCard(
                  icon: Icons.grid_view,
                  title: 'Slot Availability',
                  subtitle: 'Check empty slots',
                  onTap: onViewSlots,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: quickCard(
                  icon: Icons.qr_code_scanner,
                  title: 'Ticket & Payment',
                  subtitle: 'Scan and pay',
                  onTap: onGoToPayment,
                ),
              ),
            ],
          ),
          const SizedBox(height: 25),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.directions_car,
                  color: blue,
                  size: 35,
                ),
                SizedBox(height: 12),
                Text(
                  'Walk-in Parking',
                  style: TextStyle(
                    color: navy,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'No advance booking required. '
                  'Parking is available on a first-come, '
                  'first-served basis.',
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: skyBlue.withValues(alpha: 0.25),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.access_time,
                  color: navy,
                  size: 30,
                ),
                SizedBox(width: 15),
                Expanded(
                  child: Text(
                    'Parking fee: ₹60 per ticket',
                    style: TextStyle(
                      color: navy,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// --------------------------------------------------
// QUICK ACCESS CARD
// --------------------------------------------------

Widget quickCard({
  required IconData icon,
  required String title,
  required String subtitle,
  required VoidCallback onTap,
}) {
  return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(20),
    child: Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: blue,
            size: 35,
          ),
          const SizedBox(height: 15),
          Text(
            title,
            style: const TextStyle(
              color: navy,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: const TextStyle(
              color: Colors.black54,
              fontSize: 13,
            ),
          ),
        ],
      ),
    ),
  );
}

// --------------------------------------------------
// SLOT AVAILABILITY PAGE
// --------------------------------------------------

class SlotsPage extends StatelessWidget {
  final List<bool> slots;

  const SlotsPage({
    super.key,
    required this.slots,
  });

  @override
  Widget build(BuildContext context) {
    final available = slots.where((slot) => slot).length;

    final slotNames = [
      'A1',
      'A2',
      'A3',
      'B1',
      'B2',
      'B3',
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Slot Availability',
            style: TextStyle(
              color: navy,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '$available out of 6 parking slots are available',
            style: const TextStyle(
              color: Colors.black54,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 25),
          Row(
            children: [
              legendBox(green, 'Available'),
              const SizedBox(width: 20),
              legendBox(red, 'Occupied'),
            ],
          ),
          const SizedBox(height: 25),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: slots.length,
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 1.1,
            ),
            itemBuilder: (context, index) {
              final isAvailable = slots[index];

              return Container(
                decoration: BoxDecoration(
                  color: isAvailable
                      ? green.withValues(alpha: 0.12)
                      : red.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isAvailable ? green : red,
                    width: 2,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.local_parking,
                      size: 45,
                      color: isAvailable ? green : red,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Slot ${slotNames[index]}',
                      style: const TextStyle(
                        color: navy,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      isAvailable ? 'Available' : 'Occupied',
                      style: TextStyle(
                        color: isAvailable ? green : red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          const Text(
            'Walk-in parking only. Slots are filled on a '
            'first-come, first-served basis.',
            style: TextStyle(
              color: Colors.black54,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

// --------------------------------------------------
// SLOT LEGEND
// --------------------------------------------------

Widget legendBox(Color color, String text) {
  return Row(
    children: [
      Container(
        height: 14,
        width: 14,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(4),
        ),
      ),
      const SizedBox(width: 8),
      Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.w500,
        ),
      ),
    ],
  );
}

// --------------------------------------------------
// TICKET & PAYMENT PAGE
// --------------------------------------------------

class PaymentPage extends StatelessWidget {
  final String ticketNumber;
  final String paymentMethod;
  final bool paymentCompleted;
  final ValueChanged<String> onTicketChanged;
  final ValueChanged<String> onPaymentMethodChanged;
  final VoidCallback onScanTicket;
  final VoidCallback onPayment;

  const PaymentPage({
    super.key,
    required this.ticketNumber,
    required this.paymentMethod,
    required this.paymentCompleted,
    required this.onTicketChanged,
    required this.onPaymentMethodChanged,
    required this.onScanTicket,
    required this.onPayment,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Ticket & Payment',
            style: TextStyle(
              color: navy,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Scan your ticket or enter the ticket number.',
            style: TextStyle(
              color: Colors.black54,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 25),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: white,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.qr_code_2,
                  size: 120,
                  color: navy,
                ),
                const SizedBox(height: 10),
                const Text(
                  'Parking Ticket QR',
                  style: TextStyle(
                    color: navy,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Use the scan button to simulate ticket scanning.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black54,
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: onScanTicket,
                    icon: const Icon(Icons.qr_code_scanner),
                    label: const Text('Scan Ticket'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: navy,
                      foregroundColor: white,
                      padding: const EdgeInsets.all(15),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            key: ValueKey(ticketNumber),
            onChanged: onTicketChanged,
            controller: TextEditingController(
              text: ticketNumber,
            )..selection = TextSelection.collapsed(
                offset: ticketNumber.length,
              ),
            decoration: InputDecoration(
              labelText: 'Enter Ticket Number',
              hintText: 'Example: PW1024',
              prefixIcon: const Icon(Icons.confirmation_number),
              filled: true,
              fillColor: white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
          ),
          const SizedBox(height: 25),
          const Text(
            'Parking Fee',
            style: TextStyle(
              color: navy,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Parking Ticket',
                  style: TextStyle(fontSize: 16),
                ),
                Text(
                  '₹60',
                  style: TextStyle(
                    color: navy,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          const Text(
            'Select Payment Method',
            style: TextStyle(
              color: navy,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: paymentOption(
                  title: 'UPI',
                  icon: Icons.account_balance,
                  selected: paymentMethod == 'UPI',
                  onTap: () => onPaymentMethodChanged('UPI'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: paymentOption(
                  title: 'Card',
                  icon: Icons.credit_card,
                  selected: paymentMethod == 'Card',
                  onTap: () => onPaymentMethodChanged('Card'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 25),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: paymentCompleted ? null : onPayment,
              style: ElevatedButton.styleFrom(
                backgroundColor: blue,
                foregroundColor: white,
                padding: const EdgeInsets.all(18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: Text(
                paymentCompleted ? 'Payment Completed' : 'Pay ₹60',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 15),
          const Center(
            child: Text(
              'Secure and convenient parking payment.',
              style: TextStyle(
                color: Colors.black54,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --------------------------------------------------
// PAYMENT OPTION
// --------------------------------------------------

Widget paymentOption({
  required String title,
  required IconData icon,
  required bool selected,
  required VoidCallback onTap,
}) {
  return InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(18),
    child: Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: selected
            ? skyBlue.withValues(alpha: 0.3)
            : white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: selected ? blue : Colors.grey.shade300,
          width: selected ? 2 : 1,
        ),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: navy,
            size: 35,
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              color: navy,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          if (selected)
            const Icon(
              Icons.check_circle,
              color: blue,
            ),
        ],
      ),
    ),
  );
}
