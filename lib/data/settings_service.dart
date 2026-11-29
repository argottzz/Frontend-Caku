import '../core/network/api_client.dart';

class PaymentSettings {
  const PaymentSettings({
    required this.bankName,
    required this.accountNumber,
    required this.accountHolder,
  });

  final String bankName;
  final String accountNumber;
  final String accountHolder;

  bool get isComplete =>
      bankName.isNotEmpty && accountNumber.isNotEmpty && accountHolder.isNotEmpty;

  factory PaymentSettings.fromJson(Map<String, dynamic> json) {
    return PaymentSettings(
      bankName: '${json['bank_name'] ?? ''}'.trim(),
      accountNumber: '${json['bank_account_number'] ?? ''}'.trim(),
      accountHolder: '${json['bank_account_holder'] ?? ''}'.trim(),
    );
  }
}

class SettingsService {
  SettingsService(this._client);

  final ApiClient _client;

  Future<PaymentSettings> payment() async {
    final response = await _client.get('/settings/payment', auth: false);
    return PaymentSettings.fromJson(response.dataMap);
  }
}
