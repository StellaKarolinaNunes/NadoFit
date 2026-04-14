import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme.dart';
import '../widgets/header.dart';
import '../widgets/footer.dart';
import '../widgets/whatsapp_button.dart';
import '../services/blog_service.dart';

class BlogPage extends StatelessWidget {
  const BlogPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(activePage: 'BLOG'),
      floatingActionButton: const WhatsAppButton(),
      body: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: Header(activePage: 'BLOG')),
          const SliverToBoxAdapter(child: BlogSection()),
          SliverFillRemaining(
            hasScrollBody: false,
            child: Column(
              children: const [
                Spacer(),
                Footer(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BlogSection extends StatefulWidget {
  const BlogSection({super.key});

  @override
  State<BlogSection> createState() => _BlogSectionState();
}

class _BlogSectionState extends State<BlogSection> {
  List<Map<String, String>> _blogs = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadBlogs();
  }

  Future<void> _loadBlogs() async {
    final blogs = await BlogService.fetchLatestBlogs();
    if (mounted) {
      setState(() {
        _blogs = blogs;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isMobile = Responsive.isMobile(context);

    return Container(
      padding:
          EdgeInsets.symmetric(horizontal: isMobile ? 20 : 80, vertical: 60),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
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
                  .animate(
                      onPlay: (controller) => controller.repeat(reverse: true))
                  .moveY(
                      begin: -2,
                      end: 2,
                      duration: 2.seconds,
                      curve: Curves.easeInOut),
              const SizedBox(height: 10),
              Text(
                'Blog de Saúde & Natação',
                style: AppTheme.h1Style(context).copyWith(
                  color: AppColors.gray2,
                  fontSize: isMobile ? 36 : 56,
                  fontWeight: FontWeight.normal,
                ),
              ),
              const SizedBox(height: 50),
              if (_isLoading)
                const Center(child: CircularProgressIndicator())
              else
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: isMobile ? 1 : 4,
                    mainAxisSpacing: 30,
                    crossAxisSpacing: 20,
                    childAspectRatio: isMobile ? 0.8 : 0.55,
                  ),
                  itemCount: _blogs.length,
                  itemBuilder: (context, index) {
                    final blog = _blogs[index];
                    return BlogCard(
                      title: blog['title']!,
                      category: blog['category']!,
                      content: blog['content']!,
                      url: blog['url']!,
                    )
                        .animate()
                        .fadeIn(delay: (200 * index).ms)
                        .slideY(begin: 0.1, end: 0);
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class BlogCard extends StatefulWidget {
  final String title;
  final String category;
  final String content;
  final String url;

  const BlogCard({
    super.key,
    required this.title,
    required this.category,
    required this.content,
    required this.url,
  });

  @override
  State<BlogCard> createState() => _BlogCardState();
}

class _BlogCardState extends State<BlogCard> {
  bool isHovered = false;

  Future<void> _launchURL() async {
    final Uri url = Uri.parse(widget.url);
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }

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
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: AppColors.white,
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
          children: [
            // Ícone no topo
            SvgPicture.asset(
              'assets/icon/nadofit-planos.svg',
              height: 40,
              colorFilter: const ColorFilter.mode(
                AppColors.niceBlue,
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(height: 20),
            // Título do Blog
            Text(
              widget.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.gray2,
                height: 1.2,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 15),
            const Divider(color: AppColors.softGray3, thickness: 2),
            const SizedBox(height: 15),
            // Categoria
            Text(
              widget.category,
              style: const TextStyle(
                color: AppColors.niceBlue,
                fontWeight: FontWeight.bold,
                fontSize: 12,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 10),
            // Descrição (Content)
            Expanded(
              child: Text(
                widget.content,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.gray2,
                  fontSize: 14,
                  height: 1.5,
                ),
                maxLines: 5,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(height: 15),
            const Divider(color: AppColors.softGray3, thickness: 2),
            const SizedBox(height: 20),
            // Botão
            Container(
              height: 55,
              width: double.infinity,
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
                color: Colors.transparent,
                child: InkWell(
                  onTap: _launchURL,
                  borderRadius: BorderRadius.circular(5),
                  child: const Center(
                    child: Text(
                      'LER ARTIGO COMPLETO',
                      style: TextStyle(
                        color: AppColors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        letterSpacing: 1.1,
                      ),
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
