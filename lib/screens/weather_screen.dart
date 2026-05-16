import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:projet/theme/app_colors.dart';
import 'package:projet/widgets/app_widgets.dart';

class WeatherDay {
  const WeatherDay({
    required this.day,
    required this.temp,
    required this.icon,
    required this.condition,
  });

  final String day;
  final int temp;
  final IconData icon;
  final String condition;
}

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final _cities = ['Paris', 'Lyon', 'Marseille', 'Bordeaux', 'Lille'];
  String _selectedCity = 'Paris';

  static const _weatherData = {
    'Paris': (temp: 18, condition: 'Nuageux', icon: Icons.cloud_rounded, humidity: 62, wind: 14),
    'Lyon': (temp: 21, condition: 'Ensoleillé', icon: Icons.wb_sunny_rounded, humidity: 45, wind: 8),
    'Marseille': (temp: 24, condition: 'Clair', icon: Icons.wb_sunny_outlined, humidity: 38, wind: 22),
    'Bordeaux': (temp: 19, condition: 'Pluie légère', icon: Icons.grain_rounded, humidity: 78, wind: 11),
    'Lille': (temp: 15, condition: 'Venté', icon: Icons.air_rounded, humidity: 55, wind: 28),
  };

  List<WeatherDay> get _forecast => const [
        WeatherDay(day: 'Lun', temp: 17, icon: Icons.cloud_rounded, condition: 'Nuageux'),
        WeatherDay(day: 'Mar', temp: 19, icon: Icons.wb_sunny_rounded, condition: 'Soleil'),
        WeatherDay(day: 'Mer', temp: 16, icon: Icons.grain_rounded, condition: 'Pluie'),
        WeatherDay(day: 'Jeu', temp: 20, icon: Icons.wb_cloudy_rounded, condition: 'Variable'),
        WeatherDay(day: 'Ven', temp: 22, icon: Icons.wb_sunny_rounded, condition: 'Clair'),
      ];

  @override
  Widget build(BuildContext context) {
    final weather = _weatherData[_selectedCity]!;

    return FeatureScaffold(
      title: 'Météo',
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 44,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _cities.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, i) {
                  final city = _cities[i];
                  final selected = city == _selectedCity;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedCity = city),
                    child: GlassContainer(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 10,
                      ),
                      borderRadius: 16,
                      gradient: selected
                          ? const LinearGradient(
                              colors: [Color(0xFF6C63FF), Color(0xFF48C6EF)],
                            )
                          : null,
                      child: Text(
                        city,
                        style: GoogleFonts.plusJakartaSans(
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
            GlassContainer(
              padding: const EdgeInsets.all(28),
              borderRadius: 28,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.accentStart.withValues(alpha: 0.25),
                  AppColors.accentEnd.withValues(alpha: 0.12),
                ],
              ),
              child: Column(
                children: [
                  Icon(weather.icon, size: 80, color: AppColors.accentEnd),
                  const SizedBox(height: 12),
                  Text(
                    '$_selectedCity, France',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${weather.temp}°',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 72,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                      height: 1,
                    ),
                  ),
                  Text(
                    weather.condition,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: AppColors.accentEnd,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _WeatherStat(
                        icon: Icons.water_drop_outlined,
                        label: 'Humidité',
                        value: '${weather.humidity}%',
                      ),
                      _WeatherStat(
                        icon: Icons.air_rounded,
                        label: 'Vent',
                        value: '${weather.wind} km/h',
                      ),
                      _WeatherStat(
                        icon: Icons.visibility_rounded,
                        label: 'Visibilité',
                        value: '10 km',
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            const SectionHeader(
              title: 'Prévisions',
              subtitle: '5 prochains jours',
            ),
            const SizedBox(height: 14),
            ..._forecast.map(
              (day) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: GlassContainer(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 14,
                  ),
                  borderRadius: 18,
                  child: Row(
                    children: [
                      SizedBox(
                        width: 44,
                        child: Text(
                          day.day,
                          style: GoogleFonts.plusJakartaSans(
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      Icon(day.icon, color: AppColors.accentEnd, size: 28),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          day.condition,
                          style: GoogleFonts.plusJakartaSans(
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Text(
                        '${day.temp}°',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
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

class _WeatherStat extends StatelessWidget {
  const _WeatherStat({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: AppColors.textMuted, size: 22),
        const SizedBox(height: 6),
        Text(
          value,
          style: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 11,
            color: AppColors.textMuted,
          ),
        ),
      ],
    );
  }
}
