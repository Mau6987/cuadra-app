import 'package:flutter/material.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/core/money/currency.dart';

/// Opens the currency picker (spec 002, RF-2): the main currency first,
/// then Mis monedas and the rest of the active catalog, with a search by
/// code or name. Answers the chosen one, or null if closed.
Future<CurrencyInfo?> pickCurrency(
  BuildContext context,
  CurrencyCatalog catalog, {
  String? selected,
}) => showModalBottomSheet<CurrencyInfo>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (context) => FractionallySizedBox(
    heightFactor: 0.8,
    child: _CurrencyPicker(catalog: catalog, selected: selected),
  ),
);

class _CurrencyPicker extends StatefulWidget {
  const _CurrencyPicker({required this.catalog, this.selected});

  final CurrencyCatalog catalog;
  final String? selected;

  @override
  State<_CurrencyPicker> createState() => _CurrencyPickerState();
}

class _CurrencyPickerState extends State<_CurrencyPicker> {
  String _query = '';

  bool _matches(CurrencyInfo c) {
    final q = _query.trim().toLowerCase();
    return q.isEmpty ||
        c.code.toLowerCase().contains(q) ||
        c.name.toLowerCase().contains(q);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final shown = widget.catalog.pickerOrder.where(_matches).toList();
    final mine = shown.where((c) => c.isMine || c.isMain).toList();
    final others = shown.where((c) => !c.isMine && !c.isMain).toList();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          TextField(
            key: const Key('currency_search'),
            onChanged: (value) => setState(() => _query = value),
            decoration: InputDecoration(
              hintText: l10n.accountsCurrencySearch,
              prefixIcon: const Icon(Icons.search),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView(
              children: [
                if (mine.isNotEmpty) _Section(l10n.accountsMyCurrencies),
                for (final c in mine) _option(context, c),
                if (others.isNotEmpty) _Section(l10n.accountsOtherCurrencies),
                for (final c in others) _option(context, c),
                if (shown.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      l10n.accountsCurrencyNoMatch,
                      textAlign: TextAlign.center,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _option(BuildContext context, CurrencyInfo currency) {
    final selected = currency.code == widget.selected;
    return ListTile(
      key: Key('currency_option_${currency.code}'),
      selected: selected,
      leading: SizedBox(
        width: 40,
        child: Text(
          currency.symbol,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
      ),
      title: Text(currency.name),
      subtitle: currency.isMain
          ? Text(AppLocalizations.of(context).accountsMainCurrency)
          : null,
      trailing: Text(
        currency.code,
        style: const TextStyle(fontWeight: FontWeight.w700),
      ),
      onTap: () => Navigator.of(context).pop(currency),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section(this.title);

  final String title;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
    child: Semantics(
      header: true,
      child: Text(
        title,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: context.moneyMapColors.mutedText,
        ),
      ),
    ),
  );
}
