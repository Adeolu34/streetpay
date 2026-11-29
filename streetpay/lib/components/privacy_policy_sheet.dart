import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Displays the StreetPay Privacy Policy inside the app, including explicit
/// disclosures for Face Data (Guideline 2.1 / 5.1.1) and Third-Party AI
/// Services (Guidelines 5.1.1(i) & 5.1.2(i)).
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
                        'Street-Friendly Unified Services Limited ("StreetPay") collects personal and financial information you provide when creating and verifying a wallet account, including your full name, phone number, email address, date of birth, BVN/NIN verification identifiers, transaction records, and device identifiers.',
                      ),
                      _section(
                        '2. Face Data Collection, Use, Sharing & Retention',
                        'When you complete KYC identity verification or PIN/password recovery, StreetPay captures a live 2D selfie photograph using your device camera. StreetPay does not extract or store TrueDepth or ARKit facial geometry meshes.\n\n'
                        '• Use: Your selfie photo is used solely to match your identity against your government-issued ID (BVN/NIN) for fraud prevention and regulatory KYC compliance.\n'
                        '• Sharing & Storage: The selfie is transmitted over encrypted HTTPS to StreetPay\'s secure backend (api.mypingapi.com) and our licensed Nigerian banking/KYC partner (9Payment Service Bank - 9PSB) strictly for identity verification. It is never sold or shared for advertising.\n'
                        '• Retention & Deletion: Verification images are retained only as long as necessary to satisfy Central Bank of Nigeria (CBN) AML/KYC regulatory recordkeeping obligations, or deleted upon verified account closure request via support@streetpayng.com.\n'
                        '• Face ID / Touch ID: Optional biometric sign-in uses Apple\'s native on-device authentication; StreetPay never receives or stores your Face ID biometric template.',
                      ),
                      _section(
                        '3. Third-Party AI Services & User Consent',
                        'StreetPay offers optional AI-powered customer support chat and KYC address description formatting. Before sending any data to a third-party AI provider, StreetPay discloses what data will be sent, identifies the recipient, and asks for your explicit opt-in permission.\n\n'
                        '• Data Sent: Only the support chat text you enter (for Live Support AI) or address landmark details (for KYC address formatting). Passwords, PINs, BVN/NIN, and financial credentials are never sent.\n'
                        '• Recipients: Google LLC (Google Gemini AI) and OpenRouter (address formatting fallback). Both providers are contractually required to provide equal or greater data protection.\n'
                        '• Your Choice: If you decline, no data is sent to third-party AI providers; support messages go to human agents and address descriptions are generated locally on your device.',
                      ),
                      _section(
                        '4. Contact & Data Deletion',
                        'To request access, correction, or deletion of your personal or face verification data, contact support@streetpayng.com or complaints@streetpayng.com.',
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

