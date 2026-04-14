import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../pages/matricule_page.dart';
import '../theme.dart';
import '../widgets/footer.dart';
import '../widgets/header.dart';

class MyCustomScrollBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
      };
}

class ProdutosPage extends StatelessWidget {
  const ProdutosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      drawer: const AppDrawer(activePage: 'PRODUTOS'),
      body: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: Header(activePage: 'PRODUTOS')),
          SliverToBoxAdapter(
            child: Column(
              children: [
                const WaveHeader()
                    .animate()
                    .fadeIn(duration: 600.ms)
                    .slideY(begin: -0.1, end: 0),
                const PlanosSection(),
                const QuoteSection(),
                const SizedBox(height: 80),
              ],
            ),
          ),
          SliverFillRemaining(
            hasScrollBody: false,
            child: Column(
              children: [
                const Spacer(),
                const Footer(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class WaveHeader extends StatelessWidget {
  const WaveHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = Responsive.isMobile(context);

    return Container(
      width: double.infinity,
      color: AppColors.softGray3,
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Column(
        children: [
          SvgPicture.asset(
            'assets/icon/waves.svg',
            width: isMobile ? 60 : 100,
            height: isMobile ? 25 : 40,
            colorFilter: const ColorFilter.mode(
              AppColors.niceBlue,
              BlendMode.srcIn,
            ),
          )
              .animate(onPlay: (controller) => controller.repeat(reverse: true))
              .moveY(
                  begin: -2,
                  end: 2,
                  duration: 2.seconds,
                  curve: Curves.easeInOut),
          const SizedBox(height: 10),
          Text(
            'Aulas',
            style: AppTheme.h1Style(context).copyWith(
              color: AppColors.gray2,
              fontSize: isMobile ? 36 : 56,
              fontWeight: FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}

class PlanosSection extends StatefulWidget {
  const PlanosSection({super.key});

  @override
  State<PlanosSection> createState() => _PlanosSectionState();
}

class _PlanosSectionState extends State<PlanosSection> {
  final ScrollController _scrollController = ScrollController();

  final List<Map<String, dynamic>> planos = [
    {
      'title': 'Bebês',
      'price': '100,00',
      'items': [
        'Público entre 6 meses e 3 anos',
        'Equipamentos fornecidos',
        'Horários de Segunda, quarta e sexta',
        '30 minutos de aula (acompanhamento pais)',
      ],
      'icons': 1,
    },
    {
      'title': 'Iniciantes',
      'price': '120,00',
      'items': [
        'Público entre 4 e 7 anos',
        'Equipamentos fornecidos',
        'Horários de Segunda, quarta e sexta',
        '1 hora de aula',
      ],
      'icons': 1,
    },
    {
      'title': 'Iniciados II',
      'price': '180,00',
      'items': [
        'Público a partir de 13 anos',
        'Equipamentos fornecidos',
        'Horários de terça à quinta',
        '1 hora de aula',
      ],
      'icons': 2,
    },
    {
      'title': 'Iniciados III',
      'price': '200,00',
      'items': [
        'Público a partir de 15 anos',
        'Equipamentos fornecidos',
        'Horários de terça, quinta e sabado',
        '2 horas de aula',
      ],
      'icons': 2,
    },
    {
      'title': 'Natação Adolecente',
      'price': '190,00',
      'items': [
        'Público a partir de 18 anos',
        'Equipamentos fornecidos',
        'Horários de Terça e Quinta',
        '2 horas de aula',
      ],
      'icons': 2,
    },
    {
      'title': 'Hidro-natação adultos',
      'price': '200,00',
      'items': [
        'Público a partir de 20 anos',
        'Equipamentos fornecidos',
        'Horários de Segunda à Sábado',
        '2 horas de aula',
      ],
      'icons': 3,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final bool isMobile = Responsive.isMobile(context);

    return Container(
      width: double.infinity,
      color: AppColors.softGray3,
      padding: const EdgeInsets.only(bottom: 80),
      child: Column(
        children: [
          // Slider Horizontal ou Lista Vertical para Mobile
          if (isMobile)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: AnimateList(
                  interval: 150.ms,
                  effects: [
                    FadeEffect(duration: 500.ms),
                    SlideEffect(begin: const Offset(0, 0.1))
                  ],
                  children: planos
                      .map((plano) => Padding(
                            padding: const EdgeInsets.only(bottom: 20),
                            child: PlanoCard(
                              title: plano['title'] ?? 'Plano',
                              price: plano['price'] ?? '0,00',
                              items: List<String>.from(plano['items'] ?? []),
                              iconCount: plano['icons'] ?? 1,
                              width: double.infinity,
                            ),
                          ))
                      .toList(),
                ),
              ),
            )
          else
            SizedBox(
              height: 540,
              child: ScrollConfiguration(
                behavior: MyCustomScrollBehavior(),
                child: ListView.builder(
                  controller: _scrollController,
                  scrollDirection: Axis.horizontal,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
                  itemCount: planos.length,
                  itemBuilder: (context, index) {
                    final plano = planos[index];
                    return Padding(
                      padding: const EdgeInsets.only(right: 30),
                      child: PlanoCard(
                        title: plano['title'] ?? 'Plano',
                        price: plano['price'] ?? '0,00',
                        items: List<String>.from(plano['items'] ?? []),
                        iconCount: plano['icons'] ?? 1,
                      )
                          .animate(delay: (index * 100).ms)
                          .fadeIn(duration: 500.ms)
                          .slideX(begin: 0.2, end: 0),
                    );
                  },
                ),
              ),
            ),
          const SizedBox(height: 60),
          // Texto Inferior
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: TextStyle(
                  fontSize: isMobile ? 16 : 18,
                  color: AppColors.gray2,
                  fontWeight: FontWeight.normal,
                ),
                children: [
                  const TextSpan(text: 'Possui um grupo com mais de '),
                  const TextSpan(
                    text: '3 pessoas',
                    style: TextStyle(
                      color: AppColors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextSpan(text: isMobile ? '?\n' : '? '),
                  const TextSpan(
                    text: 'Entre ',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const TextSpan(
                    text: 'em contato',
                    style: TextStyle(
                      color: AppColors.red,
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                  const TextSpan(
                    text: ' para obter um desconto personalizado',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ).animate().fadeIn(delay: 500.ms),
        ],
      ),
    );
  }
}

class PlanoCard extends StatefulWidget {
  final String title;
  final String price;
  final List<String> items;
  final int iconCount;
  final double width;

  const PlanoCard({
    super.key,
    required this.title,
    required this.price,
    required this.items,
    this.iconCount = 1,
    this.width = 380,
  });

  @override
  State<PlanoCard> createState() => _PlanoCardState();
}

class _PlanoCardState extends State<PlanoCard> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: AnimatedContainer(
        duration: 300.ms,
        transform: isHovered
            ? Matrix4.diagonal3Values(1.02, 1.02, 1.0)
            : Matrix4.identity(),
        width: widget.width,
        constraints: const BoxConstraints(minHeight: 450),
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(5),
          boxShadow: [
            BoxShadow(
              color: AppColors.niceBlue.withValues(alpha: 0.3),
              blurRadius: isHovered ? 30 : 20,
              offset: isHovered ? const Offset(0, 15) : const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Ícones no topo
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                widget.iconCount,
                (index) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: SvgPicture.asset(
                    'assets/icon/nadofit-planos.svg',
                    height: 35,
                    width: 35,
                    fit: BoxFit.contain,
                    colorFilter: const ColorFilter.mode(
                      AppColors.niceBlue,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 15),
            Text(
              widget.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.gray2,
              ),
            ),
            const SizedBox(height: 15),
            const Divider(color: Color(0xFFEFF4F9), thickness: 2),
            const SizedBox(height: 20),
            // Itens
            Column(
              children: widget.items
                  .map(
                    (item) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            margin: const EdgeInsets.only(top: 8),
                            width: 6,
                            height: 6,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.red,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              item,
                              style: const TextStyle(
                                fontSize: 14,
                                color: AppColors.gray2,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 20),
            const Divider(color: AppColors.softGray3, thickness: 2),
            const SizedBox(height: 20),
            // Preço
            RichText(
              text: TextSpan(
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: AppColors.niceBlue,
                ),
                children: [
                  TextSpan(text: 'R\$ ${widget.price}'),
                  const TextSpan(
                    text: ' / Mês',
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.niceBlue,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
     
            const SizedBox(height: 25),
            // Botão
            Container(
              height: 55,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1B262C), AppColors.niceBlue],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(5),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.niceBlue.withValues(alpha: 0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Material(
                color: AppColors.transparent,
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MatriculePage(
                          selectedPlanName: widget.title,
                        ),
                      ),
                    );
                  },
                  borderRadius: BorderRadius.circular(5),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize:
                          MainAxisSize.min, // Keep icon and text together
                      children: [
                        Icon(
                          Icons.check_box_outlined,
                          color: AppColors.white,
                          size: Responsive.isMobile(context) ? 18 : 22,
                        )
                            .animate(target: isHovered ? 1 : 0)
                            .shake(duration: 500.ms),
                        const SizedBox(width: 10), // Small gap
                        const Text(
                          'QUERO ME MATRICULAR!',
                          style: TextStyle(
                            color: AppColors.white,
                            fontWeight: FontWeight.w900,
                            fontSize: 11,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class QuoteSection extends StatelessWidget {
  const QuoteSection({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = Responsive.isMobile(context);

    return Container(
      width: double.infinity,
      height: isMobile ? 400 : 600,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/imagens/bg-intro.jpg'),
          fit: BoxFit.cover,
          alignment: Alignment.center,
          colorFilter: ColorFilter.mode(
            Color.fromARGB(160, 0, 0, 0),
            BlendMode.darken,
          ),
        ),
      ),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 900),
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '“A água é o seu elemento, supere seus limites a cada braçada”',
                textAlign: TextAlign.center,
                style: AppTheme.h1Style(context).copyWith(
                  color: AppColors.white,
                  fontSize: isMobile ? 28 : 56,
                  height: 1.2,
                ),
              ).animate().fadeIn(duration: 800.ms).scale(
                  begin: const Offset(0.9, 0.9), end: const Offset(1, 1)),
            ],
          ),
        ),
      ),
    );
  }
}
