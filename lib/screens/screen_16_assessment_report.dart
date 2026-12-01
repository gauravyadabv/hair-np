import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../theme/app_theme.dart';

class AssessmentReportScreen extends StatefulWidget {
  const AssessmentReportScreen({super.key});

  @override
  State<AssessmentReportScreen> createState() => _AssessmentReportScreenState();
}

class _AssessmentReportScreenState extends State<AssessmentReportScreen> {
  final _scrollController = ScrollController();
  final _kitKey = GlobalKey();
  final _pincodeController = TextEditingController();
  String? _deliveryStatus;
  bool _optInCall = false;
  int _selectedRootCause = 0;

  static const _rohanMonth1Url =
      'https://lh3.googleusercontent.com/aida/ALJJyrBkW5KOpL10r4ga9_f0iGsUjOidjtzljOukcnXBP64zgJ0DOZPqHRc4LBEscMir43xcWVdzFXOHSe5zfBtkqjEYBAQ8N-hDkQEuoqTy0KMwbu64pzLTOhddnRR3x6IcI8n8BTuobtjGZTHEZFG5z0If1xNlaCP8zyZ6y974qzzCV_0orsfkG2uEmbPyxEq-vz_TIggEa9dxoAnZdWTU2Qk6grHdAH4IpZl4wkYcPaJlKj9-VwHM-6zfLP67w2Ol';
  static const _rohanMonth2Url =
      'https://lh3.googleusercontent.com/aida/ALJJyrCwMLQV4ZwAu8YXDMPR1I7mLy9c4BHKbIjj-kN2eqErnbBPt9y7V9VsdsMz6vdJabLnSoz6mXSgaC7GGL_GMnK4oZTymxINeKkqjBlKaGWJWtb4KdpxBdMONHzCdzTWN8LnX-SzJEixC4CQeNTul9ynrmxKC1cPL1_3jyFfPYycxddhlCTg6h2mGb0afp_cv8N7nmcDd44zPffzMkdBuSnzuGDn2qR04Qr5lnmMzPCYlS8iFZTfISW-kX0';
  static const _shampooUrl =
      'https://lh3.googleusercontent.com/aida/ALJJyrBdLWYgpHatnvFiXj1Dblq97GacrXGqVvXPxrQeds_fpzZqUaWg6BtEEiLnSBKdbRnbZbbifYFfUGbBEWCaGL2GcRQ_t3YWKzHXzWbLrWWK-PEHtU-LSxCkr71_g6_3cHVGpRoCkqujDq4bnSfotztdIlnyRXaaiXhjypsalc2hK2XQ_LeUbJHFyKGxSRR9R29eeojIbzqE95pGne16o2iR1BZ9RyvsszaOSiCRWzlxzsLe5J9mysiLog';
  static const _hairRasUrl =
      'https://lh3.googleusercontent.com/aida/ALJJyrAORROUDQFAgojaigG6D3eh4AgY0uISoNk5cZ-wX2qVzOo1TBxIqQQeyqrMYDM7_IZ-H0s0tpWk5yhH2fgCCPcaW4rtAvIwi7tAsfCG3Yf0MIVuSwi0awgLDDC08Xixn5NZOl0629Gg43OIy1JuoGAms01x8EfIjkC5SQJxs9oQvdmFUVKhBKmWWMYpQdW9IXxYqXqRVwS_4SlHdA0v_Kfl6MtTo5z-XeIh0atYJNFimDab98M';
  static const _coachUrl =
      'https://lh3.googleusercontent.com/aida/ALJJyrDsz-a08QEpd4koMLdyl1i6fHeVPmmP51e5zrhM_Kl0A9RSbA6qdvRs-TN4R3F1-0ExdBACRBVJOlMLwS8Wji4FN6cYrJqHGPoxyc2Z8Inj1Pdc9XDa8zvUpZA8mAM_5jMK9YFJN9ODoJjfU2McvmgigPPAgGOqj6o71sZSLWU2dB5GbLdg12PY61fL8F7I8Omt_VHVxyHQ2DBV0Un-Mz2Q3WLzjcgMxwj8CpgKvaM3m1a8oRTr2miBUmg';
  static const _dietUrl =
      'https://lh3.googleusercontent.com/aida/ALJJyrCuKX8UZMwDEL7ajUmUP-gNIIWkbuP0DIMsUfItztPw7VwrBRY_BiKJ0I8enOM3-4bo_LftxjUzA6xWsQBtv0cgv1nFJ_Li4Y3VoMsQoFYrTuou52fN6R3GpBUhJmPLNuFj_iPg6rKG5ijmhIh5PrQb0Md2WyYwAiOPLfhlIBX4QrXv8obje-nAsPswBzO9m7jZeopBjZpPsmR-VWGKctv1Cd80kLjTyZtutriwD-gHGfg9';

  @override
  void dispose() {
    _scrollController.dispose();
    _pincodeController.dispose();
    super.dispose();
  }

  void _scrollToKit() {
    final ctx = _kitKey.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(ctx, duration: const Duration(milliseconds: 350), curve: Curves.easeOut);
    }
  }

  void _showStudyModal() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.lightSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          'Clinical Study Results',
          style: AppTextStyles.headlineMd(context).copyWith(color: AppColors.lightOnSurface),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.mintTint,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '93% of users saw visible reduction in hair fall and improved scalp health within 5 months.',
                style: AppTextStyles.bodyMd(context).copyWith(color: AppColors.onMintTint),
              ),
            ),
            const SizedBox(height: 12),
            Text('• 200 Participants', style: AppTextStyles.bodyMd(context)),
            const SizedBox(height: 4),
            Text('• Users across Stage 2-5', style: AppTextStyles.bodyMd(context)),
            const SizedBox(height: 4),
            Text('• Tracked for 5+ months', style: AppTextStyles.bodyMd(context)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Close', style: AppTextStyles.labelLg(context).copyWith(color: AppColors.forestGreen)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final rootCauseDescriptions = [
      'Dandruff irritates your scalp and weakens hair roots. We clear it in 1 month for long-term regrowth.',
      'Deficiencies in iron, biotin, and essential micronutrients can slow down hair follicle regeneration.',
      'Stress and irregular sleep impact hormonal balance and blood circulation to your scalp.',
    ];

    return Scaffold(
      backgroundColor: AppColors.lightSurface,
      body: SafeArea(
        child: Column(
          children: [
            // Sticky Top App Bar
            Container(
              color: AppColors.charcoal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).popUntil((r) => r.isFirst),
                    child: Text(
                      'Traya.',
                      style: AppTextStyles.headlineLg(context).copyWith(
                        color: AppColors.onCharcoal,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: _scrollToKit,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        const Icon(Icons.shopping_cart_outlined, color: AppColors.onCharcoal, size: 24),
                        Positioned(
                          top: -4,
                          right: -8,
                          child: Container(
                            width: 16,
                            height: 16,
                            decoration: const BoxDecoration(
                              color: AppColors.error,
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                '3',
                                style: AppTextStyles.labelSm(context).copyWith(color: AppColors.onError, fontSize: 10),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Assessment Report Hero Card
                    Container(
                      color: AppColors.mintTint,
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                            decoration: const BoxDecoration(
                              color: AppColors.lightSurface,
                              borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
                              border: Border(
                                top: BorderSide(color: AppColors.lightOutline),
                                left: BorderSide(color: AppColors.lightOutline),
                                right: BorderSide(color: AppColors.lightOutline),
                              ),
                            ),
                            child: Text(
                              'Assessment Report',
                              style: AppTextStyles.labelMd(context).copyWith(color: AppColors.lightOnSurfaceVariant),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: AppColors.lightSurface,
                              borderRadius: const BorderRadius.only(
                                topRight: Radius.circular(16),
                                bottomLeft: Radius.circular(16),
                                bottomRight: Radius.circular(16),
                              ),
                              border: Border.all(color: AppColors.lightOutline),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('amit', style: AppTextStyles.headlineMd(context).copyWith(color: AppColors.lightOnSurface)),
                                        const SizedBox(height: 4),
                                        Text('You Are Currently On', style: AppTextStyles.bodySm(context).copyWith(color: AppColors.lightOnSurfaceVariant)),
                                        const SizedBox(height: 2),
                                        Text('Stage 1 Hair Fall', style: AppTextStyles.titleMd(context).copyWith(color: AppColors.lightOnSurface)),
                                      ],
                                    ),
                                    Container(
                                      width: 64,
                                      height: 64,
                                      decoration: BoxDecoration(
                                        color: AppColors.lightSurfaceVariant,
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(color: AppColors.lightOutline),
                                      ),
                                      child: const Icon(Icons.face, size: 36, color: AppColors.charcoal),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Container(
                                  padding: const EdgeInsets.symmetric(vertical: 8),
                                  decoration: const BoxDecoration(
                                    border: Border.symmetric(horizontal: BorderSide(color: AppColors.lightOutline)),
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text('Hair fall control in', style: AppTextStyles.bodySm(context).copyWith(color: AppColors.lightOnSurfaceVariant)),
                                            const SizedBox(height: 4),
                                            Text('3 months', style: AppTextStyles.titleMd(context).copyWith(color: AppColors.forestGreen)),
                                          ],
                                        ),
                                      ),
                                      Container(width: 1, height: 36, color: AppColors.lightOutline),
                                      Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.only(left: 12),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text('Hair Growth in', style: AppTextStyles.bodySm(context).copyWith(color: AppColors.lightOnSurfaceVariant)),
                                              const SizedBox(height: 4),
                                              Text('5 months', style: AppTextStyles.titleMd(context).copyWith(color: AppColors.forestGreen)),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 12),
                                GestureDetector(
                                  onTap: _showStudyModal,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                    decoration: BoxDecoration(
                                      color: AppColors.forestGreen,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text('93% Saw Results*', style: AppTextStyles.labelMd(context).copyWith(color: AppColors.onForestGreen)),
                                        Row(
                                          children: [
                                            Text(
                                              'Check Study',
                                              style: AppTextStyles.labelSm(context).copyWith(
                                                color: AppColors.onForestGreen,
                                                decoration: TextDecoration.underline,
                                                decorationColor: AppColors.onForestGreen,
                                              ),
                                            ),
                                            const SizedBox(width: 4),
                                            const Icon(Icons.chevron_right, color: AppColors.onForestGreen, size: 16),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: AppColors.lightSurfaceVariant,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    'Your Stage 1 hair fall is caused mainly by dandruff, which weakens follicles and increases hair fall. Starting treatment now will get you the best results.',
                                    style: AppTextStyles.bodySm(context).copyWith(color: AppColors.lightOnSurface),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: AppColors.warmCream,
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(color: AppColors.lightOutline),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('At your age, results come faster', style: AppTextStyles.labelMd(context).copyWith(color: AppColors.lightOnSurface)),
                                      const SizedBox(height: 4),
                                      Text('since hair follicles are most active & responsive.', style: AppTextStyles.bodySm(context).copyWith(color: AppColors.lightOnSurfaceVariant)),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Text('Your Hair Fall Root Causes', style: AppTextStyles.titleMd(context).copyWith(color: AppColors.lightOnSurface)),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    _RootCauseTile(
                                      icon: Icons.spa_outlined,
                                      label: 'Dandruff',
                                      selected: _selectedRootCause == 0,
                                      onTap: () => setState(() => _selectedRootCause = 0),
                                    ),
                                    const SizedBox(width: 8),
                                    _RootCauseTile(
                                      icon: Icons.restaurant_outlined,
                                      label: 'Nutrition',
                                      selected: _selectedRootCause == 1,
                                      onTap: () => setState(() => _selectedRootCause = 1),
                                    ),
                                    const SizedBox(width: 8),
                                    _RootCauseTile(
                                      icon: Icons.favorite_border,
                                      label: 'Lifestyle',
                                      selected: _selectedRootCause == 2,
                                      onTap: () => setState(() => _selectedRootCause = 2),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: AppColors.peachTint,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    rootCauseDescriptions[_selectedRootCause],
                                    style: AppTextStyles.bodySm(context).copyWith(color: AppColors.onPeachTint),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Here Is Rohan
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Here Is Rohan,', style: AppTextStyles.headlineMd(context).copyWith(color: AppColors.lightOnSurface)),
                          Text('who matches your profile', style: AppTextStyles.bodyMd(context).copyWith(color: AppColors.lightOnSurfaceVariant)),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: _ProfileMatchCard(
                                  imageUrl: _rohanMonth1Url,
                                  month: 'Month 1',
                                  caption: 'Dandruff Prone',
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _ProfileMatchCard(
                                  imageUrl: _rohanMonth2Url,
                                  month: 'Month 2',
                                  caption: 'Clear Scalp',
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // Start Your Journey With Just 1 Month Kit
                    Container(
                      key: _kitKey,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Start Your Journey With Just 1 Month Kit',
                            style: AppTextStyles.headlineMd(context).copyWith(color: AppColors.lightOnSurface),
                          ),
                          const SizedBox(height: 12),
                          Container(
                            decoration: BoxDecoration(
                              color: AppColors.lightSurface,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: AppColors.lightOutline),
                            ),
                            child: Column(
                              children: [
                                _KitProductRow(
                                  imageUrl: _shampooUrl,
                                  title: 'For Dandruff',
                                  subtitle: 'Anti-Dandruff Shampoo with proven actives',
                                  price: '₹290',
                                  onTap: () => _showProductSnackbar('Anti-Dandruff Shampoo'),
                                ),
                                const Divider(height: 1, color: AppColors.lightOutline),
                                _KitProductRow(
                                  imageUrl: '',
                                  title: 'For Hair Volume',
                                  subtitle: 'Serum with proven Hair Actives',
                                  price: '₹800',
                                  fallbackIcon: Icons.water_drop_outlined,
                                  onTap: () => _showProductSnackbar('Hair Volume Serum'),
                                ),
                                const Divider(height: 1, color: AppColors.lightOutline),
                                _KitProductRow(
                                  imageUrl: _hairRasUrl,
                                  title: 'For Hair Nutrition',
                                  subtitle: 'Hair Ras for hair nourishment',
                                  price: '₹490',
                                  onTap: () => _showProductSnackbar('Hair Ras'),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 20),

                          // Free Add-ons
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                padding: const EdgeInsets.fromLTRB(12, 20, 12, 12),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: AppColors.lightOutline),
                                ),
                                child: Column(
                                  children: [
                                    _FreeAddonRow(
                                      imageUrl: _coachUrl,
                                      title: 'Hair Coach Support',
                                      subtitle: 'Personalised guidance from a Hair Coach throughout your journey',
                                      oldPrice: '₹400',
                                    ),
                                    const SizedBox(height: 12),
                                    _FreeAddonRow(
                                      imageUrl: _dietUrl,
                                      title: 'Customised Diet Plan',
                                      subtitle: 'A Diet Plan that fits seamlessly into your daily routine',
                                    ),
                                  ],
                                ),
                              ),
                              Positioned(
                                top: -11,
                                left: 0,
                                right: 0,
                                child: Center(
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: AppColors.lightSurface,
                                      borderRadius: BorderRadius.circular(99),
                                      border: Border.all(color: AppColors.lightOutline),
                                    ),
                                    child: Text(
                                      'FREE ADD-ONS',
                                      style: AppTextStyles.labelSm(context).copyWith(color: AppColors.lightOnSurface),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // Check Delivery Date
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Check delivery date', style: AppTextStyles.titleMd(context).copyWith(color: AppColors.lightOnSurface)),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.lightSurface,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: AppColors.lightOutline),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.location_on_outlined, color: AppColors.lightOnSurfaceVariant, size: 20),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: TextField(
                                    controller: _pincodeController,
                                    keyboardType: TextInputType.number,
                                    style: AppTextStyles.bodyMd(context).copyWith(color: AppColors.lightOnSurface),
                                    decoration: InputDecoration(
                                      hintText: 'Enter your pincode',
                                      hintStyle: AppTextStyles.bodyMd(context).copyWith(color: AppColors.lightOnSurfaceVariant),
                                      border: InputBorder.none,
                                      isDense: true,
                                    ),
                                  ),
                                ),
                                TextButton(
                                  onPressed: () {
                                    setState(() {
                                      _deliveryStatus = _pincodeController.text.trim().length >= 5
                                          ? 'Estimated delivery in 2-3 business days'
                                          : 'Please enter a valid 6-digit pincode';
                                    });
                                  },
                                  child: Text(
                                    'Check',
                                    style: AppTextStyles.labelMd(context).copyWith(
                                      color: AppColors.lightPrimary,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (_deliveryStatus != null) ...[
                            const SizedBox(height: 6),
                            Text(
                              _deliveryStatus!,
                              style: AppTextStyles.bodySm(context).copyWith(color: AppColors.forestGreen),
                            ),
                          ],
                        ],
                      ),
                    ),

                    // Hair Coach Unlocked
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.lightSurface,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.lightOutline),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('Hair coach unlocked', style: AppTextStyles.titleMd(context).copyWith(color: AppColors.lightOnSurface)),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Dedicated hair expert just a call away to support you',
                                        style: AppTextStyles.bodySm(context).copyWith(color: AppColors.lightOnSurfaceVariant),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 12),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: CachedNetworkImage(
                                    imageUrl: _coachUrl,
                                    width: 64,
                                    height: 64,
                                    fit: BoxFit.cover,
                                    errorWidget: (_, __, ___) => Container(
                                      width: 64,
                                      height: 64,
                                      color: AppColors.lightSurfaceVariant,
                                      child: const Icon(Icons.support_agent),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            const Divider(height: 1, color: AppColors.lightOutline),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    'Opt-in for a call immediately after placing your order',
                                    style: AppTextStyles.bodySm(context).copyWith(color: AppColors.lightOnSurface),
                                  ),
                                ),
                                Switch(
                                  value: _optInCall,
                                  activeColor: AppColors.forestGreen,
                                  onChanged: (val) => setState(() => _optInCall = val),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Start Seeing Results In 5 Kits
                    Container(
                      color: AppColors.mintTint,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Start Seeing Results In ',
                                  style: AppTextStyles.headlineMd(context).copyWith(color: AppColors.lightOnSurface),
                                ),
                                TextSpan(
                                  text: '5 Kits',
                                  style: AppTextStyles.headlineMd(context).copyWith(color: AppColors.forestGreen),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: AppColors.lightSurface,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: AppColors.lightOutline),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('KIT 1-2', style: AppTextStyles.labelSm(context).copyWith(color: AppColors.lightOnSurfaceVariant)),
                                      const SizedBox(height: 8),
                                      Text('Improve Follicular Health, Control Dandruff', style: AppTextStyles.bodySm(context).copyWith(color: AppColors.lightOnSurface)),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: AppColors.lightSurface,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: AppColors.forestGreen, width: 2),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                        decoration: BoxDecoration(
                                          color: AppColors.forestGreen,
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        child: Text('Goal', style: AppTextStyles.labelSm(context).copyWith(color: AppColors.onForestGreen)),
                                      ),
                                      const SizedBox(height: 8),
                                      Text('KIT 3', style: AppTextStyles.labelSm(context).copyWith(color: AppColors.lightOnSurfaceVariant)),
                                      const SizedBox(height: 4),
                                      Text('Hair Fall Control', style: AppTextStyles.bodySm(context).copyWith(color: AppColors.lightOnSurface)),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // Money Back Guarantee
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.mintTint,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.lightOutline),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Get results, or your money back', style: AppTextStyles.titleLg(context).copyWith(color: AppColors.lightOnSurface)),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.oliveTint,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text('100% refund guaranteed', style: AppTextStyles.labelSm(context).copyWith(color: AppColors.onOliveTint)),
                            ),
                            const SizedBox(height: 12),
                            OutlinedButton(
                              onPressed: () => Navigator.of(context).popUntil((r) => r.isFirst),
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(color: AppColors.charcoal),
                                backgroundColor: AppColors.lightSurface,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              ),
                              child: Text('View Test Details', style: AppTextStyles.labelMd(context).copyWith(color: AppColors.lightOnSurface)),
                            ),
                          ],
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

  void _showProductSnackbar(String name) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$name is included in your 1-Month Kit'), duration: const Duration(seconds: 2)),
    );
  }
}

class _RootCauseTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _RootCauseTile({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: selected ? AppColors.peachTint : AppColors.lightSurface,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: selected ? AppColors.infoAmber : AppColors.lightOutline),
          ),
          child: Column(
            children: [
              Icon(icon, size: 22, color: selected ? AppColors.lightOnSurface : AppColors.lightOnSurfaceVariant),
              const SizedBox(height: 4),
              Text(label, style: AppTextStyles.labelSm(context).copyWith(color: AppColors.lightOnSurface)),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileMatchCard extends StatelessWidget {
  final String imageUrl;
  final String month;
  final String caption;

  const _ProfileMatchCard({required this.imageUrl, required this.month, required this.caption});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.lightSurfaceVariant,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.lightOutline),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          CachedNetworkImage(
            imageUrl: imageUrl,
            width: double.infinity,
            height: 128,
            fit: BoxFit.cover,
            errorWidget: (_, __, ___) => Container(
              height: 128,
              color: AppColors.lightSurfaceVariant,
              child: const Icon(Icons.person, size: 40, color: AppColors.lightOnSurfaceVariant),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              children: [
                Text(month, style: AppTextStyles.bodySm(context).copyWith(color: AppColors.lightOnSurfaceVariant)),
                Text(caption, style: AppTextStyles.labelMd(context).copyWith(color: AppColors.lightOnSurface)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _KitProductRow extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String subtitle;
  final String price;
  final IconData? fallbackIcon;
  final VoidCallback onTap;

  const _KitProductRow({
    required this.imageUrl,
    required this.title,
    required this.subtitle,
    required this.price,
    this.fallbackIcon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: imageUrl.isNotEmpty
                  ? CachedNetworkImage(
                      imageUrl: imageUrl,
                      width: 64,
                      height: 64,
                      fit: BoxFit.cover,
                      errorWidget: (_, __, ___) => _fallbackBox(),
                    )
                  : _fallbackBox(),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTextStyles.titleMd(context).copyWith(color: AppColors.lightOnSurface)),
                  const SizedBox(height: 2),
                  Text(subtitle, style: AppTextStyles.bodySm(context).copyWith(color: AppColors.lightOnSurfaceVariant)),
                  const SizedBox(height: 4),
                  Text(price, style: AppTextStyles.monoSm(context).copyWith(color: AppColors.lightOnSurface)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.lightOnSurfaceVariant),
          ],
        ),
      ),
    );
  }

  Widget _fallbackBox() {
    return Container(
      width: 64,
      height: 64,
      color: AppColors.lightSurfaceVariant,
      child: Icon(fallbackIcon ?? Icons.medication_outlined, color: AppColors.forestGreen, size: 28),
    );
  }
}

class _FreeAddonRow extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String subtitle;
  final String? oldPrice;

  const _FreeAddonRow({
    required this.imageUrl,
    required this.title,
    required this.subtitle,
    this.oldPrice,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: CachedNetworkImage(
            imageUrl: imageUrl,
            width: 56,
            height: 56,
            fit: BoxFit.cover,
            errorWidget: (_, __, ___) => Container(
              width: 56,
              height: 56,
              color: AppColors.lightSurfaceVariant,
              child: const Icon(Icons.card_giftcard, color: AppColors.forestGreen),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppTextStyles.titleMd(context).copyWith(color: AppColors.lightOnSurface)),
              const SizedBox(height: 2),
              Text(subtitle, style: AppTextStyles.bodySm(context).copyWith(color: AppColors.lightOnSurfaceVariant)),
              const SizedBox(height: 4),
              Row(
                children: [
                  if (oldPrice != null) ...[
                    Text(
                      oldPrice!,
                      style: AppTextStyles.monoSm(context).copyWith(
                        color: AppColors.lightOnSurfaceVariant,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.forestGreen,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text('FREE', style: AppTextStyles.labelSm(context).copyWith(color: AppColors.onForestGreen)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

