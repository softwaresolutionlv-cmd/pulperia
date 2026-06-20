import 'package:delivery_platform/app/delivery_platform_app.dart';
import 'package:delivery_platform/core/models/app_user.dart';
import 'package:delivery_platform/features/home/presentation/home_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('renders the phase 2 home shell', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        child: DeliveryPlatformApp(
          overrideHome: HomeScreen(
            profile: AppUser(
              id: 'user-id',
              fullName: 'Luis Gomez',
              phone: '555-0000',
              role: UserRole.client,
              createdAt: DateTime(2026, 6, 19),
              isActive: true,
              email: 'luis@example.com',
            ),
            sessionEmail: 'luis@example.com',
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('Inicio'), findsOneWidget);
    expect(find.text('Sesion activa'), findsOneWidget);
    expect(find.text('Luis Gomez'), findsOneWidget);
    expect(find.text('Correo: luis@example.com'), findsOneWidget);
    expect(find.text('Rol: Cliente'), findsOneWidget);

    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();

    expect(find.text('Pulperia'), findsOneWidget);
    expect(find.text('Mi Perfil'), findsOneWidget);
    expect(find.text('Configuracion'), findsOneWidget);
  });
}
