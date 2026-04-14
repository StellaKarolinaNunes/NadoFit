import 'package:flutter/material.dart';
import 'theme.dart';

import 'pages/home_page.dart';
import 'widgets/splash_screen.dart';

import 'dart:ui_web' as ui;
import 'package:web/web.dart' as web;

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Registrar fábricas de visualização de plataforma aqui (uma única vez)
  ui.platformViewRegistry.registerViewFactory(
    'google-maps-view',
    (int viewId) => web.HTMLIFrameElement()
      ..src =
          'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3980.8863841943407!2d-49.68537117909351!3d-3.8345546255803313!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x92bf8ad13fbdeddf%3A0x4c9ccde735616d39!2sClube%20Recreativo%20de%20Tucuru%C3%AD!5e0!3m2!1spt-BR!2sbr!4v1730729409828!5m2!1spt-BR!2sbr'
      ..style.border = 'none'
      ..style.width = '100%'
      ..style.height = '100%',
  );

  runApp(const SurfbotApp());
}

class SurfbotApp extends StatefulWidget {
  const SurfbotApp({super.key});

  @override
  State<SurfbotApp> createState() => _SurfbotAppState();
}

class _SurfbotAppState extends State<SurfbotApp> {
  bool _showSplash = true;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NADOFIT',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      themeMode: ThemeMode.light,
      home: _showSplash 
          ? SplashScreen(onFinish: () => setState(() => _showSplash = false))
          : const HomePage(),
    );
  }
}

class TopInfo extends StatelessWidget {
  const TopInfo({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = Responsive.isMobile(context);

    return Container(
      decoration: const BoxDecoration(color: AppColors.gray),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1170),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Aulas no CRT Club - vila permanente de Sexta a Domingo das 8:00 às 20:00',
                  textAlign: isMobile ? TextAlign.center : TextAlign.start,
                  style: TextStyle(
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: isMobile ? 12 : 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
