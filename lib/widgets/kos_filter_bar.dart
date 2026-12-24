import 'package:flutter/material.dart';

class KosFilterBar extends StatelessWidget {
  final int? maxPrice;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<int?> onMaxPriceChanged;

  const KosFilterBar({
    super.key,
    required this.maxPrice,
    required this.onSearchChanged,
    required this.onMaxPriceChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          decoration: const InputDecoration(
            hintText: 'Cari berdasarkan area atau nama kos...',
            prefixIcon: Icon(Icons.search_rounded),
          ),
          onChanged: onSearchChanged,
        ),
        const SizedBox(height: 10),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              const Text('Harga Maks: '),
              const SizedBox(width: 8),
              ChoiceChip(
                label: const Text('Semua'),
                selected: maxPrice == null,
                onSelected: (_) => onMaxPriceChanged(null),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: const Text('<= Rp 1 Juta'),
                selected: maxPrice == 1000000,
                onSelected: (_) => onMaxPriceChanged(1000000),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: const Text('<= Rp 1,5 Juta'),
                selected: maxPrice == 1500000,
                onSelected: (_) => onMaxPriceChanged(1500000),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: const Text('<= Rp 2 Juta'),
                selected: maxPrice == 2000000,
                onSelected: (_) => onMaxPriceChanged(2000000),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
