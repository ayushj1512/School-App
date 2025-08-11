import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fluttertoast/fluttertoast.dart';

class PayFeeScreen extends StatefulWidget {
  const PayFeeScreen({super.key});

  @override
  State<PayFeeScreen> createState() => _PayFeeScreenState();
}

class _PayFeeScreenState extends State<PayFeeScreen> {
  final TextEditingController _enrollController = TextEditingController();
  bool showDetails = false;
  String studentName = '';
  String studentClass = '';
  String selectedMethod = 'UPI';

  final feeItems = [
    {'label': 'Tuition Fee', 'amount': 12000},
    {'label': 'Transport Fee', 'amount': 3000},
    {'label': 'Library Fee', 'amount': 500},
    {'label': 'Exam Fee', 'amount': 1500},
  ];

  int get totalAmount =>
      feeItems.fold(0, (sum, item) => sum + (item['amount'] as int));

  void fetchDetails() {
    final enrollNo = _enrollController.text.trim();

    if (enrollNo.isEmpty) {
      Fluttertoast.showToast(msg: "Please enter Enrollment No");
      return;
    }

    setState(() {
      showDetails = true;
      studentName = 'Aryan Juneja';
      studentClass = '6th B';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F8),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.green),
        title: Text(
          'Pay Fees',
          style: GoogleFonts.manrope(
            color: Colors.green.shade800,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Enrollment No",
                style: GoogleFonts.manrope(
                    fontSize: 14, fontWeight: FontWeight.w500)),
            const SizedBox(height: 8),
            TextField(
              controller: _enrollController,
              decoration: InputDecoration(
                hintText: 'e.g. 2025ST1234',
                prefixIcon: const Icon(Icons.school_outlined),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              style: GoogleFonts.manrope(),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: fetchDetails,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade800,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  textStyle: GoogleFonts.manrope(
                    fontWeight: FontWeight.w600,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text("Fetch Details"),
              ),
            ),
            const SizedBox(height: 30),
            if (showDetails) buildFeeDetailsCard(),
          ],
        ),
      ),
    );
  }

  Widget buildFeeDetailsCard() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Student Info Card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 6,
                offset: const Offset(0, 2),
              )
            ],
          ),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: Colors.green.shade800,
                radius: 26,
                child: const Icon(Icons.person, color: Colors.white),
              ),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(studentName,
                      style: GoogleFonts.manrope(
                          fontSize: 16, fontWeight: FontWeight.bold)),
                  Text("Class: $studentClass",
                      style: GoogleFonts.manrope(fontSize: 13)),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 30),

        Text("Fee Breakdown",
            style: GoogleFonts.manrope(
                fontSize: 15, fontWeight: FontWeight.w600)),
        const SizedBox(height: 12),
        ...feeItems.map((item) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(item['label'].toString(),
                    style: GoogleFonts.manrope(fontSize: 14)),
                Text("₹${item['amount']}",
                    style: GoogleFonts.manrope(
                        fontWeight: FontWeight.w600, fontSize: 14)),
              ],
            ),
          );
        }).toList(),

        const Divider(height: 30),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Total Amount",
                style: GoogleFonts.manrope(
                    fontSize: 16, fontWeight: FontWeight.w600)),
            Text("₹$totalAmount",
                style: GoogleFonts.manrope(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.green.shade800)),
          ],
        ),
        const SizedBox(height: 24),

        Text("Select Payment Method",
            style: GoogleFonts.manrope(
                fontSize: 15, fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),

        ...['UPI', 'Credit/Debit Card', 'Net Banking']
            .map((method) => RadioListTile(
                  value: method,
                  groupValue: selectedMethod,
                  onChanged: (val) {
                    setState(() => selectedMethod = val.toString());
                  },
                  title: Text(method, style: GoogleFonts.manrope()),
                  activeColor: Colors.green,
                  contentPadding: EdgeInsets.zero,
                )),

        const SizedBox(height: 20),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () {
              Fluttertoast.showToast(
                msg: "Payment of ₹$totalAmount Successful!",
                backgroundColor: Colors.green,
              );
            },
            icon: const Icon(Icons.payment_outlined,color: Colors.white,),
            label: const Text("Confirm & Pay",style: TextStyle(color: Colors.white),),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green.shade800,
              padding: const EdgeInsets.symmetric(vertical: 14),
              textStyle: GoogleFonts.manrope(color: Colors.white,
                  fontWeight: FontWeight.bold, fontSize: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
        const SizedBox(height: 30),
      ],
    );
  }
}
