import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:projet/models/project_data.dart';
import 'package:projet/screens/calculator_screen.dart';
import 'package:projet/screens/login_screen.dart';
import 'package:projet/screens/products_screen.dart';
import 'package:projet/screens/profile_screen.dart';
import 'package:projet/screens/weather_screen.dart';
import 'package:projet/theme/app_colors.dart';
import 'package:projet/widgets/app_widgets.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Color(0xFF0A0B12),
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const ProjetApp());
}

final _navigatorKey = GlobalKey<NavigatorState>();

class ProjetApp extends StatelessWidget {
  const ProjetApp({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = GoogleFonts.plusJakartaSansTextTheme(
      ThemeData.dark(useMaterial3: true).textTheme,
    );

    return MaterialApp(
      navigatorKey: _navigatorKey,
      title: 'Projet',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.accentStart,
          brightness: Brightness.dark,
          surface: AppColors.backgroundMid,
        ),
        scaffoldBackgroundColor: AppColors.backgroundBottom,
        textTheme: textTheme,
        appBarTheme: AppBarTheme(
          elevation: 0,
          scrolledUnderElevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: AppColors.textPrimary,
          titleTextStyle: GoogleFonts.plusJakartaSans(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: AppColors.accentStart,
          foregroundColor: Colors.white,
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        navigationBarTheme: NavigationBarThemeData(
          height: 72,
          backgroundColor: const Color(0xE6101118),
          indicatorColor: AppColors.accentStart.withValues(alpha: 0.25),
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            final selected = states.contains(WidgetState.selected);
            return GoogleFonts.plusJakartaSans(
              fontSize: 11,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              color: selected ? AppColors.textPrimary : AppColors.textMuted,
            );
          }),
          iconTheme: WidgetStateProperty.resolveWith((states) {
            final selected = states.contains(WidgetState.selected);
            return IconThemeData(
              color: selected ? AppColors.accentEnd : AppColors.textMuted,
              size: 24,
            );
          }),
        ),
      ),
      home: const ProjetDashboard(),
      routes: {
        '/login': (_) => const LoginScreen(),
        '/profile': (_) => const ProfileScreen(),
        '/products': (_) => const ProductsScreen(),
        '/calculator': (_) => const CalculatorScreen(),
        '/weather': (_) => const WeatherScreen(),
      },
    );
  }
}

class ProjetDashboard extends StatefulWidget {
  const ProjetDashboard({super.key});

  @override
  State<ProjetDashboard> createState() => _ProjetDashboardState();
}

class _ProjetDashboardState extends State<ProjetDashboard>
    with TickerProviderStateMixin {
  int _navIndex = 0;
  final _scrollController = ScrollController();
  late final AnimationController _fadeController;

  static const _projects = [
    ProjectData(
      title: 'Écran connexion',
      description: 'Authentification moderne avec validation fluide.',
      icon: Icons.login_rounded,
      gradient: [Color(0xFF7C5CFF), Color(0xFF5B8DEF)],
    ),
    ProjectData(
      title: 'Profil utilisateur',
      description: 'Profil élégant avec avatar et préférences.',
      icon: Icons.person_rounded,
      gradient: [Color(0xFFFF6B9D), Color(0xFFFF8E53)],
    ),
    ProjectData(
      title: 'Liste produits',
      description: 'Catalogue e-commerce avec grille responsive.',
      icon: Icons.shopping_bag_rounded,
      gradient: [Color(0xFF5CE1E6), Color(0xFF3DDC97)],
    ),
    ProjectData(
      title: 'Calculatrice',
      description: 'Interface minimaliste et gestes intuitifs.',
      icon: Icons.calculate_rounded,
      gradient: [Color(0xFFFFD93D), Color(0xFFFF8E53)],
    ),
    ProjectData(
      title: 'Application météo simple',
      description: 'Prévisions animées et design atmosphérique.',
      icon: Icons.cloud_rounded,
      gradient: [Color(0xFF6C63FF), Color(0xFF48C6EF)],
    ),
  ];

  static const _resources = [
    ResourceData(
      title: 'Flutter officiel',
      subtitle: 'flutter.dev',
      icon: Icons.flutter_dash_rounded,
      url: 'https://flutter.dev',
    ),
    ResourceData(
      title: 'Documentation Flutter Widgets',
      subtitle: 'API Widgets complète',
      icon: Icons.widgets_rounded,
      url: 'https://docs.flutter.dev/ui/widgets',
    ),
    ResourceData(
      title: 'Dart officiel',
      subtitle: 'dart.dev',
      icon: Icons.code_rounded,
      url: 'https://dart.dev',
    ),
    ResourceData(
      title: 'Flutter Codelabs Google',
      subtitle: 'Tutoriels guidés',
      icon: Icons.school_rounded,
      url: 'https://docs.flutter.dev/codelabs',
    ),
  ];

  static const _routes = [
    '/login',
    '/profile',
    '/products',
    '/calculator',
    '/weather',
  ];

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _openProject(int index) {
    HapticFeedback.selectionClick();
    final nav = _navigatorKey.currentState ?? Navigator.of(context);
    nav.pushNamed(_routes[index]);
  }

  void _onFabPressed() {
    HapticFeedback.mediumImpact();
    _openProject(0);
  }

  void _onNavTap(int index) {
    HapticFeedback.selectionClick();
    setState(() => _navIndex = index);
    if (index == 1) {
      _scrollController.animateTo(
        280,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      appBar: _ProjetAppBar(onMenuTap: () => HapticFeedback.lightImpact()),
      body: GradientBackground(
        child: SafeArea(
              bottom: false,
              child: SingleChildScrollView(
                controller: _scrollController,
                physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                padding: EdgeInsets.fromLTRB(
                  20,
                  8,
                  20,
                  120 + MediaQuery.paddingOf(context).bottom,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _HeroSection(),
                    const SizedBox(height: 32),
                    SectionHeader(
                      title: 'Mes projets',
                      subtitle: '5 écrans à explorer',
                      trailing: GlassChip(
                        label: '${_projects.length}',
                        icon: Icons.layers_rounded,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ...List.generate(_projects.length, (index) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: ProjectCard(
                          data: _projects[index],
                          onTap: () => _openProject(index),
                        ),
                      );
                    }),
                    const SizedBox(height: 28),
                    const SectionHeader(
                      title: 'Ressources utiles',
                      subtitle: 'Liens essentiels pour progresser',
                    ),
                    const SizedBox(height: 16),
                    ...List.generate(_resources.length, (index) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: AnimatedListItem(
                          index: index + _projects.length,
                          child: ResourceCard(data: _resources[index]),
                        ),
                      );
                    }),
                  ],
                ),
              ),
        ),
      ),
      floatingActionButton: ScaleTransition(
        scale: Tween<double>(begin: 0.9, end: 1).animate(
          CurvedAnimation(parent: _fadeController, curve: Curves.elasticOut),
        ),
        child: FloatingActionButton.extended(
          onPressed: _onFabPressed,
          icon: const Icon(Icons.add_rounded),
          label: Text(
            'Nouveau',
            style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w700),
          ),
        ),
      ),
      bottomNavigationBar: _ProjetBottomNav(
        currentIndex: _navIndex,
        onTap: _onNavTap,
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const GlassBadge(label: 'Flutter Project'),
        const SizedBox(height: 20),
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: AppColors.heroGradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ).createShader(bounds),
          child: Text(
            'Projet',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 52,
              fontWeight: FontWeight.w800,
              height: 1.05,
              letterSpacing: -1.5,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Essaie de créer des applications modernes',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            height: 1.5,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            _StatPill(icon: Icons.rocket_launch_rounded, label: '5 projets'),
            const SizedBox(width: 10),
            _StatPill(icon: Icons.auto_awesome_rounded, label: 'Material 3'),
          ],
        ),
      ],
    );
  }
}

class _StatPill extends StatelessWidget {
  const _StatPill({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      borderRadius: 20,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: AppColors.accentEnd),
          const SizedBox(width: 8),
          Text(
            label,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProjetAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _ProjetAppBar({required this.onMenuTap});

  final VoidCallback onMenuTap;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 8);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: const LinearGradient(
                colors: [AppColors.accentStart, AppColors.accentEnd],
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.accentStart.withValues(alpha: 0.4),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Icon(
              Icons.dashboard_rounded,
              size: 20,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 12),
          Text(
            'Dashboard',
            style: GoogleFonts.plusJakartaSans(
              fontWeight: FontWeight.w700,
              fontSize: 18,
            ),
          ),
        ],
      ),
      actions: [
        _AppBarIconButton(
          icon: Icons.notifications_none_rounded,
          onTap: onMenuTap,
        ),
        _AppBarIconButton(icon: Icons.more_horiz_rounded, onTap: onMenuTap),
        const SizedBox(width: 8),
      ],
    );
  }
}

class _AppBarIconButton extends StatelessWidget {
  const _AppBarIconButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 4),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: GlassContainer(
          padding: const EdgeInsets.all(10),
          borderRadius: 14,
          child: Icon(icon, size: 22, color: AppColors.textPrimary),
        ),
      ),
    );
  }
}

class _ProjetBottomNav extends StatelessWidget {
  const _ProjetBottomNav({
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: onTap,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Accueil',
          ),
          NavigationDestination(
            icon: Icon(Icons.folder_outlined),
            selectedIcon: Icon(Icons.folder_rounded),
            label: 'Projets',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_outline_rounded),
            selectedIcon: Icon(Icons.bookmark_rounded),
            label: 'Favoris',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings_rounded),
            label: 'Réglages',
          ),
        ],
      ),
    );
  }
}
