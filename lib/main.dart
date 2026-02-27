import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/idiomas/app_localizations.dart';
import 'core/tema/tema_app.dart';

void main() {
  runApp(
    // Envolvemos la app en ProviderScope para habilitar Riverpod
    const ProviderScope(
      child: MesioApp(),
    ),
  );
}

class MesioApp extends ConsumerWidget {
  const MesioApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // Se utiliza el i18n generado, no hardcodeado
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      theme: TemaApp.lightTheme,
      
      // Configuración de Localizations
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'), // Inglés
        Locale('es'), // Español
      ],

      home: const ResumenMock(),
    );
  }
}

// TODO: Mover esto a lib/features/presupuesto/presentation/pages/
// Es temporal solo para mostrar la estructura base de v0.0.1
class ResumenMock extends StatelessWidget {
  const ResumenMock({super.key});

  @override
  Widget build(BuildContext context) {
    final i18n = AppLocalizations.of(context)!;
    
    return Scaffold(
      appBar: AppBar(
        title: Text(i18n.budgetTitle),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0), // Cumple Design System
        child: Column(
          children: [
            Card( // Usa el cardTheme global radius 24
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      i18n.availableMoney,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "\$6,450.00", // Número grande, regla de oro UI
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                        color: Theme.of(context).colorScheme.secondary, // Color de éxito
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
