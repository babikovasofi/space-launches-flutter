import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:space_launches/common/navigation/app_router.dart';
import 'package:space_launches/common/widgets/app_scaffold.dart';
import 'package:space_launches/common/widgets/load_error_view.dart';
import 'package:space_launches/features/launch/presentation/bloc/list/launch_list_bloc.dart';
import 'package:space_launches/features/launch/presentation/bloc/list/launch_list_event.dart';
import 'package:space_launches/features/launch/presentation/bloc/list/launch_list_state.dart';
import 'package:space_launches/features/launch/presentation/view/widgets/cache_banner.dart';
import 'package:space_launches/features/launch/presentation/view/widgets/launch_card.dart';
import 'package:space_launches/features/launch/presentation/view/widgets/search_field.dart';
import 'package:space_launches/l10n/app_localizations.dart';

class LaunchListScreen extends StatelessWidget {
  const LaunchListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AppScaffold(
      actions: [
        IconButton(
          onPressed: () => context.push(AppRoutes.favorites),
          tooltip: l10n.actionOpenFavorites,
          icon: const Icon(Icons.star),
        ),
      ],
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: SearchField(
              onChanged: (query) => context.read<LaunchListBloc>().add(
                LaunchListQueryChanged(query),
              ),
            ),
          ),
          BlocSelector<LaunchListBloc, LaunchListState, bool>(
            selector: (state) => state is LaunchListLoaded && state.fromCache,
            builder: (context, fromCache) =>
                fromCache ? const CacheBanner() : const SizedBox.shrink(),
          ),
          Expanded(
            child: BlocBuilder<LaunchListBloc, LaunchListState>(
              builder: (context, state) => switch (state) {
                LaunchListLoading() => const Center(
                  child: CircularProgressIndicator(),
                ),
                LaunchListFailure(:final error) => Center(
                  child: LoadErrorView(
                    error: error,
                    onRetry: () => context.read<LaunchListBloc>().add(
                      const LaunchListRetried(),
                    ),
                  ),
                ),
                LaunchListLoaded(:final items, :final query)
                    when items.isEmpty && query.isNotEmpty =>
                  Center(child: Text(l10n.searchNotFound(query))),
                LaunchListLoaded(:final items) when items.isEmpty => Center(
                  child: Text(l10n.listEmpty),
                ),
                final LaunchListLoaded loaded => _LaunchListView(state: loaded),
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _LaunchListView extends StatefulWidget {
  const _LaunchListView({required this.state});

  final LaunchListLoaded state;

  @override
  State<_LaunchListView> createState() => _LaunchListViewState();
}

class _LaunchListViewState extends State<_LaunchListView> {
  late final ScrollController _controller;

  @override
  void initState() {
    super.initState();
    _controller = ScrollController()..addListener(_onScroll);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_controller.position.extentAfter < 400) {
      context.read<LaunchListBloc>().add(const LaunchListNextPageRequested());
    }
  }

  void _retryNextPage() {
    context.read<LaunchListBloc>().add(const LaunchListNextPageRetried());
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final showFooter = state.isLoadingMore || state.loadMoreError != null;
    return ListView.separated(
      controller: _controller,
      padding: const EdgeInsets.all(16),
      itemCount: state.items.length + (showFooter ? 1 : 0),
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        if (index == state.items.length) {
          final error = state.loadMoreError;
          return error == null
              ? const Center(child: CircularProgressIndicator())
              : LoadErrorView(error: error, onRetry: _retryNextPage);
        }
        final launch = state.items[index];
        return LaunchCard(
          key: ValueKey(launch.id),
          launch: launch,
          onTap: () => context.go(AppRoutes.launch(launch.id)),
        );
      },
    );
  }
}
