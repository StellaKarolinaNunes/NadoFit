import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../theme.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = Responsive.isMobile(context);

    return Container(
      decoration: const BoxDecoration(gradient: AppColors.appGradient),
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1170),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              if (isMobile) ...[
                SvgPicture.asset('assets/icon/logo-icon.svg', height: 40),
                const SizedBox(height: 20),
              ],
              Row(
                mainAxisAlignment: isMobile ? MainAxisAlignment.center : MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'NADOFIT - Escola de natação - © ${DateTime.now().year} NADOFIT. Todos os direitos reservados.',
                      textAlign: isMobile ? TextAlign.center : TextAlign.start,
                      style: AppTheme.footerTextStyle(context).copyWith(
                        fontSize: isMobile ? 12 : 18,
                      ),
                    ),
                  ),
                  if (!isMobile)
                    SvgPicture.asset('assets/icon/logo-icon.svg', height: 48),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
