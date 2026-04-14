import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme.dart';
import '../widgets/header.dart';
import '../widgets/footer.dart';

class ContatoPage extends StatelessWidget {
  const ContatoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = Responsive.isMobile(context);

    return Scaffold(
      backgroundColor: AppColors.white,
      drawer: const AppDrawer(activePage: 'CONTATO'),
      body: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: Header(activePage: 'CONTATO')),
          SliverToBoxAdapter(
            child: Column(
              children: [
                SizedBox(height: isMobile ? 30 : 60),
                Text(
                  'Contato',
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
                    child: Flex(
                      direction: isMobile ? Axis.vertical : Axis.horizontal,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Form Column
                        if (isMobile)
                          SizedBox(
                            width: double.infinity,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: _buildForm(),
                            ),
                          )
                        else
                          Expanded(
                            flex: 6,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: _buildForm(),
                            ),
                          ),
                        if (isMobile)
                          const SizedBox(height: 50)
                        else
                          const SizedBox(width: 100),
                        // Info Column
                        if (isMobile)
                          SizedBox(
                            width: double.infinity,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: _buildInfo(),
                            ),
                          )
                        else
                          Expanded(
                            flex: 4,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: _buildInfo(),
                            ),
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

  List<Widget> _buildForm() {
    return AnimateList(
      interval: 100.ms,
      effects: [
        FadeEffect(duration: 400.ms),
        SlideEffect(begin: const Offset(-0.05, 0))
      ],
      children: [
        const _Label(text: 'Nome'),
        const _InputField(),
        const SizedBox(height: 25),
        const _Label(text: 'E-mail'),
        const _InputField(),
        const SizedBox(height: 25),
        const _Label(text: 'Mensagem'),
        const _InputField(maxLines: 5),
        const SizedBox(height: 40),
        const _SubmitButton(),
      ],
    );
  }

  List<Widget> _buildInfo() {
    return AnimateList(
      interval: 100.ms,
      effects: [
        FadeEffect(duration: 400.ms),
        SlideEffect(begin: const Offset(0.05, 0))
      ],
      children: [
        const _InfoItem(
          icon: Icons.phone_outlined,
          title: 'Telefone:',
          value: '(94) 3778-2000',
        ),
        const SizedBox(height: 30),
        const _InfoItem(
          icon: Icons.email_outlined,
          title: 'Email:',
          value: 'crt-gerencia@mconline.com.br',
        ),
        const SizedBox(height: 30),
        const _InfoItem(
          icon: Icons.location_on_outlined,
          title: 'Endereço:',
          value:
              'Praça França, S/N\nVila Permanente, Tucuruí - PA\nCEP: 68.455-677',
        ),
        const SizedBox(height: 30),
        const _InfoItem(
          icon: Icons.access_time_outlined,
          title: 'Funcionamento:',
          value: 'Aberto 24 horas\nTodos os dias',
        ),
      ],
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
  final int maxLines;
  const _InputField({this.maxLines = 1});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.softGray3,
        borderRadius: BorderRadius.circular(5),
      ),
      child: TextField(
        maxLines: maxLines,
        decoration: const InputDecoration(
          border: InputBorder.none,
          contentPadding: EdgeInsets.all(15),
        ),
      ),
    );
  }
}

class _SubmitButton extends StatefulWidget {
  const _SubmitButton();

  @override
  State<_SubmitButton> createState() => _SubmitButtonState();
}

class _SubmitButtonState extends State<_SubmitButton> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: AnimatedContainer(
        duration: 200.ms,
        width: isHovered ? 270 : 250,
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
              blurRadius: isHovered ? 15 : 10,
              offset: isHovered ? const Offset(0, 6) : const Offset(0, 4),
            ),
          ],
        ),
        child: Material(
          color: AppColors.transparent,
          child: InkWell(
            onTap: () {},
            borderRadius: BorderRadius.circular(5),
            child: const Center(
              child: Text(
                'Enviar',
                style: TextStyle(
                  color: AppColors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _InfoItem({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: AppColors.gray2),
            const SizedBox(width: 8),
            Text(
              title,
              style: GoogleFonts.nunito(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.gray2,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          value,
          style: GoogleFonts.nunito(
            fontSize: 16,
            color: AppColors.gray2,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
