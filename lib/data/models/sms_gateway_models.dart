/// Models for SMS Gateway Admin Management
class SenderIdRequest {
  const SenderIdRequest({
    required this.id,
    required this.tenantId,
    required this.senderId,
    required this.businessName,
    required this.purpose,
    required this.contactPhone,
    required this.status,
    required this.createdAt,
    this.userId,
    this.adminNotes,
    this.reviewedBy,
    this.reviewedAt,
  });

  factory SenderIdRequest.fromJson(Map<String, dynamic> json) {
    return SenderIdRequest(
      id: json['id'] as String? ?? '',
      tenantId: json['tenant_id'] as String? ?? '',
      userId: json['user_id'] as String?,
      senderId: json['sender_id'] as String? ?? '',
      businessName: json['business_name'] as String? ?? '',
      purpose: json['purpose'] as String? ?? '',
      contactPhone: json['contact_phone'] as String? ?? '',
      status: json['status'] as String? ?? 'pending',
      adminNotes: json['admin_notes'] as String?,
      reviewedBy: json['reviewed_by'] as String?,
      reviewedAt: json['reviewed_at'] != null
          ? DateTime.tryParse(json['reviewed_at'] as String)
          : null,
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'] as String) ?? DateTime.now()
          : DateTime.now(),
    );
  }

  final String id;
  final String tenantId;
  final String? userId;
  final String senderId;
  final String businessName;
  final String purpose;
  final String contactPhone;
  final String status; // pending, approved, rejected, active
  final String? adminNotes;
  final String? reviewedBy;
  final DateTime? reviewedAt;
  final DateTime createdAt;

  bool get isPending => status.toLowerCase() == 'pending';
  bool get isApproved => status.toLowerCase() == 'approved' || status.toLowerCase() == 'active';
  bool get isRejected => status.toLowerCase() == 'rejected';
}

class SmsPayment {
  const SmsPayment({
    required this.id,
    required this.transactionId,
    required this.amount,
    required this.currency,
    required this.phoneNumber,
    required this.planName,
    required this.status,
    required this.provider,
    required this.createdAt,
    this.userId,
    this.tenantId,
    this.metadata = const {},
  });

  factory SmsPayment.fromJson(Map<String, dynamic> json) {
    return SmsPayment(
      id: json['id'] as String? ?? '',
      transactionId: json['transaction_id'] as String? ?? '',
      userId: json['user_id'] as String?,
      tenantId: json['tenant_id'] as String?,
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      currency: json['currency'] as String? ?? 'TZS',
      phoneNumber: json['phone_number'] as String? ?? '',
      planName: json['plan_name'] as String? ?? '',
      status: json['status'] as String? ?? 'pending',
      provider: json['provider'] as String? ?? 'palmpesa',
      metadata: json['metadata'] as Map<String, dynamic>? ?? const {},
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'] as String) ?? DateTime.now()
          : DateTime.now(),
    );
  }

  final String id;
  final String transactionId;
  final String? userId;
  final String? tenantId;
  final double amount;
  final String currency;
  final String phoneNumber;
  final String planName;
  final String status; // pending, completed, failed
  final String provider;
  final Map<String, dynamic> metadata;
  final DateTime createdAt;

  bool get isCompleted => status.toLowerCase() == 'completed';
  bool get isCredited => metadata['credited'] == true;
}

class SmsTenantQuota {
  const SmsTenantQuota({
    required this.tenantId,
    required this.monthlyQuota,
    required this.dailyQuota,
    required this.planType,
    required this.defaultChannel,
    required this.enableBulkSms,
    this.tenantName,
    this.updatedAt,
  });

  factory SmsTenantQuota.fromJson(Map<String, dynamic> json, {String? tenantName}) {
    return SmsTenantQuota(
      tenantId: json['tenant_id'] as String? ?? '',
      tenantName: tenantName ?? json['tenant_name'] as String?,
      monthlyQuota: json['monthly_sms_quota'] as int? ?? 1000,
      dailyQuota: json['daily_sms_quota'] as int? ?? 100,
      planType: json['plan_type'] as String? ?? 'basic',
      defaultChannel: json['default_sms_channel'] as String? ?? 'swalaSMS',
      enableBulkSms: json['enable_bulk_sms'] as bool? ?? true,
      updatedAt: json['updated_at'] != null
          ? DateTime.tryParse(json['updated_at'] as String)
          : null,
    );
  }

  final String tenantId;
  final String? tenantName;
  final int monthlyQuota;
  final int dailyQuota;
  final String planType;
  final String defaultChannel;
  final bool enableBulkSms;
  final DateTime? updatedAt;
}
