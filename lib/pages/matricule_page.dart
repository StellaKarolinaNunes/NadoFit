import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme.dart';
import '../widgets/header.dart';
import '../widgets/footer.dart';

class MatriculePage extends StatefulWidget {
  final String? selectedPlanName;
  const MatriculePage({super.key, this.selectedPlanName});

  @override
  State<MatriculePage> createState() => _MatriculePageState();
}

class _MatriculePageState extends State<MatriculePage> {
  late String selectedPlan;
  String selectedPayMethod = 'Crédito';

  @override
  void initState() {
    super.initState();
    // Inicia com o plano vindo via parâmetro ou 'Bebês' por padrão
    selectedPlan = widget.selectedPlanName ?? 'Bebês';
  }

  final List<Map<String, dynamic>> planosValues = [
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
    final currentPlan = planosValues.firstWhere((p) => p['title'] == selectedPlan);
    final bool isMobile = Responsive.isMobile(context);

    return Scaffold(
      backgroundColor: AppColors.white,
      drawer: const AppDrawer(activePage: 'MATRICULE-SE'),
      body: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: Header(activePage: 'MATRICULE-SE')),
          SliverToBoxAdapter(
            child: Column(
              children: [
                SizedBox(height: isMobile ? 30 : 60),
                Text(
                  'Matricule-se',
                  style: AppTheme.h1Style(context).copyWith(
                    color: AppColors.gray2,
                    fontSize: isMobile ? 36 : 64,
                    fontWeight: FontWeight.normal,
                  ),
                ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.1, end: 0),
                SizedBox(height: isMobile ? 30 : 60),
                Center(
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 1200),
                    padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 40),
                    child: Column(
                      children: [
                        Flex(
                          direction: isMobile ? Axis.vertical : Axis.horizontal,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Coluna 1: Dados Pessoais e Endereço
                            if (isMobile)
                              SizedBox(
                                width: double.infinity,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: _buildDataColumn(),
                                ),
                              )
                            else
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: _buildDataColumn(),
                                ),
                              ),
                            if (isMobile) const SizedBox(height: 50) else const SizedBox(width: 40),
                            
                            // Coluna 2: Forma de Pagamento
                            if (isMobile)
                              SizedBox(
                                width: double.infinity,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: _buildPaymentColumn(currentPlan),
                                ),
                              )
                            else
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: _buildPaymentColumn(currentPlan),
                                ),
                              ),
                            if (isMobile) const SizedBox(height: 50) else const SizedBox(width: 40),

                            // Coluna 3: Escolha do Plano
                            if (isMobile)
                              SizedBox(
                                width: double.infinity,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: _buildPlanColumn(currentPlan),
                                ),
                              )
                            else
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: _buildPlanColumn(currentPlan),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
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

  List<Widget> _buildDataColumn() {
    return AnimateList(
      interval: 100.ms,
      effects: [FadeEffect(duration: 400.ms), SlideEffect(begin: const Offset(-0.05, 0))],
      children: [
        const _SectionTitle(title: 'Dados Pessoais'),
        const _Label(text: 'Nome Completo'),
        const _InputField(hint: 'Digite seu nome'),
        const SizedBox(height: 20),
        const _Label(text: 'E-mail'),
        const _InputField(hint: 'exemplo@email.com'),
        const SizedBox(height: 20),
        const _Label(text: 'CPF'),
        const _InputField(hint: '000.000.000-00'),
        
        const SizedBox(height: 50),
        const _SectionTitle(title: 'Endereço'),
        const _Label(text: 'Endereço'),
        const _InputField(hint: 'Rua, nº, Bairro'),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _Label(text: 'Cidade'),
                  const _InputField(hint: 'Sua cidade'),
                ],
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _Label(text: 'CEP'),
                  const _InputField(hint: '00.000-000'),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        const _Label(text: 'Estado'),
        const _DropdownField(hint: 'Selecione um estado'),
      ],
    );
  }

  List<Widget> _buildPlanColumn(Map<String, dynamic> currentPlan) {
    return [
      const _SectionTitle(title: 'Escolha um Plano').animate().fadeIn(),
      // Seletor de Planos Horizontal
      Container(
        decoration: BoxDecoration(
          color: AppColors.softGray3,
          borderRadius: BorderRadius.circular(5),
        ),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: planosValues.map((p) => GestureDetector(
              onTap: () => setState(() => selectedPlan = p['title']),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                decoration: BoxDecoration(
                  border: Border(
                    right: const BorderSide(color: AppColors.white, width: 2),
                    bottom: BorderSide(
                      color: selectedPlan == p['title'] ? AppColors.niceBlue : Colors.transparent,
                      width: 3,
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: selectedPlan == p['title'] ? AppColors.niceBlue : AppColors.softGray2,
                          width: 2,
                        ),
                        color: selectedPlan == p['title'] ? AppColors.niceBlue : Colors.transparent,
                      ),
                      child: selectedPlan == p['title'] 
                        ? Center(child: Container(width: 6, height: 6, decoration: const BoxDecoration(color: AppColors.white, shape: BoxShape.circle)))
                        : null,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      p['title'],
                      style: GoogleFonts.nunito(
                        fontWeight: selectedPlan == p['title'] ? FontWeight.bold : FontWeight.normal,
                        color: selectedPlan == p['title'] ? AppColors.niceBlue : AppColors.gray3,
                      ),
                    ),
                  ],
                ),
              ),
            )).toList(),
          ),
        ),
      ).animate().fadeIn(delay: 200.ms),
      const SizedBox(height: 30),
      // Card de Detalhes do Plano Selecionado
      _MiniPlanCard(
        key: ValueKey(selectedPlan),
        title: currentPlan['title'],
        price: currentPlan['price'],
        items: currentPlan['items'],
        iconCount: currentPlan['icons'],
      ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.05, end: 0),
    ];
  }

  List<Widget> _buildPaymentColumn(Map<String, dynamic> currentPlan) {
    return [
      const _SectionTitle(title: 'Forma de Pagamento').animate().fadeIn(delay: 300.ms),
      Row(
        children: [
          _PaymentOption(
            label: 'Crédito',
            isSelected: selectedPayMethod == 'Crédito',
            onTap: () => setState(() => selectedPayMethod = 'Crédito'),
          ),
          const SizedBox(width: 10),
          _PaymentOption(
            label: 'Débito',
            isSelected: selectedPayMethod == 'Débito',
            onTap: () => setState(() => selectedPayMethod = 'Débito'),
          ),
          const SizedBox(width: 10),
          _PaymentOption(
            label: 'Pix',
            isSelected: selectedPayMethod == 'Pix',
            onTap: () => setState(() => selectedPayMethod = 'Pix'),
          ),
        ],
      ).animate().fadeIn(delay: 400.ms).slideX(begin: 0.05, end: 0),
      const SizedBox(height: 30),
      
      if (selectedPayMethod != 'Pix') ...[
        const _Label(text: 'Nome do Cartão'),
        const _InputField(hint: 'Nome impresso no cartão'),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _Label(text: 'Validade'),
                  const _InputField(hint: 'MM/AA'),
                ],
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _Label(text: 'Cód. Segurança'),
                  const _InputField(hint: '000'),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        const _Label(text: 'Número do Cartão'),
        const _InputField(hint: '0000 0000 0000 0000'),
      ] else ...[
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.softGray3,
            borderRadius: BorderRadius.circular(5),
          ),
          child: Column(
            children: [
              const Icon(Icons.qr_code_2, size: 100, color: AppColors.niceBlue).animate(onPlay: (c) => c.repeat()).shimmer(duration: 2.seconds),
              const SizedBox(height: 10),
              Text(
                'O QR Code para pagamento será gerado após clicar em "Realizar Matrícula"',
                textAlign: TextAlign.center,
                style: GoogleFonts.nunito(color: AppColors.gray2),
              ),
            ],
          ),
        ).animate().fadeIn().scale(begin: const Offset(0.95, 0.95)),
      ],
      const SizedBox(height: 40),
      const Divider(color: AppColors.softGray3, thickness: 2),
      const SizedBox(height: 20),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'TOTAL A PAGAR:',
            style: GoogleFonts.nunito(
              fontSize: 16,
              fontWeight: FontWeight.w900,
              color: AppColors.gray2,
              letterSpacing: 1.0,
            ),
          ),
          Text(
            'R\$ ${currentPlan['price']}',
            style: GoogleFonts.nunito(
              fontSize: 24,
              fontWeight: FontWeight.w900,
              color: AppColors.niceBlue,
            ),
          ),
        ],
      ).animate(key: ValueKey(currentPlan['price'])).fadeIn().slideX(begin: 0.1, end: 0),
      const SizedBox(height: 50),
      const _EnrollButton(),
      const SizedBox(height: 20),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.lock_outline, color: AppColors.gray3, size: 16),
          const SizedBox(width: 8),
          Text(
            'Informações seguras e criptografadas',
            style: GoogleFonts.nunito(
              color: AppColors.gray3,
              fontSize: 14,
            ),
          ),
        ],
      ).animate().fadeIn(delay: 600.ms),
    ];
  }
}

class _MiniPlanCard extends StatelessWidget {
  final String title;
  final String price;
  final List<String> items;
  final int iconCount;

  const _MiniPlanCard({
    super.key,
    required this.title,
    required this.price,
    required this.items,
    required this.iconCount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 30),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(5),
        boxShadow: [
          BoxShadow(
            color: AppColors.gray.withValues(alpha: 0.08),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          // Ondas
          SvgPicture.asset(
            'assets/icon/waves.svg',
            width: 80,
            height: 30,
            colorFilter: const ColorFilter.mode(AppColors.niceBlue, BlendMode.srcIn),
          ),
          const SizedBox(height: 15),
          // Título do Plano
          Text(
            title,
            style: GoogleFonts.alice(
              fontSize: 32,
              fontWeight: FontWeight.normal,
              color: AppColors.gray2,
            ),
          ),
          const SizedBox(height: 20),
          const Divider(color: AppColors.softGray3, thickness: 2),
          const SizedBox(height: 20),
          // Itens do Plano
          Column(
            children: items.map((item) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 6),
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: AppColors.red,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Text(
                      item,
                      style: GoogleFonts.nunito(
                        fontSize: 16,
                        color: AppColors.gray2,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            )).toList(),
          ),
          const SizedBox(height: 20),
          const Divider(color: AppColors.softGray3, thickness: 2),
          const SizedBox(height: 20),
          // Preço
          RichText(
            text: TextSpan(
              style: const TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.w900,
                color: AppColors.niceBlue,
              ),
              children: [
                TextSpan(text: 'R\$ $price'),
                TextSpan(
                  text: ' / Mês',
                  style: GoogleFonts.nunito(
                    fontSize: 18,
                    fontWeight: FontWeight.normal,
                    color: AppColors.niceBlue,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25.0),
      child: Text(
        title.toUpperCase(),
        style: GoogleFonts.nunito(
          fontSize: 14,
          fontWeight: FontWeight.w900,
          letterSpacing: 1.5,
          color: AppColors.niceBlue,
        ),
      ),
    );
  }
}

class _Label extends StatelessWidget {
  final String text;
  const _Label({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        text,
        style: GoogleFonts.nunito(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: AppColors.gray2,
        ),
      ),
    );
  }
}

class _InputField extends StatelessWidget {
  final String hint;
  const _InputField({required this.hint});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.softGray3,
        borderRadius: BorderRadius.circular(5),
      ),
      child: TextField(
        maxLines: 1,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.nunito(color: AppColors.softGray2, fontSize: 14),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(15),
        ),
      ),
    );
  }
}

class _DropdownField extends StatelessWidget {
  final String hint;
  const _DropdownField({required this.hint});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: AppColors.softGray3,
        borderRadius: BorderRadius.circular(5),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          hint: Text(hint, style: GoogleFonts.nunito(color: AppColors.softGray2, fontSize: 14)),
          items: const [],
          onChanged: (_) {},
          icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.niceBlue),
        ),
      ),
    );
  }
}

class _PaymentOption extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _PaymentOption({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 50,
          decoration: BoxDecoration(
            color: AppColors.softGray3,
            borderRadius: BorderRadius.circular(5),
            border: isSelected ? Border.all(color: AppColors.niceBlue, width: 2) : null,
          ),
          child: Center(
            child: Text(
              label,
              style: GoogleFonts.nunito(
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected ? AppColors.niceBlue : AppColors.gray3,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _EnrollButton extends StatefulWidget {
  const _EnrollButton();

  @override
  State<_EnrollButton> createState() => _EnrollButtonState();
}

class _EnrollButtonState extends State<_EnrollButton> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: AnimatedContainer(
        duration: 200.ms,
        transform: isHovered ? Matrix4.diagonal3Values(1.02, 1.02, 1.0) : Matrix4.identity(),
        width: isHovered ? 430 : 400,
        height: 60,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF0E1823), Color(0xFF2189EF)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(5),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF2189EF).withValues(alpha: 0.3),
              blurRadius: isHovered ? 20 : 10,
              offset: isHovered ? const Offset(0, 6) : const Offset(0, 4),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {},
            borderRadius: BorderRadius.circular(5),
            child: const Center(
              child: Text(
                'Realizar Matrícula',
                style: TextStyle(
                  color: AppColors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  letterSpacing: 1.0,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
