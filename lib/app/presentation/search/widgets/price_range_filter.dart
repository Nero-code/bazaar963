import 'package:bazaar963/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PriceRangeFilter extends FormField<(int?, int?)> {
  PriceRangeFilter({super.key, required AppLocalizations l10n, super.onSaved, super.validator, super.initialValue})
    : super(
        builder: (field) {
          final state = field as _PriceRangeFilterState;
          final screen = MediaQuery.sizeOf(field.context);

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 10,
            children: [
              Text('${l10n.price}   \$\$\$'),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: screen.width * .3,
                    child: TextField(
                      controller: state._startPriceController,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: InputDecoration(
                        labelText: l10n.startPrice,
                        border: const OutlineInputBorder(),
                        labelStyle: const TextStyle(fontSize: 10),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const Icon(Icons.arrow_forward, size: 15),
                  SizedBox(
                    width: screen.width * .3,
                    child: TextField(
                      controller: state._endPriceController,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: InputDecoration(
                        labelText: l10n.endPrice,
                        border: const OutlineInputBorder(),
                        labelStyle: const TextStyle(fontSize: 10),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),
              if (field.hasError)
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text(field.errorText!, style: TextStyle(color: Theme.of(field.context).colorScheme.error)),
                ),
            ],
          );
        },
      );

  @override
  FormFieldState<(int?, int?)> createState() => _PriceRangeFilterState();
}

class _PriceRangeFilterState extends FormFieldState<(int?, int?)> {
  late final TextEditingController _startPriceController;
  late final TextEditingController _endPriceController;

  @override
  void initState() {
    super.initState();
    _startPriceController = TextEditingController(text: (value?.$1 ?? '').toString());
    _endPriceController = TextEditingController(text: (value?.$2 ?? '').toString());

    _startPriceController.addListener(_onChanged);
    _endPriceController.addListener(_onChanged);
  }

  @override
  void dispose() {
    _startPriceController.removeListener(_onChanged);
    _endPriceController.removeListener(_onChanged);
    _startPriceController.dispose();
    _endPriceController.dispose();
    super.dispose();
  }

  @override
  void reset() {
    super.reset();
    _startPriceController.text = (value?.$1 ?? '').toString();
    _endPriceController.text = (value?.$2 ?? '').toString();
  }

  void _onChanged() {
    final start = int.tryParse(_startPriceController.text);
    final end = int.tryParse(_endPriceController.text);
    final newTuple = (start, end);
    if (newTuple.$1 != value?.$1 || newTuple.$2 != value?.$2) {
      didChange(newTuple);
    }
  }
}
