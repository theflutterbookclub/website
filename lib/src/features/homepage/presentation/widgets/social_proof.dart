import 'package:flutter/material.dart';
import 'package:tfbc/src/core/ui/ui.dart';
import 'package:tfbc/src/core/utils/responsive.dart';
import 'package:tfbc/src/features/homepage/domain/testimonial.dart';
import 'package:tfbc/src/features/homepage/presentation/widgets/animated_circle.dart';
import 'package:tfbc/src/features/homepage/presentation/widgets/image_clipper.dart';

class SocialProof extends StatefulWidget {
  const SocialProof({super.key});

  @override
  State<SocialProof> createState() => _SocialProofState();
}

class _SocialProofState extends State<SocialProof> {
  late final List<Testimonial> testimonials;

  @override
  void initState() {
    super.initState();

    testimonials = [
      Testimonial(
        image: "assets/images/man.jpg",
        name: "John Doe",
        position: "Flutter Developer",
        quote:
            "Flutter is the best framework for building cross-platform apps. I love it!",
      ),
      Testimonial(
        image: "assets/images/man.jpg",
        name: "Jane Smith",
        position: "Flutter Developer",
        quote:
            "Flutter is the best framework for building cross-platform apps. I love it!",
      ),
      Testimonial(
        image: "assets/images/man.jpg",
        name: "John Doe",
        position: "Flutter Developer",
        quote:
            "Flutter is the best framework for building cross-platform apps. I love it!",
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.white,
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
                        style: TextStyle(color: AppColors.primary),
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
                SizedBox(
                  width: 800,
                  child: Row(
                    children: [
                      ClipPath(
                        clipper: ImageClipper(),
                        child: Image.asset(
                          "assets/images/man.jpg",
                          width: 250,
                          height: 250,
                          fit: BoxFit.cover,
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


