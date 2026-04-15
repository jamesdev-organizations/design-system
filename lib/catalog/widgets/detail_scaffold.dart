import 'package:flutter/material.dart';
import '../../design_system.dart';
import 'catalog_search_bar.dart';

/// Model mỗi item trong detail screen
class CatalogEntry {
  const CatalogEntry({
    required this.name,
    this.description,
    this.tags = const [],
    required this.builder,
  });

  final String                     name;
  final String?                    description;
  final List<String>               tags;
  final WidgetBuilder              builder;   // trả về preview widget

  bool matches(String query) {
    if (query.isEmpty) return true;
    final q = query.toLowerCase();
    return name.toLowerCase().contains(q) ||
        (description?.toLowerCase().contains(q) ?? false) ||
        tags.any((t) => t.toLowerCase().contains(q));
  }
}

/// Scaffold chung cho mọi detail screen — có search + filtered list
class CatalogDetailScaffold extends StatefulWidget {
  const CatalogDetailScaffold({
    super.key,
    required this.title,
    required this.entries,
    this.searchHint,
  });

  final String             title;
  final List<CatalogEntry> entries;
  final String?            searchHint;

  @override
  State<CatalogDetailScaffold> createState() => _CatalogDetailScaffoldState();
}

class _CatalogDetailScaffoldState extends State<CatalogDetailScaffold> {
  final _search = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<CatalogEntry> get _filtered =>
      widget.entries.where((e) => e.matches(_query)).toList();

  @override
  Widget build(BuildContext context) {
    final filtered = _filtered;

    return Scaffold(
      backgroundColor: DSColors.surfaceBackground,
      appBar: AppBar(
        backgroundColor:  DSColors.surfaceBackground,
        elevation:        0,
        scrolledUnderElevation: 1,
        leading: IconButton(
          icon:    Icon(Icons.arrow_back, size: DSIconSize.md),
          color:   DSColors.textPrimary,
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(widget.title, style: DSTextStyle.titleLarge),
        titleTextStyle: DSTextStyle.titleLarge,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(64),
          child: Padding(
            padding: EdgeInsets.fromLTRB(DSSpacing.s6, 0, DSSpacing.s6, DSSpacing.s5),
            child: CatalogSearchBar(
              controller: _search,
              hint:       widget.searchHint ?? 'Search ${widget.title.toLowerCase()}...',
              onChanged:  (v) => setState(() => _query = v),
            ),
          ),
        ),
      ),
      body: filtered.isEmpty
          ? _EmptyState(query: _query)
          : ListView.separated(
              padding:          EdgeInsets.fromLTRB(DSSpacing.s6, DSSpacing.s6, DSSpacing.s6, DSSpacing.s11),
              itemCount:        filtered.length,
              separatorBuilder: (_, _) => SizedBox(height: DSSpacing.s6),
              itemBuilder: (ctx, i) {
                final entry = filtered[i];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Entry label ──────────────────────────────────────
                    Row(
                      children: [
                        Expanded(
                          child: Text(entry.name, style: DSTextStyle.labelLarge),
                        ),
                        if (entry.tags.isNotEmpty)
                          Wrap(
                            spacing: DSSpacing.s2,
                            children: entry.tags
                                .map((t) => DSBadge(label: t))
                                .toList(),
                          ),
                      ],
                    ),
                    if (entry.description != null) ...[
                      SizedBox(height: DSSpacing.s2),
                      Text(
                        entry.description!,
                        style: DSTextStyle.bodySmall.copyWith(color: DSColors.textSecondary),
                      ),
                    ],
                    SizedBox(height: DSSpacing.s4),
                    // ── Preview ──────────────────────────────────────────
                    Container(
                      width:      double.infinity,
                      padding:    EdgeInsets.all(DSSpacing.s6),
                      decoration: BoxDecoration(
                        color:        DSColors.surfaceSurface1,
                        borderRadius: DSRadius.lgAll,
                        border:       Border.all(color: DSColors.borderDefault),
                      ),
                      child: entry.builder(ctx),
                    ),
                  ],
                );
              },
            ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.query});
  final String query;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.search_off, size: 48, color: DSColors.neutral300),
          SizedBox(height: DSSpacing.s5),
          Text('No results for "$query"', style: DSTextStyle.titleSmall),
          SizedBox(height: DSSpacing.s3),
          Text('Try a different keyword', style: DSTextStyle.bodySmall.copyWith(color: DSColors.textSecondary)),
        ],
      ),
    );
  }
}
