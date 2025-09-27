// Test para la aplicación romántica de recuerdos
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:amora2/main.dart';
import 'package:amora2/viewmodels/memories_viewmodel.dart';

void main() {
  testWidgets('Romantic Memories App smoke test', (WidgetTester tester) async {
    // Construir la aplicación y activar un frame
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (context) => MemoriesViewModel(),
        child: const RomanticMemoriesApp(),
      ),
    );

    // Verificar que la aplicación se carga correctamente
    expect(find.text('Nuestros Recuerdos'), findsOneWidget);
    expect(find.text('Cada momento contigo es especial'), findsOneWidget);
  });
}
