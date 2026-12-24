import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../providers/instrument_provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/instrument_card.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key, this.initialCategory, this.initialRegion});

  final String? initialCategory;
  final String? initialRegion;

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  late final TextEditingController _searchController;
  bool _appliedInitial = false;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_appliedInitial) return;
    final provider = context.read<InstrumentProvider>();
    // apply route-provided filters once
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      provider.applyFilters(
        category: widget.initialCategory,
        region: widget.initialRegion,
      );
      _searchController.text = provider.query;
    });
    _appliedInitial = true;
  }

  @override
  void didUpdateWidget(covariant ExploreScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialCategory != widget.initialCategory ||
        oldWidget.initialRegion != widget.initialRegion) {
      final provider = context.read<InstrumentProvider>();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        provider.applyFilters(
          category: widget.initialCategory ?? provider.category,
          region: widget.initialRegion ?? provider.region,
        );
      });
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<InstrumentProvider>();
    final results = provider.filtered;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Explore Instruments'),
        actions: [
          if (provider.hasActiveFilters || provider.sortBy != 'Name (A-Z)')
            TextButton(
              onPressed: () {
                provider.clearFilters();
                _searchController.clear();
              },
              child: const Text('Clear'),
            ),
          const SizedBox(width: 4),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
            child: Column(
              children: [
                TextField(
                  controller: _searchController,
                  onChanged: provider.setQuery,
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: 'Search by name, origin, or tradition...',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.close_rounded),
                            onPressed: () {
                              _searchController.clear();
                              provider.setQuery('');
                            },
                          )
                        : null,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _FilterDropdown(
                        label: 'Category',
                        value: provider.category,
                        items: provider.categories,
                        onChanged: (v) => provider.setCategory(v ?? 'All'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _FilterDropdown(
                        label: 'Country',
                        value: provider.country,
                        items: provider.countries,
                        onChanged: (v) => provider.setCountry(v ?? 'All'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: _FilterDropdown(
                        label: 'Region',
                        value: provider.region,
                        items: provider.regions,
                        onChanged: (v) => provider.setRegion(v ?? 'All'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _FilterDropdown(
                        label: 'Sort by',
                        value: provider.sortBy,
                        items: provider.sortOptions,
                        onChanged: (v) => provider.setSortBy(v ?? 'Name (A-Z)'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Text(
                      '${results.length} ${results.length == 1 ? 'instrument' : 'instruments'}',
                      style: AppTextStyles.labelMedium.copyWith(color: AppColors.textSecondary),
                    ),
                    const Spacer(),
                    if (provider.hasActiveFilters)
                      Text(
                        'Filters active',
                        style: AppTextStyles.labelSmall.copyWith(color: AppColors.primary),
                      ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: results.isEmpty
                ? EmptyState(
                    icon: Icons.search_off_rounded,
                    title: 'No instruments found',
                    message:
                        'Try adjusting your search or filters to discover more of the collection.',
                    actionLabel: 'Clear filters',
                    onAction: () {
                      provider.clearFilters();
                      _searchController.clear();
                    },
                  )
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 14,
                      crossAxisSpacing: 14,
                      childAspectRatio: 0.62,
                    ),
                    itemCount: results.length,
                    itemBuilder: (context, index) {
                      final item = results[index];
                      return InstrumentCard(
                        instrument: item,
                        compact: true,
                        onTap: () => context.push('/instrument/${item.id}'),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _FilterDropdown extends StatelessWidget {
  const _FilterDropdown({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  final String label;
  final String value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final safeValue = items.contains(value) ? value : items.first;
    return DropdownButtonFormField<String>(
      value: safeValue,
      isExpanded: true,
      icon: const Icon(Icons.keyboard_arrow_down_rounded),
      decoration: InputDecoration(
        labelText: label,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      ),
      selectedItemBuilder: (context) {
        return items
            .map((e) => Text(
                  e,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodySmall.copyWith(color: AppColors.textPrimary),
                ))
            .toList();
      },
      items: items
          .map(
            (e) => DropdownMenuItem<String>(
              value: e,
              child: Text(
                e,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textPrimary),
              ),
            ),
          )
          .toList(),
      onChanged: onChanged,
    );
  }
}
