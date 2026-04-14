import 'package:flutter/material.dart';
import 'package:surfbot_flutter/theme.dart';
import 'package:url_launcher/url_launcher.dart';

class WhatsAppButton extends StatelessWidget {
  final String phoneNumber;
  final String message;

  const WhatsAppButton({
    super.key,
    this.phoneNumber = '5594999999999', // Substituir pelo número real
    this.message = 'Olá! Gostaria de mais informações sobre as aulas de natação.',
  });

  Future<void> _launchWhatsApp() async {
    final url = 'https://wa.me/$phoneNumber?text=${Uri.encodeComponent(message)}';
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: _launchWhatsApp,
      backgroundColor: AppColors.green,
      child: Image.network(
        'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6b/WhatsApp.svg/1200px-WhatsApp.svg.png',
        height: 30,
        width: 30,
        color: AppColors.white,
      ),
    );
  }
}
