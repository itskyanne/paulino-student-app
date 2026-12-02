import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:paulino_navigation_app/dashboard_page.dart';
import 'package:paulino_navigation_app/image_upload_page.dart';

void main() {
  testWidgets('Dashboard Upload Image button opens ImageUploadPage', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: DashboardPage(username: 'admin'),
      ),
    );

    final uploadButton = find.widgetWithText(ElevatedButton, 'Upload Image');
    await tester.scrollUntilVisible(uploadButton, 100);
    await tester.tap(uploadButton);
    await tester.pumpAndSettle();

    expect(find.byType(ImageUploadPage), findsOneWidget);
    expect(find.text('Cloudinary Image Upload'), findsOneWidget);
    expect(find.text('No image selected'), findsOneWidget);

    final pageUploadButton = tester.widget<ElevatedButton>(
      find.widgetWithText(ElevatedButton, 'Upload Image'),
    );
    expect(pageUploadButton.onPressed, isNull);
  });
}
