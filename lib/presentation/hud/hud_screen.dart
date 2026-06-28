import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/glowing_widgets.dart';
import 'package:drift/drift.dart' hide Column;
import '../../data/local/app_database.dart';
import '../../core/constants/rpg_constants.dart';
import '../../providers.dart';

/// The main Hunter HUD dashboard — now powered by Drift DB via Riverpod.
class HudScreen extends ConsumerStatefulWidget {
  final void Function(int tabIndex)? onNavigateTab;
  const HudScreen({super.key, this.onNavigateTab});

  @override
  ConsumerState<HudScreen> createState() => _HudScreenState();
}

class _HudScreenState extends ConsumerState<HudScreen> {
  late Timer _timer;
  int _tickCounter = 0; // Forces UI rebuild every second for live timers
  bool _notificationsBuffEnabled = true;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() => _tickCounter++);
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  String _formatDuration(int totalSeconds) {
    final d = totalSeconds ~/ 86400;
    final h = (totalSeconds % 86400) ~/ 3600;
    final m = (totalSeconds % 3600) ~/ 60;
    final s = totalSeconds % 60;
    if (d > 0) return '${d}d ${h}h ${m}m';
    if (h > 0) return '${h}h ${m}m ${s}s';
    return '${m}m ${s}s';
  }

  int _computeLiveStreak(DateTime? lastRelapse) {
    if (lastRelapse == null) return 0;
    return DateTime.now().difference(lastRelapse).inSeconds;
  }

  @override
  Widget build(BuildContext context) {
    final hunterAsync = ref.watch(hunterProfileProvider);
    final addictionsAsync = ref.watch(trackedAddictionsProvider);

    // Suppress unused warning
    _tickCounter;

    return Scaffold(
      backgroundColor: AppTheme.backgroundDark,
      body: SafeArea(
        child: hunterAsync.when(
          loading: () => const Center(child: CircularProgressIndicator(color: AppTheme.neonCyan)),
          error: (e, _) => Center(child: Text('Error: $e', style: const TextStyle(color: AppTheme.systemRed))),
          data: (hunter) {
            if (hunter == null) {
              return const Center(child: Text('No hunter profile found', style: TextStyle(color: AppTheme.textMuted)));
            }

            final xpRequired = RpgConstants.getXpRequiredForNextLevel(hunter.level);
            final xpProgress = hunter.currentXp / xpRequired;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ─── System Header ───
                  Row(
                    children: [
                      Text('SYSTEM', style: GoogleFonts.jetBrainsMono(
                        color: AppTheme.neonCyan, fontSize: 12, letterSpacing: 4,
                      )),
                      const SizedBox(width: 6),
                      Container(width: 6, height: 6,
                        decoration: BoxDecoration(shape: BoxShape.circle, color: AppTheme.neonCyan,
                          boxShadow: [BoxShadow(color: AppTheme.neonCyan.withOpacity(0.5), blurRadius: 6)],
                        ),
                      ).animate(onPlay: (c) => c.repeat(reverse: true)).fadeIn(duration: 800.ms),
                      const Spacer(),
                      IconButton(
                        onPressed: () => _showSettingsDialog(context, hunter),
                        icon: const Icon(Icons.settings_outlined, color: AppTheme.textMuted, size: 22),
                      ),
                    ],
                  ).animate().fadeIn(duration: 300.ms),

                  const SizedBox(height: 20),

                  // ─── Hunter Status Card ───
                  GlassCard(
                    child: Column(
                      children: [
                        Row(
                          children: [
                            RankBadge(rank: hunter.rank),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(hunter.name, style: GoogleFonts.outfit(
                                    color: AppTheme.textPrimary, fontSize: 20, fontWeight: FontWeight.bold,
                                  )),
                                  const SizedBox(height: 4),
                                  Text('Level ${hunter.level}  •  Rank ${hunter.rank}', style: GoogleFonts.jetBrainsMono(
                                    color: AppTheme.neonCyan, fontSize: 12,
                                  )),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        NeonProgressBar(
                          progress: xpProgress,
                          label: 'XP: ${hunter.currentXp} / $xpRequired',
                          color: AppTheme.neonCyan,
                        ),
                      ],
                    ),
                  ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.05),

                  const SizedBox(height: 16),

                  // ─── Stat Grid ───
                  Row(
                    children: [
                      _buildStatTile('WIL', hunter.willpower),
                      _buildStatTile('FOC', hunter.focus),
                      _buildStatTile('VIT', hunter.vitality),
                      _buildStatTile('DSC', hunter.discipline),
                    ],
                  ).animate().fadeIn(duration: 400.ms, delay: 100.ms),

                  const SizedBox(height: 24),

                  // ─── Active Battles ───
                  Text('ACTIVE BATTLES', style: GoogleFonts.jetBrainsMono(
                    color: AppTheme.textMuted, fontSize: 11, letterSpacing: 3,
                  )).animate().fadeIn(delay: 200.ms),
                  const SizedBox(height: 12),

                  addictionsAsync.when(
                    loading: () => const Center(child: CircularProgressIndicator(color: AppTheme.neonCyan)),
                    error: (e, _) => Text('Error loading addictions: $e'),
                    data: (addictions) {
                      if (addictions.isEmpty) {
                        return GlassCard(
                          child: Center(
                            child: Text('No active addictions tracked yet.',
                              style: GoogleFonts.outfit(color: AppTheme.textMuted)),
                          ),
                        );
                      }

                      return Column(
                        children: addictions.asMap().entries.map((entry) {
                          final i = entry.key;
                          final a = entry.value;
                          final liveSeconds = _computeLiveStreak(a.lastRelapseDate);
                          final days = liveSeconds ~/ 86400;
                          final longestDays = a.longestStreakSeconds ~/ 86400;
                          final effectiveLongest = longestDays > 0 ? longestDays : 1;
                          final streakProgress = (days / effectiveLongest).clamp(0.0, 1.0);

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: GlassCard(
                              glowColor: days >= 5 ? AppTheme.neonCyan
                                  : (days >= 1 ? AppTheme.neonPurple : AppTheme.systemRed),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Icon(_getAddictionIcon(a.iconName), color: AppTheme.neonCyan, size: 22),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(a.name, style: GoogleFonts.outfit(
                                          color: AppTheme.textPrimary, fontSize: 16, fontWeight: FontWeight.w600,
                                        )),
                                      ),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.end,
                                        children: [
                                          Text(_formatDuration(liveSeconds), style: GoogleFonts.jetBrainsMono(
                                            color: AppTheme.neonCyan, fontSize: 14, fontWeight: FontWeight.bold,
                                          )),
                                          Text('streak', style: GoogleFonts.outfit(color: AppTheme.textMuted, fontSize: 10)),
                                        ],
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  NeonProgressBar(
                                    progress: streakProgress,
                                    color: AppTheme.neonPurple,
                                    height: 4,
                                    label: 'Best: ${effectiveLongest}d',
                                  ),
                                ],
                              ),
                            ),
                          ).animate().fadeIn(delay: (200 + i * 100).ms).slideX(begin: 0.03);
                        }).toList(),
                      );
                    },
                  ),

                  const SizedBox(height: 20),

                  // ─── Community Pulse ───
                  GlassCard(
                    glowColor: AppTheme.neonPurple,
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppTheme.neonPurple.withOpacity(0.18),
                          ),
                          child: const Icon(Icons.groups_rounded, color: AppTheme.neonPurple),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('COMMUNITY PULSE', style: GoogleFonts.jetBrainsMono(
                                color: AppTheme.neonPurple, fontSize: 11, letterSpacing: 2,
                              )),
                              const SizedBox(height: 4),
                              Text('312 hunters checked in today', style: GoogleFonts.outfit(
                                color: AppTheme.textPrimary, fontSize: 15, fontWeight: FontWeight.w600,
                              )),
                              Text('Consistency grows faster with shared accountability.', style: GoogleFonts.outfit(
                                color: AppTheme.textMuted, fontSize: 12,
                              )),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(delay: 260.ms),

                  const SizedBox(height: 14),

                  // ─── Milestone Roadmap ───
                  GlassCard(
                    glowColor: AppTheme.systemRed.withOpacity(0.5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('MILESTONE ROADMAP', style: GoogleFonts.jetBrainsMono(
                          color: AppTheme.systemRed, fontSize: 11, letterSpacing: 2,
                        )),
                        const SizedBox(height: 10),
                        _buildMilestoneTile(days: 30, label: 'Lower anxiety and sharper focus', color: Colors.orange),
                        const SizedBox(height: 8),
                        _buildMilestoneTile(days: 60, label: 'Higher confidence and stable habits', color: Colors.green),
                        const SizedBox(height: 8),
                        _buildMilestoneTile(days: 90, label: 'Identity-level discipline shift', color: AppTheme.neonCyan),
                      ],
                    ),
                  ).animate().fadeIn(delay: 320.ms),

                  const SizedBox(height: 14),

                  // ─── Notification Buffs ───
                  GlassCard(
                    glowColor: _notificationsBuffEnabled ? AppTheme.neonCyan : AppTheme.textMuted,
                    child: Row(
                      children: [
                        Icon(
                          _notificationsBuffEnabled ? Icons.notifications_active_rounded : Icons.notifications_off_rounded,
                          color: _notificationsBuffEnabled ? AppTheme.neonCyan : AppTheme.textMuted,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('NOTIFICATION BUFFS', style: GoogleFonts.jetBrainsMono(
                                color: _notificationsBuffEnabled ? AppTheme.neonCyan : AppTheme.textMuted,
                                fontSize: 11,
                                letterSpacing: 2,
                              )),
                              const SizedBox(height: 2),
                              Text(
                                _notificationsBuffEnabled
                                    ? 'Streak reminder active at 8:00 PM'
                                    : 'Buff disabled. Re-enable to protect streaks.',
                                style: GoogleFonts.outfit(color: AppTheme.textMuted, fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                        Switch.adaptive(
                          value: _notificationsBuffEnabled,
                          activeThumbColor: AppTheme.neonCyan,
                          activeTrackColor: AppTheme.neonCyan.withOpacity(0.4),
                          onChanged: (v) => setState(() => _notificationsBuffEnabled = v),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(delay: 360.ms),

                  const SizedBox(height: 24),

                  // ─── Quick Actions ───
                  Text('QUICK ACTIONS', style: GoogleFonts.jetBrainsMono(
                    color: AppTheme.textMuted, fontSize: 11, letterSpacing: 3,
                  )),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _buildQuickAction(
                          icon: Icons.check_circle_outline,
                          label: 'Daily\nCheck-in',
                          color: AppTheme.neonCyan,
                          onTap: () async {
                            final gameService = ref.read(gameServiceProvider);
                            await gameService.dailyCheckIn();
                            if (!mounted) return;
                            ScaffoldMessenger.of(this.context).showSnackBar(
                              SnackBar(
                                content: Text('⚡ Check-in complete! +50 XP', style: GoogleFonts.outfit()),
                                backgroundColor: AppTheme.neonCyan,
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildQuickAction(
                          icon: Icons.warning_amber_rounded,
                          label: 'SOS\nBoss Raid',
                          color: AppTheme.systemRed,
                          onTap: () {
                            widget.onNavigateTab?.call(2);
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildQuickAction(
                          icon: Icons.bar_chart_rounded,
                          label: 'Time\nShadow',
                          color: AppTheme.neonPurple,
                          onTap: () {
                            widget.onNavigateTab?.call(1);
                          },
                        ),
                      ),
                    ],
                  ).animate().fadeIn(delay: 400.ms),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildStatTile(String label, int value) {
    return Expanded(
      child: GlassCard(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        child: Column(
          children: [
            Text(value.toString(), style: GoogleFonts.outfit(
              color: AppTheme.neonCyan, fontSize: 22, fontWeight: FontWeight.bold,
            )),
            const SizedBox(height: 4),
            Text(label, style: GoogleFonts.jetBrainsMono(
              color: AppTheme.textMuted, fontSize: 10, letterSpacing: 2,
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAction({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: GlassCard(
        glowColor: color,
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(label, textAlign: TextAlign.center, style: GoogleFonts.outfit(
              color: AppTheme.textPrimary, fontSize: 12, fontWeight: FontWeight.w500,
            )),
          ],
        ),
      ),
    );
  }

  IconData _getAddictionIcon(String iconName) {
    switch (iconName) {
      case 'visibility_off': return Icons.visibility_off;
      case 'favorite_border': return Icons.favorite_border;
      case 'ondemand_video': return Icons.ondemand_video;
      case 'sports_esports': return Icons.sports_esports;
      case 'smoking_rooms': return Icons.smoking_rooms;
      case 'fastfood': return Icons.fastfood;
      default: return Icons.block;
    }
  }

  Widget _buildMilestoneTile({required int days, required String label, required Color color}) {
    return Row(
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withOpacity(0.18),
            border: Border.all(color: color.withOpacity(0.5)),
          ),
          child: Center(
            child: Text(
              '$days',
              style: GoogleFonts.jetBrainsMono(color: color, fontSize: 10, fontWeight: FontWeight.w700),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            style: GoogleFonts.outfit(color: AppTheme.textPrimary, fontSize: 13, fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }

  void _showSettingsDialog(BuildContext context, HunterProfile hunter) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppTheme.surfaceCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: AppTheme.neonCyan.withOpacity(0.3))),
        title: Row(
          children: [
            const Icon(Icons.settings, color: AppTheme.neonCyan),
            const SizedBox(width: 8),
            Text('SYSTEM SETTINGS', style: GoogleFonts.jetBrainsMono(color: AppTheme.textPrimary, fontSize: 16)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Hunter: ${hunter.name}', style: GoogleFonts.outfit(color: AppTheme.textPrimary, fontSize: 16)),
            Text('Rank: ${hunter.rank} (Level ${hunter.level})', style: GoogleFonts.outfit(color: AppTheme.neonCyan, fontSize: 14)),
            const SizedBox(height: 16),
            Text('Philosophy: ${hunter.moralFramework}', style: GoogleFonts.outfit(color: AppTheme.textMuted, fontSize: 13)),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () async {
                  Navigator.pop(ctx);
                  final db = ref.read(databaseProvider);
                  await (db.update(db.hunterProfiles)..where((t) => t.id.equals(hunter.id))).write(
                    const HunterProfilesCompanion(isOnboardingCompleted: Value(false)),
                  );
                  ref.invalidate(isOnboardingCompletedProvider);
                },
                icon: const Icon(Icons.restart_alt, color: Colors.black),
                label: Text('RECALIBRATE SYSTEM\n(RESET ONBOARDING)', textAlign: TextAlign.center, style: GoogleFonts.outfit(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 12)),
                style: ElevatedButton.styleFrom(backgroundColor: AppTheme.systemRed, padding: const EdgeInsets.symmetric(vertical: 12)),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('CLOSE', style: GoogleFonts.jetBrainsMono(color: AppTheme.neonCyan)),
          ),
        ],
      ),
    );
  }
}
