import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:techwareafricaadimn/data/models/sms_gateway_models.dart';
import 'package:techwareafricaadimn/data/repositories/sms_gateway_admin_repository.dart';

/// SMS Gateway admin repository provider
final smsGatewayAdminRepositoryProvider = Provider<SmsGatewayAdminRepository>((ref) {
  return SmsGatewayAdminRepository();
});

/// Sender ID status filter provider
final senderIdStatusFilterProvider = StateProvider<String>((ref) => 'all');

/// Sender ID requests list provider
final senderIdRequestsProvider = FutureProvider<List<SenderIdRequest>>((ref) async {
  final repository = ref.watch(smsGatewayAdminRepositoryProvider);
  final filter = ref.watch(senderIdStatusFilterProvider);
  return repository.getSenderIdRequests(statusFilter: filter);
});

/// Pending sender ID requests count provider (for badges)
final pendingSenderIdCountProvider = FutureProvider<int>((ref) async {
  final repository = ref.watch(smsGatewayAdminRepositoryProvider);
  final all = await repository.getSenderIdRequests(statusFilter: 'pending');
  return all.length;
});

/// SMS Payments provider
final smsPaymentsProvider = FutureProvider<List<SmsPayment>>((ref) async {
  final repository = ref.watch(smsGatewayAdminRepositoryProvider);
  return repository.getPayments();
});

/// SMS Tenant Quotas provider
final smsTenantQuotasProvider = FutureProvider<List<SmsTenantQuota>>((ref) async {
  final repository = ref.watch(smsGatewayAdminRepositoryProvider);
  return repository.getClientQuotas();
});
