import 'package:flutter/material.dart';
import '../../tokens/design_tokens.dart';

enum DSAvatarSize { xs, sm, md, lg, xl }

/// BIZ Design System — DSAvatar
///
/// Usage:
///   DSAvatar.network(url: user.photoUrl, size: DSAvatarSize.md)
///   DSAvatar.initials(name: 'James Dev', size: DSAvatarSize.lg)
///   DSAvatar.icon(icon: Icons.person)
class DSAvatar extends StatelessWidget {
  const DSAvatar._({
    super.key,
    required this.size,
    this.imageUrl,
    this.initials,
    this.icon,
    this.onTap,                              // DEV ACTION SLOT
    this.showBorder = false,
  });

  factory DSAvatar.network({
    Key? key,
    required String url,
    DSAvatarSize size = DSAvatarSize.md,
    VoidCallback? onTap,
    bool showBorder = false,
  }) => DSAvatar._(key: key, size: size, imageUrl: url, onTap: onTap, showBorder: showBorder);

  factory DSAvatar.initials({
    Key? key,
    required String name,
    DSAvatarSize size = DSAvatarSize.md,
    VoidCallback? onTap,
    bool showBorder = false,
  }) {
    final parts = name.trim().split(' ');
    final initials = parts.length >= 2
        ? '${parts.first[0]}${parts.last[0]}'.toUpperCase()
        : name.substring(0, name.length.clamp(0, 2)).toUpperCase();
    return DSAvatar._(key: key, size: size, initials: initials, onTap: onTap, showBorder: showBorder);
  }

  factory DSAvatar.icon({
    Key? key,
    IconData icon = Icons.person,
    DSAvatarSize size = DSAvatarSize.md,
    VoidCallback? onTap,
    bool showBorder = false,
  }) => DSAvatar._(key: key, size: size, icon: icon, onTap: onTap, showBorder: showBorder);

  final DSAvatarSize  size;
  final String?       imageUrl;
  final String?       initials;
  final IconData?     icon;
  final VoidCallback? onTap;        // DEV ACTION SLOT
  final bool          showBorder;

  @override
  Widget build(BuildContext context) {
    final tokens = _sizeTokens(size);
    final diameter = tokens.diameter;

    Widget content;
    if (imageUrl != null) {
      content = Image.network(
        imageUrl!,
        width:  diameter,
        height: diameter,
        fit:    BoxFit.cover,
        errorBuilder: (_, _, _) => _fallback(tokens),
        loadingBuilder: (_, child, progress) =>
            progress == null ? child : _shimmer(diameter),
      );
    } else {
      content = _fallback(tokens);
    }

    Widget avatar = Container(
      width:  diameter,
      height: diameter,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: showBorder
            ? Border.all(
                color: DSColors.surfaceBackground,
                width: 2,
              )
            : null,
      ),
      child: ClipOval(child: content),
    );

    if (onTap != null) {
      avatar = GestureDetector(onTap: onTap, child: avatar);
    }

    return avatar;
  }

  Widget _fallback(_AvatarSizeTokens tokens) {
    return Container(
      width:  tokens.diameter,
      height: tokens.diameter,
      color:  DSColors.brandPrimaryLight,
      alignment: Alignment.center,
      child: initials != null
          ? Text(
              initials!,
              style: tokens.textStyle.copyWith(color: DSColors.brandPrimary),
            )
          : Icon(
              icon ?? Icons.person,
              size:  tokens.diameter * 0.5,
              color: DSColors.brandPrimary,
            ),
    );
  }

  Widget _shimmer(double diameter) {
    return Container(
      width:  diameter,
      height: diameter,
      color:  DSColors.neutral200,
    );
  }

  _AvatarSizeTokens _sizeTokens(DSAvatarSize s) => switch (s) {
    DSAvatarSize.xs => _AvatarSizeTokens(diameter: 24, textStyle: DSTextStyle.labelSmall),
    DSAvatarSize.sm => _AvatarSizeTokens(diameter: 32, textStyle: DSTextStyle.labelMedium),
    DSAvatarSize.md => _AvatarSizeTokens(diameter: 40, textStyle: DSTextStyle.titleSmall),
    DSAvatarSize.lg => _AvatarSizeTokens(diameter: 56, textStyle: DSTextStyle.titleMedium),
    DSAvatarSize.xl => _AvatarSizeTokens(diameter: 72, textStyle: DSTextStyle.titleLarge),
  };
}

class _AvatarSizeTokens {
  final double    diameter;
  final TextStyle textStyle;
  const _AvatarSizeTokens({required this.diameter, required this.textStyle});
}
