import 'package:flutter/material.dart';
import 'package:kadro/core/utils/responsive_layout.dart';
import 'package:kadro/shared/widgets/math_text.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

/// Test ekranındaki şıkların durumunu temsil eden enum.
///
/// Angular'daki `type OptionStatus = 'normal' | 'selected' | 'correct' | 'wrong'`
/// türünün Dart karşılığıdır.
enum OptionStatus { normal, selected, correct, wrong }

/// Şıkları kağıt kitapçık estetiğinde (üst/alt ince çizgi ve aralarında yatay
/// ayırıcılarla) tek bir birleşik liste halinde gruplayan kapsayıcı.
class OptionTileGroup extends StatelessWidget {
  final List<Widget> children;
  final bool highContrast;

  const OptionTileGroup({
    super.key,
    required this.children,
    this.highContrast = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final outerBorderColor = colorScheme.outlineVariant.withValues(
      alpha: highContrast ? 0.85 : 0.55,
    );
    final dividerColor = colorScheme.outlineVariant.withValues(
      alpha: highContrast ? 0.65 : 0.45,
    );

    return Container(
      decoration: BoxDecoration(
        border: Border.symmetric(
          horizontal: BorderSide(color: outerBorderColor, width: 1),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < children.length; i++) ...[
            children[i],
            if (i < children.length - 1)
              Divider(height: 1, thickness: 1, color: dividerColor),
          ],
        ],
      ),
    );
  }
}

/// Kitapçık & kurşun kalem estetiğinde etkileşimli soru şıkkı bileşeni.
///
/// - Normal durumda `A)` şeklinde yalın harf gösterir.
/// - Seçili durumda harfi kurşun kalemle daire içine alır (`onSurface` / `surface`).
/// - Sonuç/açıklama açıkken doğru şıkkı zümrüt yeşili, yanlış seçimi kırmızı
///   daireyle vurgular; diğer şıkları `0.55` opaklıkla geri plana çeker.
/// - Dokunmatik telefon ve tablette uzun basma (`onLongPress`) ve sağdaki
///   `eyeSlash` düğmesiyle şık eleme (`isEliminated`) desteği sunar.
class OptionTile extends StatelessWidget {
  final String label;
  final String text;
  final OptionStatus status;
  final VoidCallback? onTap;
  final bool highContrast;
  final bool isEliminated;
  final bool isDimmed;
  final VoidCallback? onToggleEliminate;

  const OptionTile({
    super.key,
    required this.label,
    required this.text,
    this.status = OptionStatus.normal,
    this.onTap,
    this.highContrast = false,
    this.isEliminated = false,
    this.isDimmed = false,
    this.onToggleEliminate,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final isCompact = ResponsiveBreakpoints.isCompact(context);
    final interactive = onTap != null;

    final isResultState =
        status == OptionStatus.correct ||
        status == OptionStatus.wrong ||
        isDimmed;
    final isStruck = isEliminated && !isResultState;

    final Color rowBackground;
    final Color? circleBg;
    final Color letterColor;
    final FontWeight textWeight;
    final Widget? trailingIcon;

    switch (status) {
      case OptionStatus.normal:
        rowBackground = Colors.transparent;
        circleBg = null;
        letterColor = isStruck
            ? colorScheme.onSurface.withValues(alpha: 0.50)
            : colorScheme.onSurface.withValues(alpha: 0.75);
        textWeight = FontWeight.w400;
        trailingIcon = null;
      case OptionStatus.selected:
        rowBackground = colorScheme.onSurface.withValues(
          alpha: isDark ? 0.10 : 0.06,
        );
        circleBg = colorScheme.onSurface;
        letterColor = colorScheme.surface;
        textWeight = FontWeight.w500;
        trailingIcon = null;
      case OptionStatus.correct:
        rowBackground = colorScheme.secondary.withValues(
          alpha: isDark ? 0.16 : 0.10,
        );
        circleBg = colorScheme.secondary;
        letterColor = colorScheme.onSecondary;
        textWeight = FontWeight.w500;
        trailingIcon = PhosphorIcon(
          PhosphorIconsFill.checkCircle,
          color: colorScheme.secondary,
          size: 20,
        );
      case OptionStatus.wrong:
        rowBackground = colorScheme.error.withValues(
          alpha: isDark ? 0.15 : 0.08,
        );
        circleBg = colorScheme.error;
        letterColor = colorScheme.onError;
        textWeight = FontWeight.w500;
        trailingIcon = PhosphorIcon(
          PhosphorIconsFill.xCircle,
          color: colorScheme.error,
          size: 20,
        );
    }

    final statusSummary = switch (status) {
      OptionStatus.selected => 'Seçili şık',
      OptionStatus.correct => 'Doğru cevap',
      OptionStatus.wrong => 'Yanlış cevap',
      OptionStatus.normal => isStruck ? 'Üstü çizili şık' : 'Seçenek',
    };

    final canShowEliminate =
        onToggleEliminate != null &&
        !isResultState &&
        (status == OptionStatus.normal || status == OptionStatus.selected);

    final letterDisplay = circleBg != null ? label : '$label)';

    final letterWidget = ExcludeSemantics(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 140),
        width: 26,
        height: 26,
        alignment: Alignment.center,
        decoration: circleBg != null
            ? BoxDecoration(color: circleBg, shape: BoxShape.circle)
            : null,
        child: Text(
          letterDisplay,
          style: theme.textTheme.labelMedium?.copyWith(
            color: letterColor,
            fontWeight: FontWeight.w700,
            decoration: isStruck && circleBg == null
                ? TextDecoration.lineThrough
                : null,
            decorationColor: colorScheme.onSurface.withValues(alpha: 0.55),
          ),
        ),
      ),
    );

    final rowContent = Material(
      color: rowBackground,
      child: InkWell(
        onTap: onTap,
        onLongPress: canShowEliminate ? onToggleEliminate : null,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isCompact ? 12 : 14,
              vertical: isCompact ? 10 : 12,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      letterWidget,
                      const SizedBox(width: 10),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: MathText(
                            text,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: isStruck
                                  ? colorScheme.onSurface.withValues(
                                      alpha: 0.50,
                                    )
                                  : colorScheme.onSurface,
                              fontWeight: textWeight,
                              height: 1.5,
                              decoration: isStruck
                                  ? TextDecoration.lineThrough
                                  : null,
                              decorationColor: colorScheme.onSurface.withValues(
                                alpha: 0.55,
                              ),
                              decorationThickness: 1.5,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                if (canShowEliminate)
                  Tooltip(
                    message: isStruck
                        ? '$label şıkkının elemesini kaldır'
                        : '$label şıkkını ele (veya basılı tut)',
                    child: IconButton(
                      key: ValueKey('option_eliminate_$label'),
                      onPressed: onToggleEliminate,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 48,
                        minHeight: 48,
                      ),
                      icon: PhosphorIcon(
                        isStruck
                            ? PhosphorIconsFill.eyeSlash
                            : PhosphorIconsRegular.eyeSlash,
                        size: 17,
                        color: isStruck
                            ? colorScheme.primary
                            : colorScheme.onSurfaceVariant.withValues(
                                alpha: 0.45,
                              ),
                      ),
                    ),
                  ),
                if (trailingIcon != null) ...[
                  const SizedBox(width: 8),
                  ExcludeSemantics(child: trailingIcon),
                ],
              ],
            ),
          ),
        ),
      ),
    );

    final tile = (isDimmed && status == OptionStatus.normal)
        ? Opacity(opacity: 0.55, child: rowContent)
        : rowContent;

    return Semantics(
      button: interactive,
      selected: status == OptionStatus.selected,
      label: '$label şıkkı ($statusSummary): $text',
      child: tile,
    );
  }
}
