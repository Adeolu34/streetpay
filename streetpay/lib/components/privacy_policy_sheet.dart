import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Displays the StreetPay Privacy Policy inside the app.
Future<void> showPrivacyPolicySheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: const Color(0xFF0B2018),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24.0)),
    ),
    builder: (ctx) {
      return DraggableScrollableSheet(
        initialChildSize: 0.85,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        expand: false,
        builder: (_, controller) {
          return Padding(
            padding: const EdgeInsets.fromLTRB(20.0, 14.0, 20.0, 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 44.0,
                    height: 4.0,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2C6045),
                      borderRadius: BorderRadius.circular(4.0),
                    ),
                  ),
                ),
                const SizedBox(height: 14.0),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'StreetPay Privacy Policy',
                        style: GoogleFonts.plusJakartaSans(
                          color: Colors.white,
                          fontSize: 18.0,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(ctx).pop(),
                      icon: const Icon(Icons.close_rounded, color: Colors.white),
                    ),
                  ],
                ),
                const Divider(color: Color(0xFF22513A)),
                Expanded(
                  child: ListView(
                    controller: controller,
                    children: [
                      _section(
                        '1. Information We Collect',
                        'Street-Friendly Unified Services Limited ("StreetPay") collects only the personal and financial information needed to provide regulated wallet and payment services, including your full name, phone number, email address, date of birth, BVN/NIN verification identifiers, transaction records, and device identifiers.',
                      ),
                      _section(
                        '2. How We Use & Share Information',
                        'Your information is used strictly to process payments, verify your identity under Central Bank of Nigeria (CBN) KYC regulations through our licensed banking partner (9Payment Service Bank - 9PSB), prevent fraud, and provide customer support. StreetPay does not collect facial geometry/face data and does not share your personal data with third-party AI services.',
                      ),
                      _section(
                        '3. On-Device Biometric Authentication',
                        'Optional Face ID or Touch ID sign-in uses Apple\'s native on-device authentication. StreetPay never accesses, collects, or stores your biometric or facial data.',
                      ),
                      _section(
                        '4. Data Retention & Deletion',
                        'Account and transaction records are retained only as required by CBN financial recordkeeping laws, or deleted upon verified account closure request at support@streetpayng.com or complaints@streetpayng.com.',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      );
    },
  );
}

Widget _section(String title, String body) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 16.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.plusJakartaSans(
            color: const Color(0xFF7FD472),
            fontSize: 14.5,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 6.0),
        Text(
          body,
          style: GoogleFonts.plusJakartaSans(
            color: const Color(0xFFCFE3D6),
            fontSize: 13.0,
            height: 1.5,
          ),
        ),
      ],
    ),
  );
}
