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
              MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: () {
                    if (activePage == 'HOME') return;
                    Navigator.of(context).push(
                      PageTransitions.createRoute(const HomePage()),
                    );
                  },
                  child: RepaintBoundary(
                    child: Padding(
                      padding: const EdgeInsets.only(right: 20),
                      child: SvgPicture.asset(
                        'assets/icon/logo.svg',
                        height: isMobile ? 30 : 40,
                      ),
                    ),
                  ),
                ),
              ),

              // Navigation
              if (!isMobile)
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: _HeaderMenu(activePage: activePage),
                  ),
                )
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
      backgroundColor: const Color(0xFF0A1118),
      child: Stack(
        children: [
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: GestureDetector(
              onTap: () {
                if (activePage == 'HOME') {
                  Navigator.pop(context);
                } else {
                  Navigator.pop(context);
                  Navigator.push(context, PageTransitions.createRoute(const HomePage()));
                }
              },
              child: Opacity(
                opacity: 0.05,
                child: SvgPicture.asset(
                  'assets/icon/waves.svg',
                  width: MediaQuery.of(context).size.width,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          
          Column(
            children: [
              InkWell(
                onTap: () {
                  if (activePage == 'HOME') {
                    Navigator.pop(context);
                  } else {
                    Navigator.pop(context);
                    Navigator.push(context, PageTransitions.createRoute(const HomePage()));
                  }
                },
                child: Container(
                  height: 220,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: AppColors.appGradient,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(40),
                    ),
                  ),
                  child: Stack(
                    children: [
                      // Ondas decorativas no topo
                      Positioned(
                        top: -50,
                        right: -50,
                        child: Opacity(
                          opacity: 0.1,
                          child: Icon(Icons.waves, size: 250, color: Colors.white),
                        ),
                      ),
                      
                      SafeArea(
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(15),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.1),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white.withOpacity(0.2),
                                    width: 2,
                                  ),
                                ),
                                child: SvgPicture.asset(
                                  'assets/icon/logo-icon.svg',
                                  height: 50,
                                ),
                              ),
                              const SizedBox(height: 15),
                              Text(
                                'NADOFIT',
                                style: GoogleFonts.nunito(
                                  color: Colors.white,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 3,
                                ),
                              ),
                              Text(
                                'ESCOLA DE NATAÇÃO',
                                style: GoogleFonts.nunito(
                                  color: Colors.white.withOpacity(0.7),
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 2,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 20),
              
              // Itens de Menu
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  children: [
                    _DrawerItem(
                      title: 'HOME PAGE',
                      icon: Icons.home_rounded,
                      page: 'HOME',
                      widgetPage: const HomePage(),
                      activePage: activePage,
                    ),
                    _DrawerItem(
                      title: 'SOBRE NÓS',
                      icon: Icons.waves_rounded,
                      page: 'ABOUT',
                      widgetPage: const AboutPage(),
                      activePage: activePage,
                    ),
                    _DrawerItem(
                      title: 'NOSSOS PLANOS',
                      icon: Icons.pool_rounded,
                      page: 'PRODUTOS',
                      widgetPage: const ProdutosPage(),
                      activePage: activePage,
                    ),
                    _DrawerItem(
                      title: 'BLOG DA SAÚDE',
                      icon: Icons.favorite_rounded,
                      page: 'BLOG',
                      widgetPage: const BlogPage(),
                      activePage: activePage,
                    ),
                    _DrawerItem(
                      title: 'CONTATO',
                      icon: Icons.chat_bubble_rounded,
                      page: 'CONTATO',
                      widgetPage: const ContatoPage(),
                      activePage: activePage,
                    ),
                    
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      child: Divider(color: Colors.white10),
                    ),
                    
                    _DrawerItem(
                      title: 'MATRICULE-SE',
                      icon: Icons.how_to_reg_rounded,
                      page: 'MATRICULE-SE',
                      widgetPage: const MatriculePage(),
                      activePage: activePage,
                      isHighlight: true,
                    ),
                  ],
                ),
              ),
              
              // Rodapé do Drawer
              Padding(
                padding: const EdgeInsets.all(30.0),
                child: Column(
                  children: [
                    Icon(Icons.water_drop, color: AppColors.niceBlue.withOpacity(0.3), size: 20),
                    const SizedBox(height: 10),
                    Text(
                      'NADOFIT © ${DateTime.now().year}\nMERGULHE NO SEU MELHOR',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.nunito(
                        color: Colors.white24,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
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
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: isActive 
          ? AppColors.niceBlue.withOpacity(0.1) 
          : (isHighlight ? AppColors.red.withOpacity(0.1) : Colors.transparent),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: isActive 
            ? AppColors.niceBlue.withOpacity(0.3) 
            : (isHighlight ? AppColors.red.withOpacity(0.3) : Colors.transparent),
          width: 1,
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        leading: Icon(
          icon,
          color: isActive ? AppColors.niceBlue : (isHighlight ? AppColors.red : Colors.white70),
          size: 24,
        ),
        title: Text(
          title,
          style: GoogleFonts.nunito(
            color: isActive ? Colors.white : (isHighlight ? AppColors.red : Colors.white),
            fontWeight: (isActive || isHighlight) ? FontWeight.w900 : FontWeight.w600,
            fontSize: 15,
            letterSpacing: 1.2,
          ),
        ),
        trailing: Icon(
          isActive ? Icons.water : Icons.chevron_right,
          color: isActive ? AppColors.niceBlue : Colors.white12,
          size: 18,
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
