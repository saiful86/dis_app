import 'package:dis_mobile/app/helpers/script_locale.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:flutter/material.dart';

/// Shared accessibility building blocks for the form screens.
///
/// The PWD forms render a field's visible label as a `Text` sibling above the
/// input, with a red `*` beside it for required fields. Both of those are
/// invisible to a screen reader on their own: the label is a separate node from
/// the field it names, and the asterisk carries its meaning purely in colour.
/// These widgets fix that in one place so the four near-identical form flows
/// can be migrated mechanically.

/// A field's visible label, announced as a single phrase.
///
/// Replaces the hand-written
/// `Row(children: [Text(label), Semantics(label: 'Mandatory Field', ...)])`
/// pattern, which made TalkBack stop three separate times — once on the label,
/// once on 'Mandatory Field', once on the field — leaving the user to reassemble
/// them.
///
/// Pair it with `AppTextField(semanticLabel: ..., isRequired: ...)` so the input
/// itself carries the same name.
class FieldLabel extends StatelessWidget {
  final String text;
  final bool isRequired;
  final TextStyle? style;
  final EdgeInsetsGeometry? padding;

  const FieldLabel(
    this.text, {
    Key? key,
    this.isRequired = false,
    this.style,
    this.padding,
  }) : super(key: key);

  /// The phrase a screen reader should read for this label.
  String get semanticText =>
      isRequired ? '$text, ${A11yPhrases.required(text)}' : text;

  @override
  Widget build(BuildContext context) {
    final effectiveStyle = style ?? AppFonts.style();

    final label = MergeSemantics(
      child: Semantics(
        attributedLabel: ScriptLocale.attribute(semanticText),
        excludeSemantics: true,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(child: Text(text, style: effectiveStyle)),
            if (isRequired)
              Text(' *',
                  style: effectiveStyle.copyWith(
                    color: AppColors.red,
                    fontSize: 16.0,
                  )),
          ],
        ),
      ),
    );

    return padding == null ? label : Padding(padding: padding!, child: label);
  }
}

/// Marks [child] as a section heading.
///
/// Screen readers can jump heading to heading, which turns these very long
/// multi-section forms into something navigable instead of a flat wall of
/// fields the user must swipe through in order.
class A11yHeading extends StatelessWidget {
  final Widget child;
  final String? label;

  const A11yHeading({Key? key, required this.child, this.label})
      : super(key: key);

  @override
  Widget build(BuildContext context) => Semantics(
        header: true,
        attributedLabel: label == null ? null : ScriptLocale.attribute(label!),
        child: child,
      );
}

/// An icon-only button that announces what it does.
///
/// A bare [IconButton] with no tooltip announces nothing useful — the app has
/// 76 of them — so a screen-reader user hears "button" and has to guess. The
/// [label] doubles as the tooltip, which also helps sighted users who do not
/// recognise the glyph.
///
/// [iconSize] is a floor, and the hit area is padded to [AppSizes.minTapTarget]
/// independently of it, so a small glyph still gets a full-size target.
class A11yIconButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onPressed;
  final double iconSize;
  final Color? color;

  const A11yIconButton({
    Key? key,
    required this.icon,
    required this.label,
    required this.onPressed,
    this.iconSize = AppSizes.minIconSize,
    this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) => IconButton(
        icon: Icon(icon, color: color),
        // Never below the legibility floor, however the caller sizes it.
        iconSize:
            iconSize < AppSizes.minIconSize ? AppSizes.minIconSize : iconSize,
        tooltip: label,
        onPressed: onPressed,
        constraints: const BoxConstraints(
          minWidth: AppSizes.minTapTarget,
          minHeight: AppSizes.minTapTarget,
        ),
      );
}

/// Names a decorative or informational image.
///
/// An unlabelled [Image] is announced as nothing at all, so any image carrying
/// meaning needs one. Pass `isDecorative: true` for images that carry none —
/// that hides them from the screen reader instead of reading a filename.
class A11yImage extends StatelessWidget {
  final Widget child;
  final String? label;
  final bool isDecorative;

  const A11yImage({
    Key? key,
    required this.child,
    this.label,
    this.isDecorative = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (isDecorative) return ExcludeSemantics(child: child);
    return Semantics(
      image: true,
      attributedLabel: label == null ? null : ScriptLocale.attribute(label!),
      child: child,
    );
  }
}
