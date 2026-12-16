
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
            builder: (context) => const RoleSelectionPage(),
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
// ROLE SELECTION
// --------------------------------------------------

class RoleSelectionPage extends StatelessWidget {
  const RoleSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightBlue,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: white,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: parkWiseLogo(size: 145),
              ),
              const SizedBox(height: 28),
              const Text('Welcome to ParkWise',
                  style: TextStyle(color: navy, fontSize: 28,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Choose how you want to continue',
                  style: TextStyle(color: Colors.black54, fontSize: 16)),
              const SizedBox(height: 30),
              roleButton(
                context,
                icon: Icons.directions_car,
                title: 'Continue as Driver',
                subtitle: 'Check slots and pay parking fees',
                onTap: () => Navigator.pushReplacement(context,
                    MaterialPageRoute(builder: (_) => const MainScreen())),
              ),
              const SizedBox(height: 16),
              roleButton(
                context,
                icon: Icons.admin_panel_settings,
                title: 'Admin Login',
                subtitle: 'Manage parking and view reports',
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const AdminLoginPage())),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget roleButton(BuildContext context, {
  required IconData icon,
  required String title,
  required String subtitle,
  required VoidCallback onTap,
}) {
  return SizedBox(
    width: double.infinity,
    child: Card(
      color: white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(children: [
            CircleAvatar(
              radius: 27,
              backgroundColor: lightBlue,
              child: Icon(icon, color: blue, size: 30),
            ),
            const SizedBox(width: 16),
            Expanded(child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: navy,
                    fontWeight: FontWeight.bold, fontSize: 18)),
                const SizedBox(height: 5),
                Text(subtitle, style: const TextStyle(color: Colors.black54)),
              ],
            )),
            const Icon(Icons.arrow_forward_ios, color: blue, size: 18),
          ]),
        ),
      ),
    ),
  );
}

// --------------------------------------------------
// ADMIN LOGIN
// --------------------------------------------------

class AdminLoginPage extends StatefulWidget {
  const AdminLoginPage({super.key});

  @override
  State<AdminLoginPage> createState() => _AdminLoginPageState();
}

class _AdminLoginPageState extends State<AdminLoginPage> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  bool hidePassword = true;

  void login() {
    // Demo credentials only. Real authentication should use a secure backend.
    if (usernameController.text.trim() == 'admin' &&
        passwordController.text == 'parkwise123') {
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (_) => const AdminDashboard()));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Incorrect username or password')),
      );
    }
  }

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightBlue,
      appBar: AppBar(
        backgroundColor: const Color(0xFFDDF3FF),
        title: const Text('Admin Login', style: TextStyle(color: navy)),
        iconTheme: const IconThemeData(color: navy),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 440),
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(color: white,
                borderRadius: BorderRadius.circular(24)),
            child: Column(
              children: [
                parkWiseLogo(size: 100),
                const SizedBox(height: 18),
                const Text('Administrator Sign In',
                    style: TextStyle(color: navy, fontSize: 23,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 25),
                TextField(
                  controller: usernameController,
                  decoration: InputDecoration(
                    labelText: 'Username',
                    prefixIcon: const Icon(Icons.person_outline),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: passwordController,
                  obscureText: hidePassword,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      icon: Icon(hidePassword
                          ? Icons.visibility_outlined : Icons.visibility_off),
                      onPressed: () => setState(() => hidePassword = !hidePassword),
                    ),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                  onSubmitted: (_) => login(),
                ),
                const SizedBox(height: 22),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: login,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: navy, foregroundColor: white,
                      padding: const EdgeInsets.all(16),
                    ),
                    child: const Text('Login'),
                  ),
                ),
                const SizedBox(height: 12),
                const Text('Demo login: admin / parkwise123',
                    style: TextStyle(color: Colors.black54, fontSize: 12)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// --------------------------------------------------
// ADMIN DASHBOARD
// --------------------------------------------------

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  int pageIndex = 0;
  final List<bool> slots = [true, false, true, false, true, true];

  final List<Map<String, String>> sessions = [
    {'ticket': 'PW1021', 'vehicle': 'GA-01-AB-1234', 'slot': 'A2', 'entry': '10:15 AM'},
    {'ticket': 'PW1022', 'vehicle': 'GA-03-CD-5678', 'slot': 'B1', 'entry': '10:42 AM'},
  ];

  final List<Map<String, String>> payments = [
    {'ticket': 'PW1018', 'date': '11 Dec 2026', 'time': '09:25 AM', 'amount': '₹120', 'method': 'UPI', 'status': 'Paid'},
    {'ticket': 'PW1019', 'date': '11 Dec 2026', 'time': '10:05 AM', 'amount': '₹120', 'method': 'Card', 'status': 'Paid'},
    {'ticket': 'PW1020', 'date': '11 Dec 2026', 'time': '10:35 AM', 'amount': '₹120', 'method': 'UPI', 'status': 'Paid'},
  ];

  int get available => slots.where((s) => s).length;
  int get occupied => slots.length - available;

  @override
  Widget build(BuildContext context) {
    final pages = [
      adminOverview(),
      adminSessions(),
      adminPayments(),
      adminRecords(),
      adminSlotManagement(),
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFDDF3FF),
        toolbarHeight: 78,
        title: Row(children: [
          Image.asset('assets/images/logo.png', height: 55, width: 120,
              fit: BoxFit.contain),
          const SizedBox(width: 10),
          const Expanded(child: Text('Admin Panel',
              style: TextStyle(color: navy, fontWeight: FontWeight.bold))),
        ]),
        actions: [
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout, color: navy),
            onPressed: () => Navigator.pushAndRemoveUntil(context,
                MaterialPageRoute(builder: (_) => const RoleSelectionPage()),
                (_) => false),
          ),
        ],
      ),
      body: pages[pageIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: pageIndex,
        backgroundColor: white,
        indicatorColor: skyBlue.withValues(alpha: 0.4),
        onDestinationSelected: (i) => setState(() => pageIndex = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard_outlined),
              selectedIcon: Icon(Icons.dashboard), label: 'Overview'),
          NavigationDestination(icon: Icon(Icons.directions_car_outlined),
              selectedIcon: Icon(Icons.directions_car), label: 'Sessions'),
          NavigationDestination(icon: Icon(Icons.payments_outlined),
              selectedIcon: Icon(Icons.payments), label: 'Payments'),
          NavigationDestination(icon: Icon(Icons.history_outlined),
              selectedIcon: Icon(Icons.history), label: 'Records'),
          NavigationDestination(icon: Icon(Icons.local_parking_outlined),
              selectedIcon: Icon(Icons.local_parking), label: 'Slots'),
        ],
      ),
    );
  }

  Widget adminOverview() {
    return ListView(padding: const EdgeInsets.all(18), children: [
      const Text('Parking Overview',
          style: TextStyle(color: navy, fontSize: 26, fontWeight: FontWeight.bold)),
      const SizedBox(height: 6),
      const Text('Today’s parking activity at a glance',
          style: TextStyle(color: Colors.black54)),
      const SizedBox(height: 20),
      Wrap(spacing: 12, runSpacing: 12, children: [
        adminStat('Available Slots', '$available / 6', Icons.local_parking, green),
        adminStat('Occupied Slots', '$occupied / 6', Icons.car_rental, red),
        adminStat('Today’s Payments', '₹180', Icons.currency_rupee, blue),
        adminStat('Monthly Revenue', '₹12,480', Icons.trending_up, navy),
        adminStat('Active Sessions', '${sessions.length}', Icons.timer, blue),
        adminStat('Completed Payments', '${payments.length}', Icons.check_circle, green),
      ]),
      const SizedBox(height: 22),
      adminSectionTitle('Quick Actions'),
      const SizedBox(height: 12),
      adminAction('Monitor parking sessions', Icons.directions_car,
          () => setState(() => pageIndex = 1)),
      adminAction('View payment records', Icons.receipt_long,
          () => setState(() => pageIndex = 2)),
      adminAction('Manage parking slots', Icons.grid_view,
          () => setState(() => pageIndex = 4)),
      adminAction('View parking history', Icons.history,
          () => setState(() => pageIndex = 3)),
      const SizedBox(height: 18),
      const Text('Note: Dashboard figures and records are sample demo data.',
          style: TextStyle(color: Colors.black54, fontSize: 12)),
    ]);
  }

  Widget adminSessions() {
    return ListView(padding: const EdgeInsets.all(18), children: [
      adminSectionTitle('Live Parking Sessions'),
      const SizedBox(height: 8),
      Text('${sessions.length} vehicles currently parked',
          style: const TextStyle(color: Colors.black54)),
      const SizedBox(height: 15),
      if (sessions.isEmpty)
        const Card(child: Padding(padding: EdgeInsets.all(20),
            child: Text('No active parking sessions.'))),
      ...sessions.map((s) => Card(
        color: white,
        child: ListTile(
          leading: const CircleAvatar(backgroundColor: lightBlue,
              child: Icon(Icons.directions_car, color: navy)),
          title: Text(s['ticket']!, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text('${s['vehicle']}  •  Slot ${s['slot']}\nEntry: ${s['entry']}'),
          isThreeLine: true,
          trailing: const Chip(label: Text('Active')),
        ),
      )),
    ]);
  }

  Widget adminPayments() {
    return ListView(padding: const EdgeInsets.all(18), children: [
      adminSectionTitle('Payment Records'),
      const SizedBox(height: 8),
      const Text('Daily payments and transaction details',
          style: TextStyle(color: Colors.black54)),
      const SizedBox(height: 15),
      Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(color: navy, borderRadius: BorderRadius.circular(18)),
        child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Today’s Collected Revenue', style: TextStyle(color: skyBlue)),
          SizedBox(height: 8),
          Text('₹180', style: TextStyle(color: white, fontSize: 30, fontWeight: FontWeight.bold)),
          Text('3 successful demo transactions', style: TextStyle(color: Colors.white70)),
        ]),
      ),
      const SizedBox(height: 15),
      ...payments.map((p) => Card(
        color: white,
        child: ListTile(
          leading: const Icon(Icons.receipt_long, color: blue),
          title: Text('${p['ticket']}  •  ${p['amount']}',
              style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text('${p['date']} ${p['time']}\nMethod: ${p['method']}'),
          isThreeLine: true,
          trailing: Text(p['status']!, style: const TextStyle(color: green)),
        ),
      )),
    ]);
  }

  Widget adminRecords() {
    return ListView(padding: const EdgeInsets.all(18), children: [
      adminSectionTitle('Parking History & Records'),
      const SizedBox(height: 8),
      const Text('Search and review sample ticket records.',
          style: TextStyle(color: Colors.black54)),
      const SizedBox(height: 15),
      TextField(
        decoration: InputDecoration(
          hintText: 'Search ticket or vehicle number',
          prefixIcon: const Icon(Icons.search),
          filled: true,
          fillColor: white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        ),
        onChanged: (value) {},
      ),
      const SizedBox(height: 15),
      ...payments.map((p) => Card(
        color: white,
        child: ListTile(
          leading: const Icon(Icons.history, color: navy),
          title: Text(p['ticket']!),
          subtitle: Text('${p['date']} • ${p['time']} • ${p['method']}'),
          trailing: Text(p['amount']!, style: const TextStyle(
              color: navy, fontWeight: FontWeight.bold)),
        ),
      )),
      const SizedBox(height: 12),
      const Text('Records shown here are example data for the app demo.',
          style: TextStyle(color: Colors.black54, fontSize: 12)),
    ]);
  }

  Widget adminSlotManagement() {
    final names = ['A1', 'A2', 'A3', 'B1', 'B2', 'B3'];
    return ListView(padding: const EdgeInsets.all(18), children: [
      adminSectionTitle('Parking Slot Management'),
      const SizedBox(height: 8),
      const Text('Tap a slot to switch its demo availability.',
          style: TextStyle(color: Colors.black54)),
      const SizedBox(height: 18),
      GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: slots.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12,
          childAspectRatio: 1.15,
        ),
        itemBuilder: (context, i) {
          final isFree = slots[i];
          return InkWell(
            onTap: () => setState(() => slots[i] = !slots[i]),
            borderRadius: BorderRadius.circular(18),
            child: Container(
              decoration: BoxDecoration(
                color: isFree ? green.withValues(alpha: 0.12) : red.withValues(alpha: 0.12),
                border: Border.all(color: isFree ? green : red, width: 2),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(Icons.local_parking, size: 42, color: isFree ? green : red),
                const SizedBox(height: 8),
                Text('Slot ${names[i]}', style: const TextStyle(
                    color: navy, fontSize: 19, fontWeight: FontWeight.bold)),
                Text(isFree ? 'Available' : 'Occupied',
                    style: TextStyle(color: isFree ? green : red)),
              ]),
            ),
          );
        },
      ),
      const SizedBox(height: 15),
      const Text('Slot changes are local demo changes and are not saved to a server.',
          style: TextStyle(color: Colors.black54, fontSize: 12)),
    ]);
  }
}

Widget adminStat(String title, String value, IconData icon, Color color) {
  return SizedBox(
    width: 165,
    child: Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: white, borderRadius: BorderRadius.circular(18)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, color: color, size: 28),
        const SizedBox(height: 12),
        Text(value, style: const TextStyle(color: navy,
            fontSize: 23, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(title, style: const TextStyle(color: Colors.black54)),
      ]),
    ),
  );
}

Widget adminSectionTitle(String title) => Text(title,
    style: const TextStyle(color: navy, fontSize: 25, fontWeight: FontWeight.bold));

Widget adminAction(String title, IconData icon, VoidCallback onTap) {
  return Card(
    color: white,
    child: ListTile(
      leading: Icon(icon, color: blue),
      title: Text(title, style: const TextStyle(color: navy, fontWeight: FontWeight.w600)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: blue),
      onTap: onTap,
    ),
  );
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

  // 40 demo parking slots: 20 on each floor.
  final List<bool> slotAvailability = List<bool>.generate(
    40,
    (index) => index % 5 != 1 && index % 7 != 3,
  );

  String ticketNumber = '';
  String paymentMethod = 'UPI';
  int parkingHours = 1;
  bool paymentCompleted = false;

  int get parkingAmount => parkingHours * 60;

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
        parkingHours: parkingHours,
        parkingAmount: parkingAmount,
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
            parkingHours = 2; // Demo ticket duration is automatically detected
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
                  'Amount: ₹$parkingAmount\n'
                  'Duration: $parkingHours hour(s)\n'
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
                    'Parking fee: ₹60 per hour',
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

class SlotsPage extends StatefulWidget {
  final List<bool> slots;

  const SlotsPage({
    super.key,
    required this.slots,
  });

  @override
  State<SlotsPage> createState() => _SlotsPageState();
}

class _SlotsPageState extends State<SlotsPage> {
  int selectedFloor = 1;

  @override
  Widget build(BuildContext context) {
    final startIndex = (selectedFloor - 1) * 20;
    final floorSlots = widget.slots.sublist(startIndex, startIndex + 20);
    final available = floorSlots.where((slot) => slot).length;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Slot Availability', style: TextStyle(
            color: navy, fontSize: 25, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('$available out of 20 slots available on Floor $selectedFloor',
            style: const TextStyle(color: Colors.black54, fontSize: 15)),
          const SizedBox(height: 18),
          DropdownButtonFormField<int>(
            value: selectedFloor,
            decoration: InputDecoration(
              labelText: 'Select Parking Floor',
              prefixIcon: const Icon(Icons.layers_outlined),
              filled: true,
              fillColor: white,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
            ),
            items: const [
              DropdownMenuItem(value: 1, child: Text('Floor 1')),
              DropdownMenuItem(value: 2, child: Text('Floor 2')),
            ],
            onChanged: (value) {
              if (value != null) setState(() => selectedFloor = value);
            },
          ),
          const SizedBox(height: 16),
          Row(children: [
            legendBox(green, 'Available'),
            const SizedBox(width: 18),
            legendBox(red, 'Occupied'),
          ]),
          const SizedBox(height: 18),
          // Parking bays arranged on both sides of a central driving aisle.
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFE9EEF3),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFCCD5DF)),
            ),
            child: Column(
              children: List.generate(5, (rowIndex) {
                final leftIndex = rowIndex * 4;
                final rightIndex = leftIndex + 2;
                Widget parkingBay(int index) {
                  final isAvailable = floorSlots[index];
                  final label = 'F$selectedFloor-${index + 1}';
                  return Expanded(
                    child: Container(
                      height: 62,
                      margin: const EdgeInsets.symmetric(horizontal: 3, vertical: 5),
                      decoration: BoxDecoration(
                        color: isAvailable ? green.withValues(alpha: 0.14)
                            : red.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(7),
                        border: Border.all(
                          color: isAvailable ? green : red, width: 1.5),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.directions_car_filled,
                            size: 19, color: isAvailable ? green : red),
                          const SizedBox(width: 4),
                          Flexible(child: Text(label, overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: navy, fontSize: 11,
                              fontWeight: FontWeight.bold))),
                        ],
                      ),
                    ),
                  );
                }
                return Row(
                  children: [
                    parkingBay(leftIndex),
                    parkingBay(leftIndex + 1),
                    Container(
                      width: 32,
                      height: 72,
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      decoration: BoxDecoration(
                        color: const Color(0xFFD2D9E0),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: const Center(child: RotatedBox(
                        quarterTurns: 1,
                        child: Text('DRIVE', style: TextStyle(
                          color: Colors.black45, fontSize: 8,
                          fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                      )),
                    ),
                    parkingBay(rightIndex),
                    parkingBay(rightIndex + 1),
                  ],
                );
              }),
            ),
          ),
          const SizedBox(height: 18),
          const Text('Walk-in parking only. Slots are filled on a first-come, first-served basis.',
            style: TextStyle(color: Colors.black54, fontSize: 13)),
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
  final int parkingHours;
  final int parkingAmount;
  final ValueChanged<String> onTicketChanged;
  final ValueChanged<String> onPaymentMethodChanged;
  final VoidCallback onScanTicket;
  final VoidCallback onPayment;

  const PaymentPage({
    super.key,
    required this.ticketNumber,
    required this.paymentMethod,
    required this.paymentCompleted,
    required this.parkingHours,
    required this.parkingAmount,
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Parking Charge', style: TextStyle(fontSize: 16)),
                    Text('₹60 / hour', style: TextStyle(
                      color: navy, fontSize: 19, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Detected Parking Duration', style: TextStyle(fontSize: 15)),
                    Text('$parkingHours hour${parkingHours == 1 ? '' : 's'}',
                      style: const TextStyle(color: navy, fontSize: 18, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Total Amount', style: TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold)),
                    Text('₹$parkingAmount', style: const TextStyle(
                      color: navy, fontSize: 24, fontWeight: FontWeight.bold)),
                  ],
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
                paymentCompleted ? 'Payment Completed' : 'Pay ₹$parkingAmount',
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
