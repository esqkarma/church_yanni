import 'package:church_user/core/theme/app_sizes.dart';
import 'package:material_ui/material_ui.dart';

class AuthIllustration extends StatelessWidget {
  const AuthIllustration(this.asset, {super.key});

  static const login = 'assets/avatars/login_illustration.png';
  static const family = 'assets/avatars/family_church.png';
  static const house = 'assets/avatars/house.png';

  final String asset;

  @override
  Widget build(BuildContext context) {
    final viewport = MediaQuery.sizeOf(context);
    final maxHeight = (viewport.height * 0.24).clamp(
      0.0,
      AppSizes.artworkMaxSize,
    );

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxHeight),
        child: AspectRatio(
          aspectRatio: 3 / 2,
          child: Image.asset(
            asset,
            fit: BoxFit.contain,
            excludeFromSemantics: true,
          ),
        ),
      ),
    );
  }
}
