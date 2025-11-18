part of 'contact_us_widgets_imports.dart';

class SocialButton extends StatelessWidget {
  const SocialButton({
    super.key,
    required this.icon,
    required this.onTap,
  });

  final String icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Image.network(
        icon,
        width: AppSize.sW25,
        height: AppSize.sW25,
      ),
    );
  }
}
