import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';
import '../pages/home_page.dart';
import '../pages/about_page.dart';
import '../pages/produtos_page.dart';
import '../pages/matricule_page.dart';
import '../pages/contato_page.dart';
import '../pages/blog_page.dart';
 

typedef PageBuilder = Widget Function();

class PageTransitions {
  static Route createRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(0.0, 0.05);
        const end = Offset.zero;
        const curve = Curves.easeOutCubic;

        var tween = Tween(begin: begin, end: end).chain(CurveSelectionTween(curve: curve));
        var opacityTween = Tween<double>(begin: 0.0, end: 1.0).chain(CurveSelectionTween(curve: curve));

        return FadeTransition(
          opacity: animation.drive(opacityTween),
          child: SlideTransition(
            position: animation.drive(tween),
            child: child,
          ),
        );
      },
      transitionDuration: const Duration(milliseconds: 400),
    );
  }
}

class Header extends StatelessWidget {
  final String? activePage;
  const Header({super.key, this.activePage});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = Responsive.isMobile(context);

    return Container(
      decoration: const BoxDecoration(
        gradient: AppColors.appGradient,
      ),
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1400),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Logo
              RepaintBoundary(
                child: Padding(
                  padding: const EdgeInsets.only(right: 20),
                  child: SvgPicture.asset(
                    'assets/icon/logo.svg',
                    height: isMobile ? 30 : 40,
                  ),
                ),
              ),

              // Navigation
              if (!isMobile)
                _HeaderMenu(activePage: activePage)
              else
                IconButton(
                  icon: const Icon(Icons.menu, color: AppColors.white, size: 30),
                  onPressed: () {
                    Scaffold.of(context).openDrawer();
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeaderMenu extends StatelessWidget {
  final String? activePage;
  const _HeaderMenu({this.activePage});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _MenuLink(title: 'HOME', page: 'HOME', widgetPage: const HomePage(), activePage: activePage),
        _Dot(),
        _MenuLink(title: 'ABOUT', page: 'ABOUT', widgetPage: const AboutPage(), activePage: activePage),
        _Dot(),
        _MenuLink(title: 'PRODUTOS', page: 'PRODUTOS', widgetPage: const ProdutosPage(), activePage: activePage),
        _Dot(),
        _MenuLink(title: 'BLOG', page: 'BLOG', widgetPage: const BlogPage(), activePage: activePage),
        _Dot(),
        _MenuLink(title: 'CONTATO', page: 'CONTATO', widgetPage: const ContatoPage(), activePage: activePage),
        _Dot(),
        _MenuLink(title: 'MATRICULE-SE', page: 'MATRICULE-SE', widgetPage: const MatriculePage(), activePage: activePage),
      ],
    );
  }
}
class CurveSelectionTween extends Animatable<double> {
  final Curve curve;
  CurveSelectionTween({required this.curve});

  @override
  double transform(double t) => curve.transform(t);
}

class _Dot extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 8,
      height: 8,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.white, width: 2),
      ),
    );
  }
}

class _MenuLink extends StatefulWidget {
  final String title;
  final String page;
  final Widget widgetPage;
  final String? activePage;

  const _MenuLink({
    required this.title,
    required this.page,
    required this.widgetPage,
    this.activePage,
  });

  @override
  State<_MenuLink> createState() => _MenuLinkState();
}

class _MenuLinkState extends State<_MenuLink> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    final bool isActive = widget.activePage == widget.page;

    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: InkWell(
        onTap: () {
          if (isActive) return;
          Navigator.of(context).push(
            PageTransitions.createRoute(widget.widgetPage),
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: (isActive || isHovered) 
                  ? AppColors.red 
                  : Colors.transparent,
                width: 2,
              ),
            ),
          ),
          child: Text(
            widget.title,
            style: AppTheme.navButtonStyle(context).copyWith(
              color: (isActive || isHovered) ? AppColors.white : AppColors.white.withValues(alpha: 0.7),
            ),
          ),
        ),
      ),
    );
  }
}

class AppDrawer extends StatelessWidget {
  final String? activePage;
  const AppDrawer({super.key, this.activePage});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFF1B262C),
      child: Column(
        children: [
          DrawerHeader(
            padding: EdgeInsets.zero,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0F4C75), Color(0xFF3282B8)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Stack(
              children: [
                Positioned(
                  right: -20,
                  bottom: -20,
                  child: Opacity(
                    opacity: 0.1,
                    child: SvgPicture.asset(
                      'assets/icon/waves.svg',
                      width: 200,
                      colorFilter: const ColorFilter.mode(
                        Colors.white,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.white.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: SvgPicture.asset(
                          'assets/icon/logo.svg',
                          height: 40,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'NADOFIT',
                        style: GoogleFonts.nunito(
                          color: AppColors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 10),
              children: [
                _DrawerItem(
                  title: 'HOME',
                  icon: Icons.home_outlined,
                  page: 'HOME',
                  widgetPage: const HomePage(),
                  activePage: activePage,
                ),
                _DrawerItem(
                  title: 'SOBRE NÓS',
                  icon: Icons.info_outline,
                  page: 'ABOUT',
                  widgetPage: const AboutPage(),
                  activePage: activePage,
                ),
                _DrawerItem(
                  title: 'NOSSOS PLANOS',
                  icon: Icons.pool_outlined,
                  page: 'PRODUTOS',
                  widgetPage: const ProdutosPage(),
                  activePage: activePage,
                ),
                _DrawerItem(
                  title: 'BLOG SAÚDE',
                  icon: Icons.article_outlined,
                  page: 'BLOG',
                  widgetPage: const BlogPage(),
                  activePage: activePage,
                ),
                _DrawerItem(
                  title: 'CONTATO',
                  icon: Icons.mail_outline,
                  page: 'CONTATO',
                  widgetPage: const ContatoPage(),
                  activePage: activePage,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  child: Divider(color: AppColors.white.withValues(alpha: 0.12)),
                ),
                _DrawerItem(
                  title: 'MATRICULE-SE',
                  icon: Icons.assignment_turned_in_outlined,
                  page: 'MATRICULE-SE',
                  widgetPage: const MatriculePage(),
                  activePage: activePage,
                  isHighlight: true,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(
              '© 2024 NADOFIT. Todos os direitos reservados.',
              textAlign: TextAlign.center,
              style: GoogleFonts.nunito(
                color: AppColors.white.withValues(alpha: 0.38),
                fontSize: 10,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final String title;
  final String page;
  final IconData icon;
  final Widget widgetPage;
  final String? activePage;
  final bool isHighlight;

  const _DrawerItem({
    required this.title,
    required this.page,
    required this.icon,
    required this.widgetPage,
    this.activePage,
    this.isHighlight = false,
  });

  @override
  Widget build(BuildContext context) {
    final bool isActive = activePage == page;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      decoration: BoxDecoration(
        color: (isActive || (isHighlight && !isActive)) 
          ? (isHighlight ? AppColors.niceBlue.withValues(alpha: 0.15) : AppColors.white.withValues(alpha: 0.05)) 
          : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        border: isActive ? Border.all(color: AppColors.red.withValues(alpha: 0.5), width: 1) : null,
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: isActive ? AppColors.red : (isHighlight ? AppColors.niceBlue : AppColors.white.withValues(alpha: 0.7)),
          size: 22,
        ),
        title: Text(
          title,
          style: GoogleFonts.nunito(
            color: isActive ? AppColors.red : (isHighlight ? AppColors.niceBlue : AppColors.white),
            fontWeight: (isActive || isHighlight) ? FontWeight.w900 : FontWeight.w600,
            fontSize: 14,
            letterSpacing: 1,
          ),
        ),
        trailing: Icon(
          isActive ? Icons.check_circle_outline : Icons.chevron_right,
          color: isActive ? AppColors.red : AppColors.white.withValues(alpha: 0.24),
          size: 16,
        ),
        onTap: () {
          if (isActive) {
            Navigator.of(context).pop();
            return;
          }
          Navigator.of(context).pop();
          Navigator.of(context).push(
            PageTransitions.createRoute(widgetPage),
          );
        },
      ),
    );
  }
}
