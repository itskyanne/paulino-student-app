import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:paulino_navigation_app/calculator_screen.dart';
import 'package:paulino_navigation_app/dashboard_page.dart';
import 'package:paulino_navigation_app/image_upload_page.dart';
import 'package:paulino_navigation_app/social_media/social_media.dart';

void main() {
  testWidgets('App modules work with signed-in email label', (
    WidgetTester tester,
  ) async {
    const accountEmail = 'student@umindanao.edu.ph';

    await tester.pumpWidget(
      const MaterialApp(
        home: DashboardPage(username: accountEmail),
      ),
    );
    expect(find.text('Welcome, $accountEmail!'), findsOneWidget);

    final uploadButton = find.widgetWithText(ElevatedButton, 'Upload Image');
    await tester.scrollUntilVisible(uploadButton, 100);
    await tester.tap(uploadButton);
    await tester.pumpAndSettle();
    expect(find.byType(ImageUploadPage), findsOneWidget);

    await tester.pumpWidget(
      MaterialApp(key: UniqueKey(), home: const CalculatorScreen()),
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'First Number'),
      '10',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Second Number'),
      '5',
    );
    await tester.tap(find.widgetWithText(ElevatedButton, '+'));
    await tester.pumpAndSettle();
    expect(find.text('15.0'), findsOneWidget);

    await tester.pumpWidget(
      MaterialApp(
        key: UniqueKey(),
        home: const SocialMediaPage(username: accountEmail),
      ),
    );
    await tester.tap(find.byTooltip('Create Post'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextField, 'Caption'),
      'Lab 11 post with email!',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Image URL'),
      'https://res.cloudinary.com/jm7jxweb/image/upload/sample.jpg',
    );
    await tester.tap(find.widgetWithText(ElevatedButton, 'Submit Post'));
    await tester.pumpAndSettle();

    expect(find.text(accountEmail), findsOneWidget);
    expect(find.text('Lab 11 post with email!'), findsOneWidget);
  });
}
