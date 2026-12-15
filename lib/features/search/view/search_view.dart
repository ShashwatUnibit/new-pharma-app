import 'package:drHeals/core/design_system/arc_spinner.dart';
import 'package:drHeals/core/design_system/floating_cart_bar.dart';
import 'package:drHeals/core/design_system/product_row_card.dart';
import 'package:drHeals/core/design_system/section_header.dart';
import 'package:drHeals/core/design_system/section_or_divider.dart';
import 'package:drHeals/core/design_system/sort_sheet.dart';
import 'package:drHeals/core/design_system/state_message.dart';
import 'package:drHeals/core/design_system/upload_rx_card.dart';
import 'package:drHeals/core/helper/dialog_helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:drHeals/services/app_service.dart';
import 'package:flutter/material.dart' hide SearchController;
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:lazy_load_scrollview/lazy_load_scrollview.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../controller/search_controller.dart';
import '../widgets/search_header.dart';
import '../widgets/search_widgets.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  final SearchController controller = Get.put(SearchController());

  @override
  void dispose() {
    Get.delete<SearchController>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Obx(() {
          final state = controller.state;
          final isEmptyQuery = state.searchController.text.trim().isEmpty;
          return Column(
            children: [
              SearchHeader(
                controller: state.searchController,
                onChanged: controller.onSearchChanged,
                onSubmitted: controller.performSearch,
                onClear: controller.clearSearch,
                onBack: () => context.pop(),
                showEta: isEmptyQuery,
                searching: !isEmptyQuery && state.isLoading,
              ),
              Expanded(child: _buildBody(context, state, isEmptyQuery)),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildBody(BuildContext context, SearchState state, bool isEmptyQuery) {
    if (isEmptyQuery) return _buildEmptyQuery(context, state);
    if (state.searchError.isNotEmpty) {
      return _buildMessage(
        context,
        StateMessage(
          icon: Symbols.wifi_off_rounded,
          title: 'Something went wrong',
          message: 'We couldn’t search right now. Please try again.',
          isError: true,
          action: FilledButton.icon(
            onPressed: () => controller.performSearch(state.searchController.text),
            icon: const Icon(Symbols.refresh_rounded, size: AppSizes.iconM),
            label: const Text('Retry'),
          ),
        ),
      );
    }
    if (state.searchResults.isNotEmpty) return _buildResults(context, state);
    if (state.isLoading) return const SearchSkeleton();

    final message = _buildMessage(
      context,
      StateMessage(
        icon: Symbols.search_off_rounded,
        title: 'No Results Found',
        message: 'You can ask for a specific product to us.',
        action: FilledButton.icon(
          onPressed: controller.launchWhatsApp,
          icon: const Icon(Symbols.chat_rounded, size: AppSizes.iconM),
          label: const Text('WhatsApp Us'),
        ),
        tip: 'Tip: check the spelling or search by salt name.',
      ),
    );
    if (state.selectedCategory == 'All') return message;
    // The category filter may be the reason, so it stays within reach.
    return Column(
      children: [
        _buildCategoryChips(state),
        Expanded(child: message),
      ],
    );
  }

  Widget _buildMessage(BuildContext context, Widget message) {
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.screenPadding,
        44,
        AppSpacing.screenPadding,
        AppSpacing.s6 + MediaQuery.paddingOf(context).bottom,
      ),
      child: Center(child: message),
    );
  }

  Widget _buildEmptyQuery(BuildContext context, SearchState state) {
    final heading = context.textStyles.titleMedium;
    final categories = controller.categories.where((category) => category.id != null).toList();
    return ListView(
      padding: EdgeInsets.only(bottom: AppSpacing.s6 + MediaQuery.paddingOf(context).bottom),
      children: [
        const SectionOrDivider(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
          child: UploadRxCard.arrow(onTap: _openUploadPrescription),
        ),
        if (state.recentSearches.isEmpty) ...[
          if (state.recentLoaded)
            const Padding(
              padding: EdgeInsets.fromLTRB(AppSpacing.screenPadding, AppSpacing.s8, AppSpacing.screenPadding, 0),
              child: StateMessage(
                icon: Symbols.history_rounded,
                title: 'No recent searches',
                message: 'Your searches will show up here.',
              ),
            ),
        ] else ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(AppSpacing.screenPadding, 18, AppSpacing.screenPadding, 0),
            child: Row(
              children: [
                Expanded(
                  child: Semantics(header: true, child: Text('Recent Searches', style: heading)),
                ),
                TextButton(
                  onPressed: controller.clearAllRecent,
                  style: const ButtonStyle(tapTargetSize: MaterialTapTargetSize.shrinkWrap),
                  child: const Text('Clear All'),
                ),
              ],
            ),
          ),
          for (final query in state.recentSearches)
            RecentSearchTile(
              query: query,
              onTap: () => controller.onRecentTap(query),
              onDelete: () => controller.removeRecent(query),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(AppSpacing.screenPadding, 14, AppSpacing.screenPadding, 10),
            child: Semantics(header: true, child: Text('Popular searches', style: heading)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
            child: Wrap(
              spacing: AppSpacing.s2,
              runSpacing: AppSpacing.s2,
              children: [
                for (final term in SearchController.popularSearches)
                  SearchChip(
                    label: term,
                    icon: Symbols.trending_up_rounded,
                    onTap: () => controller.onRecentTap(term),
                  ),
              ],
            ),
          ),
          if (categories.isNotEmpty) ...[
            const SizedBox(height: 20),
            const SectionHeader('Popular Health Categories'),
            PopularCategories(categories: categories, onTap: controller.onCategoryTap),
          ],
        ],
      ],
    );
  }

  void _openUploadPrescription() {
    if (Get.find<AppController>().isGuest) {
      DialogHelper.showGuestLoginDialog(context);
    } else {
      appRouter.pushNamed(AppRoutes.uploadPrescription);
    }
  }

  Widget _buildCategoryChips(SearchState state) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.fromLTRB(AppSpacing.screenPadding, AppSpacing.s3, AppSpacing.screenPadding, 0),
      child: Row(
        spacing: AppSpacing.s2,
        children: [
          for (final category in controller.categories)
            SearchChip(
              label: category.name ?? '',
              selected: category.name == state.selectedCategory,
              onTap: () => controller.onCategorySelected(category.name ?? ''),
            ),
        ],
      ),
    );
  }

  Widget _buildResults(BuildContext context, SearchState state) {
    final products = state.searchResults;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    return Stack(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCategoryChips(state),
            Padding(
              padding: const EdgeInsets.fromLTRB(AppSpacing.screenPadding, AppSpacing.s3, AppSpacing.screenPadding, 0),
              child: Row(
                spacing: AppSpacing.s2,
                children: [
                  Expanded(
                    child: Text(
                      '${state.totalResults} ${state.totalResults == 1 ? 'result' : 'results'} found',
                      style: context.textStyles.bodyMedium?.copyWith(color: context.appColors.onSurfaceVariant),
                    ),
                  ),
                  SearchChip(
                    label: state.selectedSort,
                    icon: Symbols.swap_vert_rounded,
                    trailingIcon: Symbols.keyboard_arrow_down_rounded,
                    onTap: _openSort,
                  ),
                ],
              ),
            ),
            Expanded(
              child: LazyLoadScrollView(
                onEndOfPage: controller.loadMore,
                isLoading: state.isPaginating,
                child: ListView.separated(
                  // The end padding keeps the last card clear of the cart bar.
                  padding: EdgeInsets.fromLTRB(
                    AppSpacing.screenPadding,
                    10,
                    AppSpacing.screenPadding,
                    AppSizes.cartBarHeight + AppSpacing.s8 + bottomInset,
                  ),
                  itemCount: products.length + (state.isPaginating ? 1 : 0),
                  separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.s3),
                  itemBuilder: (context, index) {
                    if (index == products.length) {
                      return Padding(
                        padding: const EdgeInsets.all(AppSpacing.s3),
                        child: Center(child: ArcSpinner(color: context.appColors.primary)),
                      );
                    }
                    return ProductRowCard(product: products[index], showWishlist: true);
                  },
                ),
              ),
            ),
          ],
        ),
        Positioned(left: 0, right: 0, bottom: AppSpacing.s4 + bottomInset, child: const FloatingCartBar()),
      ],
    );
  }

  Future<void> _openSort() async {
    FocusManager.instance.primaryFocus?.unfocus();
    final selected = controller.state.selectedSort;
    final sort = await showSortSheet(context, options: controller.sortOptions, selected: selected);
    if (mounted && sort != selected) controller.onSortChanged(sort);
  }
}
