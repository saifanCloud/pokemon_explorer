import 'package:flutter_test/flutter_test.dart';

import 'package:pokemon_explorer/main.dart';

void main() {
  testWidgets('App renders the Pokemon Explorer screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const PokemonExplorerApp());

    expect(find.text('Pokémon Explorer'), findsOneWidget);
    expect(find.text('Daftar Pokémon'), findsOneWidget);
  });
}
