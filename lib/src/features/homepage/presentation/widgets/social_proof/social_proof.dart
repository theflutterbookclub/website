import 'package:flutter/material.dart';
import 'package:heroicons_flutter/heroicons_flutter.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:tfbc/src/core/ui/ui.dart';
import 'package:tfbc/src/core/utils/responsive.dart';
import 'package:tfbc/src/features/homepage/domain/metric.dart';
import 'package:tfbc/src/features/homepage/domain/testimonial.dart';
import 'package:tfbc/src/features/homepage/presentation/widgets/animated_circle.dart';
import 'package:tfbc/src/features/homepage/presentation/widgets/social_proof/testimonial_card.dart';

class SocialProof extends StatefulWidget {
  const SocialProof({super.key});

  @override
  State<SocialProof> createState() => _SocialProofState();
}

class _SocialProofState extends State<SocialProof> {
  late final List<Testimonial> testimonials;
  late final List<MetricData> metrics;

  int testimonialIndex = 0;
  bool hoveringLeftArrow = false, hoveringRightArrow = false;

  @override
  void initState() {
    super.initState();

    testimonials = [
      Testimonial(
        image: "assets/images/man.jpg",
        name: "Sarah M.",
        position: "Senior Flutter Engineer",
        quote:
            "The discussion on BLoC architecture finally clicked for me—my code quality has significantly improved!",
      ),
      Testimonial(
        image: "assets/images/man.jpg",
        name: "David K.",
        position: "Mobile Tech Lead",
        quote:
            "Understanding state management patterns through real discussions made me a better architect. Best investment in my career.",
      ),
      Testimonial(
        image: "assets/images/man.jpg",
        name: "Priya R.",
        position: "Flutter Developer",
        quote:
            "The code review sessions pushed me to write cleaner, more maintainable code. I finally understand SOLID principles in practice!",
      ),
    ];

    metrics = [
      MetricData(
        value: "60+",
        label: "Active Developers",
        icon: Icons.people_outline,
      ),
      MetricData(
        value: "1",
        label: "Book Completed",
        icon: Icons.menu_book_outlined,
      ),
      MetricData(
        value: "150+",
        label: "Discussion Threads",
        icon: Icons.forum_outlined,
      ),
    ];
  }

  void toggleLeft() {
    --testimonialIndex;
    if (testimonialIndex < 0) {
      testimonialIndex = testimonials.length - 1;
    }

    setState(() {});
  }

  void toggleRight() {
    ++testimonialIndex;
    if (testimonialIndex >= testimonials.length) {
      testimonialIndex = 0;
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    ResponsiveBreakpointsData data = ResponsiveBreakpoints.of(context);
    final isDesktop = data.isDesktop;
    final isTablet = data.isTablet;

    return SizedBox(
      width: double.infinity,
      child: Stack(
        children: [
          const AnimatedCircle(filled: false),
          Align(
            alignment: Alignment.topCenter,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(text: "Proof in the "),
                      TextSpan(
                        text: "<Code/>",
                        style: TextStyle(color: AppColors.tertiary),
                      ),
                    ],
                  ),
                  style: AppTextStyles.bold.copyWith(
                    color: AppColors.dark,
                    fontSize: FontSizes.h2(context),
                    fontFamily: "OriginalSurfer",
                  ),
                ),
                SizedBox(height: Spacings.xs(context)),
                Text(
                  "Hear from the engineers who are leveling up their Flutter skills",
                  style: AppTextStyles.regular.copyWith(
                    color: AppColors.grey,
                    fontSize: FontSizes.bodyLarge(context),
                  ),
                ),
                SizedBox(height: Spacings.xxxl(context)),
                Center(
                  child: TestimonialCard(
                    testimonial: testimonials[testimonialIndex],
                    toggleLeft: toggleLeft,
                    toggleRight: toggleRight,
                  ),
                ),
                SizedBox(height: Spacings.xxxl(context)),
                Wrap(
                  spacing: Spacings.xl(context),
                  runSpacing: Spacings.lg(context),
                  alignment: WrapAlignment.center,
                  children: metrics
                      .map((metric) => _MetricCard(metric: metric))
                      .toList(),
                ),
                SizedBox(height: Spacings.xxxl(context)),
                //
                // // Testimonials
                // _buildTestimonialsSection(isDesktop, isTablet),
                //
                SizedBox(height: Spacings.xxl(context)),
                //
                // // Platform Info
                _buildPlatformInfo(context),
                SizedBox(height: Spacings.xxl(context)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlatformInfo(BuildContext context) {
    final platforms = [
      _PlatformTag(
        icon: Icons.video_camera_front,
        label: "Virtual Meetups via Meet",
      ),
      _PlatformTag(
        icon: HeroiconsSolid.userGroup,
        label: "Whatsapp Groups and Communities",
      ),
      _PlatformTag(icon: Icons.code, label: "Code Review Sessions"),
    ];

    return Container(
      padding: EdgeInsets.all(Spacings.lg(context)),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Text(
            "Where We Meet & Collaborate",
            style: AppTextStyles.semiBold.copyWith(
              fontSize: FontSizes.bodyLarge(context),
              color: AppColors.dark,
            ),
          ),
          SizedBox(height: Spacings.md(context)),
          Wrap(
            spacing: Spacings.md(context),
            runSpacing: Spacings.sm(context),
            alignment: WrapAlignment.center,
            children: platforms,
          ),
        ],
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final MetricData metric;

  const _MetricCard({required this.metric});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      padding: EdgeInsets.symmetric(
        horizontal: Spacings.lg(context),
        vertical: Spacings.xl(context),
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.white, AppColors.primary.withOpacity(0.02)],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.grey.withOpacity(0.15), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.08),
            blurRadius: 24,
            offset: const Offset(0, 8),
            spreadRadius: -4,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Icon with background
          Container(
            padding: EdgeInsets.all(Spacings.md(context)),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(metric.icon, size: 32, color: AppColors.primary),
          ),

          SizedBox(height: Spacings.md(context)),

          // Value
          Text(
            metric.value,
            style: AppTextStyles.bold.copyWith(
              fontSize: FontSizes.h2(context),
              color: AppColors.dark,
              letterSpacing: -0.5,
            ),
          ),

          SizedBox(height: Spacings.xs(context)),

          // Label
          Text(
            metric.label,
            textAlign: TextAlign.center,
            style: AppTextStyles.medium.copyWith(
              fontSize: FontSizes.bodyMedium(context),
              color: AppColors.grey,
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }
}

// Platform Tag Widget
class _PlatformTag extends StatelessWidget {
  final IconData icon;
  final String label;

  const _PlatformTag({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: Spacings.md(context),
        vertical: Spacings.sm(context),
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 20, color: AppColors.primary),
          SizedBox(width: Spacings.xs(context)),
          Text(
            label,
            style: AppTextStyles.medium.copyWith(
              fontSize: FontSizes.bodySmall(context),
              color: AppColors.dark,
            ),
          ),
        ],
      ),
    );
  }
}
