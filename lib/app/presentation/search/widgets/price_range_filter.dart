import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class PriceRangeFilter extends StatefulWidget {
  const PriceRangeFilter({
    super.key,
    required this.initialPriceRange,
    required this.onPriceRangeChanged,
    required this.l10n,
  });

  final (int, int) initialPriceRange;
  final void Function((int, int)) onPriceRangeChanged;
  final AppLocalizations l10n;

  @override
  State<PriceRangeFilter> createState() => _PriceRangeFilterState();
}

class _PriceRangeFilterState extends State<PriceRangeFilter> {
  late (int, int) _currentPriceRange;

  @override
  void initState() {
    super.initState();
    _currentPriceRange = widget.initialPriceRange;
  }

  @override
  void didUpdateWidget(covariant PriceRangeFilter oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialPriceRange != oldWidget.initialPriceRange) {
      setState(() {
        _currentPriceRange = widget.initialPriceRange;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.l10n.priceRange),
        RangeSlider(
          values: RangeValues(_currentPriceRange.$1.toDouble(), _currentPriceRange.$2.toDouble()),
          min: 0,
          max: 1000000,
          divisions: 50,
          labels: RangeLabels('${_currentPriceRange.$1}', '${_currentPriceRange.$2}'),
          onChanged: (values) {
            setState(() {
              _currentPriceRange = (values.start.toInt(), values.end.toInt());
            });
          },
          onChangeEnd: (values) {
            widget.onPriceRangeChanged((values.start.toInt(), values.end.toInt()));
          },
        ),
      ],
    );
  }
}
