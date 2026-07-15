import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:programmer_card/main.dart';

void main() {
  testWidgets('displays all required business-card information', (
    tester,
  ) async {
    await tester.pumpWidget(const ProgrammerCardApp());

    expect(find.text('VÕ VIỆT ANH'), findsOneWidget);
    expect(find.text('Mã số sinh viên: 2251061716'), findsOneWidget);
    expect(find.text('Lớp học: 64CNTT2'), findsOneWidget);
    expect(find.text('Chuyên ngành: Công nghệ Thông tin'), findsOneWidget);
    expect(find.text('Learning today,\nBuilding tomorrow.'), findsOneWidget);
    expect(find.text('Flutter'), findsOneWidget);
    expect(find.text('Dart'), findsOneWidget);
    expect(find.text('Git'), findsOneWidget);
    expect(find.text('REST API'), findsOneWidget);
    expect(find.text('SQLite'), findsOneWidget);
    expect(find.text('UI/UX Design'), findsOneWidget);
    expect(find.byKey(const Key('call_button')), findsOneWidget);
    expect(find.byKey(const Key('email_button')), findsOneWidget);
    expect(find.byKey(const Key('github_button')), findsOneWidget);
  });
}
