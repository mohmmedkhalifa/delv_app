import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/network/api_client.dart';
import '../../../core/utils/helpers.dart';
import '../../../core/config/routes/app_routes.dart';
import '../../../domain/entities/order.dart';
import '../../widgets/order_card.dart';

final _historyOrdersProvider =
    StateNotifierProvider.autoDispose<_HistoryOrdersNotifier, _HistoryOrdersState>((ref) {
  final api = ref.watch(apiClientProvider);
  return _HistoryOrdersNotifier(api);
});

class _HistoryOrdersState {
  final List<Order> all;
  final bool isLoading;
  final bool hasMore;
  final int page;
  final String? error;

  _HistoryOrdersState({
    this.all = const [],
    this.isLoading = false,
    this.hasMore = true,
    this.page = 1,
    this.error,
  });

  _HistoryOrdersState copyWith({
    List<Order>? all,
    bool? isLoading,
    bool? hasMore,
    int? page,
    String? error,
    bool clearError = false,
  }) => _HistoryOrdersState(
    all: all ?? this.all,
    isLoading: isLoading ?? this.isLoading,
    hasMore: hasMore ?? this.hasMore,
    page: page ?? this.page,
    error: clearError ? null : error ?? this.error,
  );
}

class _HistoryOrdersNotifier extends StateNotifier<_HistoryOrdersState> {
  final ApiClient _api;

  _HistoryOrdersNotifier(this._api) : super(_HistoryOrdersState());

  Future<void> loadOrders({bool refresh = false}) async {
    if (refresh) {
      state = state.copyWith(isLoading: true, page: 1, hasMore: true, all: []);
    } else if (state.isLoading || !state.hasMore) {
      return;
    } else {
      state = state.copyWith(isLoading: true);
    }

    try {
      final res = await _api.get('/user/orders', queryParameters: {'page': state.page});
      final d = res.data;
      final b = d is Map<String, dynamic> ? (d['data'] as Map<String, dynamic>? ?? d) : d;
      final list = (b['orders'] as List<dynamic>? ?? []);
      final orders = list.map((e) => Order.fromJson(e as Map<String, dynamic>)).toList();
      final meta = b is Map<String, dynamic> ? b['meta'] as Map<String, dynamic>? : null;
      final hasMore = meta?['hasMore'] as bool? ?? meta?['has_more'] as bool? ?? orders.length >= 20;

      state = state.copyWith(
        all: refresh ? orders : [...state.all, ...orders],
        isLoading: false,
        hasMore: hasMore,
        page: state.page + 1,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}

class OrderHistoryScreen extends ConsumerStatefulWidget {
  const OrderHistoryScreen({super.key});

  @override
  ConsumerState<OrderHistoryScreen> createState() => _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends ConsumerState<OrderHistoryScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(_historyOrdersProvider.notifier).loadOrders(refresh: true);
    });
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
      ref.read(_historyOrdersProvider.notifier).loadOrders();
    }
  }

  List<Order> _filteredOrders(List<Order> all, int tabIndex) {
    switch (tabIndex) {
      case 0: return all;
      case 1: return all.where((o) =>
          o.status != 'delivered' && o.status != 'cancelled' && o.status != 'completed').toList();
      case 2: return all.where((o) => o.status == 'delivered' || o.status == 'completed').toList();
      case 3: return all.where((o) => o.status == 'cancelled').toList();
      default: return all;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final state = ref.watch(_historyOrdersProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('الطلبات'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'الكل'),
            Tab(text: 'الحالية'),
            Tab(text: 'المكتملة'),
            Tab(text: 'الملغية'),
          ],
        ),
      ),
      body: state.all.isEmpty && state.isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: () => ref.read(_historyOrdersProvider.notifier).loadOrders(refresh: true),
              child: state.all.isEmpty
                  ? _buildEmptyState(theme)
                  : TabBarView(
                      controller: _tabController,
                      children: List.generate(4, (tabIndex) {
                        final filtered = _filteredOrders(state.all, tabIndex);
                        if (filtered.isEmpty) {
                          return _buildEmptyState(theme);
                        }
                        return ListView.builder(
                          controller: tabIndex == 0 ? _scrollController : null,
                          padding: EdgeInsets.symmetric(vertical: 8.h),
                          itemCount: filtered.length + (state.isLoading ? 1 : 0),
                          itemBuilder: (_, i) {
                            if (i == filtered.length) {
                              return const Center(child: Padding(
                                padding: EdgeInsets.all(16),
                                child: CircularProgressIndicator(),
                              ));
                            }
                            final order = filtered[i];
                            return OrderCard(
                              order: order,
                              onTap: () => Navigator.of(context).pushNamed(
                                AppRoutes.customerTrackOrder,
                                arguments: order.id,
                              ),
                            );
                          },
                        );
                      }),
                    ),
            ),
    );
  }

  Widget _buildEmptyState(ThemeData theme) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.receipt_long_outlined, size: 80.sp, color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.5)),
            SizedBox(height: 16.h),
            Text('لا توجد طلبات', style: theme.textTheme.titleLarge),
            SizedBox(height: 8.h),
            Text(
              'لم تقم بأي طلبات بعد',
              style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
            SizedBox(height: 24.h),
            ElevatedButton.icon(
              onPressed: () => Navigator.of(context).pushNamed(AppRoutes.customerCreateOrder),
              icon: const Icon(Icons.add),
              label: const Text('طلب جديد'),
            ),
          ],
        ),
      ),
    );
  }
}
