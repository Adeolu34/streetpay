import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:streetpay/flutter_flow/flutter_flow_theme.dart';
import 'package:streetpay/flutter_flow/flutter_flow_util.dart';
import 'package:streetpay/newhome/newhome_widget.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Tapping eye icon toggles balance visibility', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await initializeDateFormatting();
    await FlutterFlowTheme.initialize();
    FFAppState.reset();
    FFAppState().biometric = true;
    FFAppState().progressvalue = 1.0;
    FFAppState().show = true;
    FFAppState().accountname = 'Alagbe John';
    FFAppState().accountno = '1100767497';
    FFAppState().avalbal = '142850.00';

    await tester.pumpWidget(
      ChangeNotifierProvider<FFAppState>.value(
        value: FFAppState(),
        child: const MaterialApp(
          home: NewhomeWidget(),
        ),
      ),
    );
    for (int i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }

    final eyeFinder = find.byIcon(Icons.visibility_outlined);
    expect(eyeFinder, findsOneWidget);
    expect(FFAppState().show, isTrue);

    await tester.tap(eyeFinder);
    await tester.pump();

    expect(FFAppState().show, isFalse);
    expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);
  });
}

