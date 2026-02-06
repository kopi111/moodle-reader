import 'package:flutter_test/flutter_test.dart';
import 'package:jcf_exam_app/main.dart';

void main() {
  testWidgets('App loads smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const JCFExamApp());

    // Verify the app title is displayed
    expect(find.text('JCF Driving Course'), findsOneWidget);
  });
}
