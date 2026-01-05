import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:techwareafricaadimn/data/models/analytics_model.dart';
import 'package:techwareafricaadimn/data/repositories/analytics_repository.dart';

/// Analytics repository provider
final analyticsRepositoryProvider = Provider<AnalyticsRepository>((ref) {
  return AnalyticsRepository();
});

/// Analytics period provider
final analyticsPeriodProvider = StateProvider<AnalyticsPeriod>((ref) {
  return AnalyticsPeriod.month;
});

/// Analytics date range provider
final analyticsDateRangeProvider = StateProvider<DateTimeRange>((ref) {
  final now = DateTime.now();
  return DateTimeRange(
    start: DateTime(now.year, now.month - 6, 1), // Last 6 months
    end: now,
  );
});

/// Date time range class
class DateTimeRange {
  final DateTime start;
  final DateTime end;

  const DateTimeRange({required this.start, required this.end});
}

/// Growth analytics provider
final growthAnalyticsProvider = FutureProvider<GrowthAnalytics>((ref) async {
  final repository = ref.watch(analyticsRepositoryProvider);
  final period = ref.watch(analyticsPeriodProvider);
  final dateRange = ref.watch(analyticsDateRangeProvider);

  return repository.getGrowthAnalytics(
    fromDate: dateRange.start,
    toDate: dateRange.end,
    period: period,
  );
});

/// Usage analytics provider
final usageAnalyticsProvider = FutureProvider<UsageAnalytics>((ref) async {
  final repository = ref.watch(analyticsRepositoryProvider);
  final period = ref.watch(analyticsPeriodProvider);
  final dateRange = ref.watch(analyticsDateRangeProvider);

  return repository.getUsageAnalytics(
    fromDate: dateRange.start,
    toDate: dateRange.end,
    period: period,
  );
});

/// Revenue analytics provider
final revenueAnalyticsProvider = FutureProvider<RevenueAnalytics>((ref) async {
  final repository = ref.watch(analyticsRepositoryProvider);
  final period = ref.watch(analyticsPeriodProvider);
  final dateRange = ref.watch(analyticsDateRangeProvider);

  return repository.getRevenueAnalytics(
    fromDate: dateRange.start,
    toDate: dateRange.end,
    period: period,
  );
});

/// Product usage stats provider
final productUsageStatsProvider = FutureProvider<List<ProductUsageStats>>((
  ref,
) async {
  final repository = ref.watch(analyticsRepositoryProvider);
  final dateRange = ref.watch(analyticsDateRangeProvider);

  return repository.getProductUsageStats(
    fromDate: dateRange.start,
    toDate: dateRange.end,
  );
});

/// Complete analytics summary provider
final analyticsSummaryProvider = FutureProvider<AnalyticsSummary>((ref) async {
  final repository = ref.watch(analyticsRepositoryProvider);
  final period = ref.watch(analyticsPeriodProvider);
  final dateRange = ref.watch(analyticsDateRangeProvider);

  return repository.getAnalyticsSummary(
    fromDate: dateRange.start,
    toDate: dateRange.end,
    period: period,
  );
});

/// Analytics notifier for managing analytics state
class AnalyticsNotifier extends StateNotifier<AsyncValue<AnalyticsSummary>> {
  final AnalyticsRepository _repository;
  final Ref _ref;

  AnalyticsNotifier(this._repository, this._ref)
    : super(const AsyncValue.loading()) {
    loadAnalytics();
  }

  Future<void> loadAnalytics() async {
    state = const AsyncValue.loading();
    try {
      final period = _ref.read(analyticsPeriodProvider);
      final dateRange = _ref.read(analyticsDateRangeProvider);

      final summary = await _repository.getAnalyticsSummary(
        fromDate: dateRange.start,
        toDate: dateRange.end,
        period: period,
      );
      state = AsyncValue.data(summary);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> refresh() async {
    await loadAnalytics();
  }

  void setPeriod(AnalyticsPeriod period) {
    _ref.read(analyticsPeriodProvider.notifier).state = period;
    loadAnalytics();
  }

  void setDateRange(DateTime start, DateTime end) {
    _ref.read(analyticsDateRangeProvider.notifier).state = DateTimeRange(
      start: start,
      end: end,
    );
    loadAnalytics();
  }
}

/// Analytics notifier provider
final analyticsNotifierProvider =
    StateNotifierProvider<AnalyticsNotifier, AsyncValue<AnalyticsSummary>>((
      ref,
    ) {
      final repository = ref.watch(analyticsRepositoryProvider);
      return AnalyticsNotifier(repository, ref);
    });
