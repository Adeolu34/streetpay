import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '/components/privacy_policy_sheet.dart';

/// Manages explicit user consent before sending personal or message data
/// to third-party AI services (Google Gemini AI / OpenRouter), as required
/// by Apple App Store Guidelines 5.1.1(i) and 5.1.2(i).
class AiConsentService {
  AiConsentService._();

  static const _prefKey = 'streetpay_third_party_ai_consent';

  /// Returns `true` only if the user has explicitly granted permission.
  static Future<bool> hasConsent() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_prefKey) ?? false;
  }

  /// Returns `true` if the user has already made a choice (allowed or declined).
  static Future<bool> hasPrompted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(_prefKey);
  }

  static Future<void> setConsent(bool granted) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_prefKey, granted);
  }

  /// Ensures the user has been shown a clear disclosure of:
  /// 1. What data is sent
  /// 2. Who the data is sent to (Google LLC / Gemini AI & OpenRouter)
  /// 3. Explicit permission before transmission.
  ///
  /// Returns `true` if permission is granted, `false` otherwise.
  static Future<bool> ensureConsent(
    BuildContext context, {
    required String featureName,
    required String dataDescription,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey(_prefKey)) {
      return prefs.getBool(_prefKey) ?? false;
    }
    if (!context.mounted) return false;

    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF0E261C),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
          side: const BorderSide(color: Color(0xFF22513A)),
        ),
        title: Row(
          children: [
            const Icon(Icons.auto_awesome_rounded, color: Color(0xFF7FD472)),
            const SizedBox(width: 10.0),
            Expanded(
              child: Text(
                'AI Assistance Disclosure',
                style: GoogleFonts.plusJakartaSans(
                  color: Colors.white,
                  fontSize: 17.0,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'To power $featureName, StreetPay can share limited data with a third-party AI provider.',
                style: GoogleFonts.plusJakartaSans(
                  color: const Color(0xFFCFE3D6),
                  fontSize: 13.5,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 12.0),
              _infoRow('What data is sent', dataDescription),
              const SizedBox(height: 8.0),
              _infoRow(
                'Who receives it',
                'Google LLC (Google Gemini AI) and OpenRouter (address formatting fallback only).',
              ),
              const SizedBox(height: 8.0),
              _infoRow(
                'Protection',
                'PINs, passwords, BVN/NIN, and card numbers are never shared. Providers are bound by equal data-protection obligations.',
              ),
              const SizedBox(height: 10.0),
              TextButton(
                onPressed: () => showPrivacyPolicySheet(ctx),
                style: TextButton.styleFrom(padding: EdgeInsets.zero),
                child: Text(
                  'Read Privacy Policy',
                  style: GoogleFonts.plusJakartaSans(
                    color: const Color(0xFF7FD472),
                    fontSize: 13.0,
                    fontWeight: FontWeight.w700,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(
              'Decline',
              style: GoogleFonts.plusJakartaSans(
                color: const Color(0xFF8FB3A0),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF56B84B),
              foregroundColor: const Color(0xFF06210F),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
            ),
            child: Text(
              'Allow & Continue',
              style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );

    final granted = result ?? false;
    await prefs.setBool(_prefKey, granted);
    return granted;
  }

  static Widget _infoRow(String label, String value) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10.0),
      decoration: BoxDecoration(
        color: const Color(0xFF12362A),
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(color: const Color(0xFF22513A)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: GoogleFonts.plusJakartaSans(
              color: const Color(0xFF7FD472),
              fontSize: 10.5,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.6,
            ),
          ),
          const SizedBox(height: 3.0),
          Text(
            value,
            style: GoogleFonts.plusJakartaSans(
              color: Colors.white,
              fontSize: 12.5,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

