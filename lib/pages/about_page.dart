import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme.dart';
import '../widgets/header.dart';
import '../widgets/footer.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(activePage: 'ABOUT'),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: const Header(activePage: 'ABOUT')
                .animate()
                .fadeIn(duration: 400.ms),
          ),
          SliverFillRemaining(
            hasScrollBody: false,
            child: Column(
              children: [
                const Expanded(
                  child: Center(
                    child: AboutSection(),
                  ),
                ),
                const Footer(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = Responsive.isMobile(context);

    return Container(
      color: AppColors.white,
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1170),
          padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 30 : 20, vertical: 40),
          child: Flex(
            direction: isMobile ? Axis.vertical : Axis.horizontal,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Local (Left Column)
              if (isMobile)
                SizedBox(
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: _buildLeftColumn(context),
                  ),
                )
              else
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: _buildLeftColumn(context),
                  ),
                ),
              if (isMobile)
                const SizedBox(height: 50)
              else
                const SizedBox(width: 40),
              // Info (Right Column)
              if (isMobile)
                SizedBox(
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: _buildRightColumn(context, isMobile),
                  ),
                )
              else
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: _buildRightColumn(context, isMobile),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildLeftColumn(BuildContext context) {
    return [
      Image.asset('assets/imagens/local.jpeg', fit: BoxFit.cover)
          .animate()
          .fadeIn(duration: 600.ms)
          .slideY(begin: 0.1, end: 0),
      Transform.translate(
        offset: const Offset(0, -10),
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: AppColors.softGray3,
              width: 2,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          clipBehavior: Clip.antiAlias,
          height: 220,
          width: double.infinity,
          child: const HtmlElementView(
            viewType: 'google-maps-view',
          ),
        ),
      ).animate().fadeIn(duration: 600.ms, delay: 200.ms),
      const SizedBox(height: 10),
      const HowToGet()
          .animate()
          .fadeIn(duration: 600.ms, delay: 400.ms)
          .slideX(begin: -0.05, end: 0),
    ];
  }

  List<Widget> _buildRightColumn(BuildContext context, bool isMobile) {
    return [
      RichText(
        text: TextSpan(
          style: AppTheme.h1Style(context).copyWith(
            color: AppColors.gray,
            fontSize: isMobile ? 32 : 48,
          ),
          children: const [
            TextSpan(
              text: 'Aulas ',
              style: TextStyle(color: AppColors.niceBlue),
            ),
            TextSpan(text: 'em uma dos melhores club '),
            TextSpan(
              text: 'Tucuruí',
              style: TextStyle(color: AppColors.niceBlue),
            ),
            TextSpan(text: '.'),
          ],
        ),
      )
          .animate()
          .fadeIn(duration: 600.ms, delay: 300.ms)
          .slideX(begin: 0.1, end: 0),
      SizedBox(height: isMobile ? 30 : 60),
      const InfoList(),
    ];
  }
}

class HowToGet extends StatelessWidget {
  const HowToGet({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 5,
              height: 5,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.red,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class InfoList extends StatelessWidget {
  const InfoList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: AnimateList(
        interval: 100.ms,
        effects: [
          FadeEffect(duration: 400.ms),
          SlideEffect(begin: const Offset(0.05, 0))
        ],
        children: const [
          _InfoItem(
            icon: 'assets/icon/chinelos.svg',
            text: 'Aula com professor Olivar.',
          ),
          _InfoItem(icon: 'assets/icon/agua-de-coco.svg', text: 'Restaurantes'),
          _InfoItem(
            icon: 'assets/icon/boia-salva-vidas.svg',
            text: 'Salva-vidas',
          ),
        ],
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final String icon;
  final String text;

  const _InfoItem({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = Responsive.isMobile(context);

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 25),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.softGray3, width: 2),
        ),
      ),
      child: Row(
        children: [
          SizedBox(
            width: isMobile ? 60 : 80,
            child: SvgPicture.asset(icon, height: isMobile ? 30 : 40),
          ),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: isMobile ? 18 : 24,
                color: AppColors.gray2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
