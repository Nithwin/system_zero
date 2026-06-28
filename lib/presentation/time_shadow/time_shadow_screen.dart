import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/glowing_widgets.dart';
import '../../providers.dart';

/// Time Shadow screen — reads addiction waste data from Drift DB
/// and computes opportunity cost metrics.
class TimeShadowScreen extends ConsumerWidget {
  const TimeShadowScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final addictionsAsync = ref.watch(trackedAddictionsProvider);

    return Scaffold(
      backgroundColor: AppTheme.backgroundDark,
      body: SafeArea(
        child: addictionsAsync.when(
          loading: () => const Center(child: CircularProgressIndicator(color: AppTheme.neonCyan)),
          error: (e, _) => Center(child: Text('Error: $e', style: const TextStyle(color: AppTheme.systemRed))),
          data: (addictions) {
            // Calculate totals from real DB data
            int totalMinutesPerDay = 0;
            double totalDailySpending = 0;
            for (final a in addictions) {
              totalMinutesPerDay += a.avgMinutesWastedPerDay;
              totalDailySpending += a.avgDailyFinancialCost;
            }

            // Estimate lifetime waste (assume 2 years of addiction)
            final totalHoursWasted = (totalMinutesPerDay * 365 * 2) ~/ 60;
            final totalMoneyWasted = totalDailySpending * 365 * 2;

            final booksCouldRead = totalHoursWasted ~/ 5;
            final skillsMastered = totalHoursWasted ~/ 100;
            final workoutsCompleted = totalHoursWasted;
            final moviesWatched = totalHoursWasted ~/ 2;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Text('TIME SHADOW', style: GoogleFonts.jetBrainsMono(
                    color: AppTheme.neonPurple, fontSize: 12, letterSpacing: 4,
                  )).animate().fadeIn(),
                  const SizedBox(height: 8),
                  Text('Your Lost Potential', style: GoogleFonts.outfit(
                    color: AppTheme.textPrimary, fontSize: 26, fontWeight: FontWeight.bold,
                  )).animate().fadeIn(delay: 100.ms).slideY(begin: -0.05),
                  const SizedBox(height: 4),
                  Text(
                    addictions.isEmpty
                        ? 'Complete onboarding to see your time shadow.'
                        : 'This is what addiction has cost you so far.',
                    style: GoogleFonts.outfit(color: AppTheme.textMuted, fontSize: 14),
                  ).animate().fadeIn(delay: 200.ms),

                  const SizedBox(height: 24),

                  // ─── Shocking Stats Cards ───
                  Row(
                    children: [
                      Expanded(child: _buildShockCard(
                        icon: Icons.access_time_filled,
                        value: '${totalHoursWasted}h',
                        label: 'Hours Lost',
                        color: AppTheme.systemRed,
                      )),
                      const SizedBox(width: 12),
                      Expanded(child: _buildShockCard(
                        icon: Icons.attach_money,
                        value: '\$${totalMoneyWasted.toStringAsFixed(0)}',
                        label: 'Money Burned',
                        color: AppTheme.neonPurple,
                      )),
                    ],
                  ).animate().fadeIn(delay: 300.ms).scale(begin: const Offset(0.95, 0.95)),

                  const SizedBox(height: 24),

                  // ─── Alternative Reality ───
                  Text('ALTERNATIVE REALITY', style: GoogleFonts.jetBrainsMono(
                    color: AppTheme.textMuted, fontSize: 11, letterSpacing: 3,
                  )),
                  const SizedBox(height: 8),
                  Text('What you could have done instead:', style: GoogleFonts.outfit(
                    color: AppTheme.textMuted, fontSize: 13,
                  )),
                  const SizedBox(height: 16),

                  _buildAlternativeRow(Icons.menu_book, '$booksCouldRead books read', AppTheme.neonCyan),
                  _buildAlternativeRow(Icons.code, '$skillsMastered programming skills mastered', AppTheme.neonPurple),
                  _buildAlternativeRow(Icons.fitness_center, '$workoutsCompleted gym sessions completed', AppTheme.neonCyan),
                  _buildAlternativeRow(Icons.movie, '$moviesWatched movies watched', AppTheme.neonPurple),

                  const SizedBox(height: 24),

                  // ─── Per-Addiction Breakdown ───
                  if (addictions.isNotEmpty) ...[
                    Text('PER-ADDICTION WASTE', style: GoogleFonts.jetBrainsMono(
                      color: AppTheme.textMuted, fontSize: 11, letterSpacing: 3,
                    )),
                    const SizedBox(height: 12),
                    ...addictions.asMap().entries.map((entry) {
                      final i = entry.key;
                      final a = entry.value;
                      final yearlyHours = (a.avgMinutesWastedPerDay * 365) ~/ 60;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: GlassCard(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(a.name, style: GoogleFonts.outfit(
                                  color: AppTheme.textPrimary, fontSize: 14, fontWeight: FontWeight.w500,
                                )),
                              ),
                              Text('${a.avgMinutesWastedPerDay} min/day', style: GoogleFonts.jetBrainsMono(
                                color: AppTheme.systemRed, fontSize: 12,
                              )),
                              const SizedBox(width: 12),
                              Text('~${yearlyHours}h/yr', style: GoogleFonts.jetBrainsMono(
                                color: AppTheme.textMuted, fontSize: 11,
                              )),
                            ],
                          ),
                        ),
                      ).animate().fadeIn(delay: (400 + i * 80).ms);
                    }),
                    const SizedBox(height: 24),
                  ],

                  // ─── Weekly Waste Chart ───
                  Text('WEEKLY BREAKDOWN', style: GoogleFonts.jetBrainsMono(
                    color: AppTheme.textMuted, fontSize: 11, letterSpacing: 3,
                  )),
                  const SizedBox(height: 16),
                  GlassCard(
                    child: SizedBox(
                      height: 200,
                      child: BarChart(
                        BarChartData(
                          alignment: BarChartAlignment.spaceAround,
                          maxY: (totalMinutesPerDay / 60).ceilToDouble().clamp(1, 24),
                          barTouchData: BarTouchData(enabled: false),
                          titlesData: FlTitlesData(
                            show: true,
                            bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                getTitlesWidget: (value, meta) {
                                  const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
                                  return Padding(
                                    padding: const EdgeInsets.only(top: 8),
                                    child: Text(days[value.toInt()],
                                      style: GoogleFonts.jetBrainsMono(color: AppTheme.textMuted, fontSize: 10)),
                                  );
                                },
                                reservedSize: 28,
                              ),
                            ),
                            leftTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true, reservedSize: 30,
                                getTitlesWidget: (value, meta) => Text(
                                  '${value.toInt()}h',
                                  style: GoogleFonts.jetBrainsMono(color: AppTheme.textMuted, fontSize: 10),
                                ),
                              ),
                            ),
                            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          ),
                          gridData: FlGridData(
                            show: true,
                            drawVerticalLine: false,
                            getDrawingHorizontalLine: (value) => FlLine(
                              color: AppTheme.textMuted.withOpacity(0.1), strokeWidth: 1,
                            ),
                          ),
                          borderData: FlBorderData(show: false),
                          barGroups: _generateWeeklyBars(totalMinutesPerDay / 60),
                        ),
                      ),
                    ),
                  ).animate().fadeIn(delay: 500.ms),

                  const SizedBox(height: 24),

                  // ─── Financial Shadow ───
                  GlassCard(
                    glowColor: AppTheme.neonPurple,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.trending_up, color: AppTheme.neonPurple),
                            const SizedBox(width: 8),
                            Text('FINANCIAL SHADOW', style: GoogleFonts.jetBrainsMono(
                              color: AppTheme.neonPurple, fontSize: 11, letterSpacing: 2,
                            )),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text('If you had invested that \$${totalMoneyWasted.toStringAsFixed(0)} at 8% annually:',
                          style: GoogleFonts.outfit(color: AppTheme.textMuted, fontSize: 13)),
                        const SizedBox(height: 8),
                        Text('\$${(totalMoneyWasted * 2.16).toStringAsFixed(0)}',
                          style: GoogleFonts.outfit(
                            color: AppTheme.neonPurple, fontSize: 36, fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text('in 10 years with compound interest',
                          style: GoogleFonts.outfit(color: AppTheme.textMuted, fontSize: 12)),
                      ],
                    ),
                  ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.05),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  List<BarChartGroupData> _generateWeeklyBars(double avgHoursPerDay) {
    // Vary slightly per day to make chart interesting
    final multipliers = [0.8, 0.7, 1.0, 0.5, 0.9, 1.2, 0.6];
    return List.generate(7, (i) => BarChartGroupData(
      x: i,
      barRods: [
        BarChartRodData(
          toY: (avgHoursPerDay * multipliers[i]).clamp(0.1, 24),
          width: 14,
          borderRadius: BorderRadius.circular(4),
          gradient: LinearGradient(
            begin: Alignment.bottomCenter, end: Alignment.topCenter,
            colors: [AppTheme.systemRed.withOpacity(0.5), AppTheme.systemRed],
          ),
        ),
      ],
    ));
  }

  Widget _buildShockCard({
    required IconData icon, required String value, required String label, required Color color,
  }) {
    return GlassCard(
      glowColor: color,
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 10),
          Text(value, style: GoogleFonts.outfit(color: color, fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(label, style: GoogleFonts.outfit(color: AppTheme.textMuted, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildAlternativeRow(IconData icon, String text, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GlassCard(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        glowColor: color.withOpacity(0.5),
        child: Row(
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(width: 14),
            Expanded(
              child: Text(text, style: GoogleFonts.outfit(
                color: AppTheme.textPrimary, fontSize: 14, fontWeight: FontWeight.w500,
              )),
            ),
          ],
        ),
      ),
    );
  }
}
