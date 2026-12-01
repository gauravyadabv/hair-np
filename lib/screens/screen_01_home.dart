import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'screen_02_phone.dart';
import 'screen_16_assessment_report.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isMaleTimeline = true;

  void _startHairTest() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const PhoneScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightSurface,
      body: SafeArea(
        child: Column(
          children: [
            // Top App Bar (matches traya_main_page_91293a.png)
            Container(
              color: AppColors.charcoal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Traya.',
                    style: AppTextStyles.headlineLg(context).copyWith(
                      color: AppColors.onCharcoal,
                      letterSpacing: -0.5,
                    ),
                  ),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const AssessmentReportScreen()),
                        ),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.white54),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            'My Orders',
                            style: AppTextStyles.labelSm(context).copyWith(color: AppColors.onCharcoal),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Icon(Icons.chat_bubble_outline, color: AppColors.onCharcoal, size: 20),
                      const SizedBox(width: 12),
                      const Icon(Icons.menu, color: AppColors.onCharcoal, size: 22),
                    ],
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Hero Banner
                    Container(
                      margin: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: const LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0xFF8CA0A8), Color(0xFF1F2421)],
                        ),
                      ),
                      padding: const EdgeInsets.fromLTRB(16, 28, 16, 20),
                      child: Column(
                        children: [
                          const SizedBox(height: 60),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.black54,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              "INDIA'S #1 HAIR GROWTH SOLUTION",
                              style: AppTextStyles.labelSm(context).copyWith(color: Colors.white, letterSpacing: 0.6),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Know the root cause of\nyour hair problems.',
                            textAlign: TextAlign.center,
                            style: AppTextStyles.headlineLg(context).copyWith(color: Colors.white),
                          ),
                          const SizedBox(height: 16),
                          GestureDetector(
                            onTap: _startHairTest,
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              decoration: BoxDecoration(
                                color: AppColors.limeCta,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Center(
                                child: Text(
                                  'TAKE THE HAIR TEST™',
                                  style: AppTextStyles.labelLg(context).copyWith(
                                    color: AppColors.onLimeCta,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Stats Row (20L+, 93%, 4.5)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Row(
                        children: [
                          _StatBox(value: '20L+', label: 'Customers**', icon: Icons.favorite, iconColor: Colors.redAccent),
                          const SizedBox(width: 8),
                          _StatBox(value: '93%', label: 'Saw results*', icon: Icons.star, iconColor: Colors.amber),
                          const SizedBox(width: 8),
                          _StatBox(value: '4.5', label: 'Ratings', icon: Icons.g_mobiledata, iconColor: Colors.blue),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Our Success Stories
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        'Our Success Stories',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.headlineMd(context).copyWith(color: AppColors.lightOnSurface),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 170,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        children: [
                          _StoryCard(
                            quote: 'Trusted the journey and the results spoke for themselves.',
                            author: 'Soham, 28',
                            bgColor: const Color(0xFF2B2D2F),
                          ),
                          const SizedBox(width: 12),
                          _StoryCard(
                            quote: 'Got my lost volume back thanks to Traya!',
                            author: 'Swati, 32',
                            bgColor: const Color(0xFF3E352F),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Root Causes
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('ROOT CAUSES', style: AppTextStyles.labelSm(context).copyWith(color: AppColors.lightOnSurfaceVariant)),
                          const SizedBox(height: 4),
                          Text('Hair health starts from within', style: AppTextStyles.headlineMd(context).copyWith(color: AppColors.lightOnSurface)),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: _RootCauseCard(
                                  icon: Icons.restaurant_outlined,
                                  title: 'Nutrition',
                                  desc: 'A diet low in iron, biotin, or protein can slow down hair growth significantly.',
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _RootCauseCard(
                                  icon: Icons.spa_outlined,
                                  title: 'Dandruff',
                                  desc: 'Constant flaking and itching weaken the scalp and trigger faster hair fall.',
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Research Backed
                    Container(
                      color: AppColors.forestGreen,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('RESEARCH BACKED', style: AppTextStyles.labelSm(context).copyWith(color: AppColors.oliveTint)),
                          const SizedBox(height: 4),
                          Text('93% saw results*', style: AppTextStyles.headlineLg(context).copyWith(color: Colors.white)),
                          const SizedBox(height: 12),
                          _ResearchPill(icon: Icons.people_outline, text: '200 Participants'),
                          const SizedBox(height: 6),
                          _ResearchPill(icon: Icons.analytics_outlined, text: 'Users across Stage 2-5'),
                          const SizedBox(height: 6),
                          _ResearchPill(icon: Icons.calendar_today_outlined, text: 'Tracked for 5+ months'),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // When will you see results? (Male / Female toggle)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.warmCream,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.lightOutline),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: AppColors.lightSurface,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: AppColors.lightOutline),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: GestureDetector(
                                      onTap: () => setState(() => _isMaleTimeline = true),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(vertical: 8),
                                        decoration: BoxDecoration(
                                          color: _isMaleTimeline ? AppColors.lightSurface : Colors.transparent,
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                        child: Center(
                                          child: Text(
                                            'MALE',
                                            style: AppTextStyles.labelMd(context).copyWith(
                                              color: _isMaleTimeline ? AppColors.lightOnSurface : AppColors.lightOnSurfaceVariant,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: GestureDetector(
                                      onTap: () => setState(() => _isMaleTimeline = false),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(vertical: 8),
                                        decoration: BoxDecoration(
                                          color: !_isMaleTimeline ? AppColors.oliveTint : Colors.transparent,
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                        child: Center(
                                          child: Text(
                                            'FEMALE',
                                            style: AppTextStyles.labelMd(context).copyWith(
                                              color: !_isMaleTimeline ? AppColors.onOliveTint : AppColors.lightOnSurfaceVariant,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text('When will you see results?', style: AppTextStyles.headlineMd(context).copyWith(color: AppColors.lightOnSurface)),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(child: _KitStep(title: 'Kit 1', desc: _isMaleTimeline ? 'Reactivate weak hair follicles' : 'Nourish scalp & reduce flaking')),
                                const SizedBox(width: 8),
                                Expanded(child: _KitStep(title: 'Kit 2', desc: 'Reduce hair fall')),
                                const SizedBox(width: 8),
                                Expanded(child: _KitStep(title: 'Kit 3', desc: 'Nourish roots for hair growth')),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Bottom CTA
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
                      child: GestureDetector(
                        onTap: _startHairTest,
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          decoration: BoxDecoration(
                            color: AppColors.limeCta,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text(
                              'TAKE THE HAIR TEST™',
                              style: AppTextStyles.labelLg(context).copyWith(color: AppColors.onLimeCta),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;
  final Color iconColor;

  const _StatBox({required this.value, required this.label, required this.icon, required this.iconColor});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: AppColors.lightSurfaceVariant,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.lightOutline),
        ),
        child: Column(
          children: [
            Text(value, style: AppTextStyles.titleLg(context).copyWith(color: AppColors.lightOnSurface)),
            const SizedBox(height: 2),
            Text(label, style: AppTextStyles.bodySm(context).copyWith(color: AppColors.lightOnSurfaceVariant)),
            const SizedBox(height: 6),
            Icon(icon, color: iconColor, size: 18),
          ],
        ),
      ),
    );
  }
}

class _StoryCard extends StatelessWidget {
  final String quote;
  final String author;
  final Color bgColor;

  const _StoryCard({required this.quote, required this.author, required this.bgColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 210,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(quote, style: AppTextStyles.bodySm(context).copyWith(color: Colors.white)),
          const SizedBox(height: 8),
          Text(author, style: AppTextStyles.labelSm(context).copyWith(color: Colors.white70)),
        ],
      ),
    );
  }
}

class _RootCauseCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String desc;

  const _RootCauseCard({required this.icon, required this.title, required this.desc});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.warmCream,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.lightOutline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.oliveBar, size: 28),
          const SizedBox(height: 8),
          Text(title, style: AppTextStyles.titleMd(context).copyWith(color: AppColors.lightOnSurface)),
          const SizedBox(height: 4),
          Text(desc, style: AppTextStyles.bodySm(context).copyWith(color: AppColors.lightOnSurfaceVariant)),
        ],
      ),
    );
  }
}

class _ResearchPill extends StatelessWidget {
  final IconData icon;
  final String text;

  const _ResearchPill({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.forestDeep,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 16),
          const SizedBox(width: 8),
          Text(text, style: AppTextStyles.labelMd(context).copyWith(color: Colors.white)),
        ],
      ),
    );
  }
}

class _KitStep extends StatelessWidget {
  final String title;
  final String desc;

  const _KitStep({required this.title, required this.desc});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.labelLg(context).copyWith(color: AppColors.lightOnSurface)),
        const SizedBox(height: 4),
        Text(desc, style: AppTextStyles.bodySm(context).copyWith(color: AppColors.lightOnSurfaceVariant)),
      ],
    );
  }
}

