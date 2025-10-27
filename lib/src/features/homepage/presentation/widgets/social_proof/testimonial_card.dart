import 'package:flutter/material.dart';
import 'package:heroicons_flutter/heroicons_flutter.dart';
import 'package:tfbc/src/core/ui/ui.dart';
import 'package:tfbc/src/core/utils/responsive.dart';
import 'package:tfbc/src/features/homepage/domain/testimonial.dart';
import 'package:tfbc/src/features/homepage/presentation/widgets/social_proof/toggle_icon.dart';

class TestimonialCard extends StatefulWidget {
  final Testimonial testimonial;
  final VoidCallback toggleLeft, toggleRight;

  const TestimonialCard({
    super.key,
    required this.testimonial,
    required this.toggleLeft,
    required this.toggleRight,
  });

  @override
  State<TestimonialCard> createState() => _TestimonialCardState();
}

class _TestimonialCardState extends State<TestimonialCard>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<Offset> quoteAnimation;
  late Animation<double> detailsAnimation;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    quoteAnimation = Tween<Offset>(
      begin: const Offset(0.0, -0.25),
      end: const Offset(0.0, 0.0),
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeOutCubic));

    detailsAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.fastOutSlowIn));
  }

  @override
  void didUpdateWidget(covariant TestimonialCard oldWidget) {
    if (oldWidget.testimonial != widget.testimonial) {
      controller.reset();
      controller.forward();
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.responsive(500),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(Spacings.xxl(context)),
          topRight: Radius.circular(Spacings.xs(context)),
          bottomLeft: Radius.circular(Spacings.xs(context)),
          bottomRight: Radius.circular(Spacings.xxl(context)),
        ),
      ),
      padding: Paddings.allLg(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "“",
            style: AppTextStyles.bold.copyWith(
              fontSize: FontSizes.display1(context),
              color: AppColors.tertiary,
            ),
          ),
          SlideTransition(
            position: quoteAnimation,
            child: Text(
              widget.testimonial.quote,
              style: AppTextStyles.semiBold.copyWith(
                fontSize: FontSizes.h5(context),
                color: AppColors.dark,
              ),
            ),
          ),
          SizedBox(height: Spacings.xl(context)),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              FadeTransition(
                opacity: detailsAnimation,
                child: Row(
                  spacing: Spacings.md(context),
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(Spacings.sm(context)),
                      child: Image.asset(
                        widget.testimonial.image,
                        width: context.responsive(40),
                        height: context.responsive(40),
                        fit: BoxFit.cover,
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.testimonial.name,
                          style: AppTextStyles.semiBold.copyWith(
                            fontSize: FontSizes.bodyLarge(context),
                            color: AppColors.dark,
                          ),
                        ),
                        Text(
                          widget.testimonial.position,
                          style: AppTextStyles.regular.copyWith(
                            fontSize: FontSizes.bodySmall(context),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Row(
                spacing: Spacings.md(context),
                children: [
                  ToggleIcon(
                    color: AppColors.tertiary,
                    solid: HeroiconsSolid.arrowLeftCircle,
                    outlined: HeroiconsOutline.arrowLeftCircle,
                    onTap: widget.toggleLeft,
                  ),
                  ToggleIcon(
                    color: AppColors.tertiary,
                    solid: HeroiconsSolid.arrowRightCircle,
                    outlined: HeroiconsOutline.arrowRightCircle,
                    onTap: widget.toggleRight,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
