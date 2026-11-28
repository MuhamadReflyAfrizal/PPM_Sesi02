import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ppm_sesi2_app/main.dart';


void main() {
  testWidgets('ProductProfilePage renders correctly and interactions work', (WidgetTester tester) async {
    // Build app
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    // Verify AppBar title
    expect(find.textContaining('PPM Sesi 2 - Muhamad Refly Afrizal (20240040150)'), findsOneWidget);

    // Verify student profile details
    expect(find.text('Muhamad Refly Afrizal'), findsOneWidget);
    expect(find.text('NIM: 20240040150'), findsOneWidget);
    expect(find.text('Prodi/Kelas: Teknik Informatika - TI24D'), findsOneWidget);
    // Verify 5 star icons
    expect(find.byIcon(Icons.star), findsNWidgets(5));

    // Verify product promo banner text
    expect(find.text('PROMO 25% OFF'), findsOneWidget);
    // Verify product name
    expect(find.text('Headphone Wireless Studio Pro'), findsOneWidget);
    // Verify initial like count displayed
    expect(find.text('128'), findsOneWidget);

    // Tap favorite button and verify like count increments
    final favoriteButton = find.byIcon(Icons.favorite_border);
    expect(favoriteButton, findsOneWidget);
    await tester.tap(favoriteButton);
    await tester.pumpAndSettle();
    // Icon should change
    expect(find.byIcon(Icons.favorite), findsOneWidget);
    // Like count should be 129 now
    expect(find.text('129'), findsOneWidget);

    // Quantity decrement button should be disabled at quantity 1
    final decrementButton = find.widgetWithIcon(IconButton, Icons.remove_circle_outline);
    expect(tester.widget<IconButton>(decrementButton).onPressed, isNull);
    // Increment quantity
    final incrementButton = find.widgetWithIcon(IconButton, Icons.add_circle_outline);
    await tester.tap(incrementButton);
    await tester.pumpAndSettle();
    expect(find.text('2'), findsOneWidget);
    // Now decrement should be enabled
    expect(tester.widget<IconButton>(decrementButton).onPressed, isNotNull);
    await tester.tap(decrementButton);
    await tester.pumpAndSettle();
    expect(find.text('1'), findsOneWidget);

    // Tap Add to Cart button and verify SnackBar appears with correct text
    final addToCartButton = find.widgetWithText(ElevatedButton, 'Tambah ke Keranjang');
    await tester.tap(addToCartButton);
    await tester.pump(); // Show snackbar animation
    expect(find.byType(SnackBar), findsOneWidget);
    expect(find.textContaining('Ditambahkan: Headphone Wireless Studio Pro x1'), findsOneWidget);
  });
}
