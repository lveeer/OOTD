// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wallet_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Wallet _$WalletFromJson(Map<String, dynamic> json) => Wallet(
      id: (json['id'] as num).toInt(),
      user_id: json['user_id'] as String,
      balance: (json['balance'] as num).toDouble(),
      total_commission: (json['total_commission'] as num).toDouble(),
      withdrawn_amount: (json['withdrawn_amount'] as num).toDouble(),
      frozen_amount: (json['frozen_amount'] as num).toDouble(),
      available_balance: (json['available_balance'] as num).toDouble(),
      created_at: json['created_at'] as String,
      updated_at: json['updated_at'] as String,
    );

Map<String, dynamic> _$WalletToJson(Wallet instance) => <String, dynamic>{
      'id': instance.id,
      'user_id': instance.user_id,
      'balance': instance.balance,
      'total_commission': instance.total_commission,
      'withdrawn_amount': instance.withdrawn_amount,
      'frozen_amount': instance.frozen_amount,
      'available_balance': instance.available_balance,
      'created_at': instance.created_at,
      'updated_at': instance.updated_at,
    };

CommissionRecord _$CommissionRecordFromJson(Map<String, dynamic> json) =>
    CommissionRecord(
      id: json['id'] as String,
      user_id: json['user_id'] as String,
      order_id: json['order_id'] as String,
      product_id: json['product_id'] as String,
      amount: (json['amount'] as num).toDouble(),
      rate: (json['rate'] as num).toDouble(),
      status: json['status'] as String,
      settled_at: json['settled_at'] as String?,
      created_at: json['created_at'] as String,
    );

Map<String, dynamic> _$CommissionRecordToJson(CommissionRecord instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.user_id,
      'order_id': instance.order_id,
      'product_id': instance.product_id,
      'amount': instance.amount,
      'rate': instance.rate,
      'status': instance.status,
      'settled_at': instance.settled_at,
      'created_at': instance.created_at,
    };

WithdrawRequest _$WithdrawRequestFromJson(Map<String, dynamic> json) =>
    WithdrawRequest(
      amount: (json['amount'] as num).toDouble(),
      account_type: json['account_type'] as String,
      account: json['account'] as String,
      account_name: json['account_name'] as String?,
      remark: json['remark'] as String?,
    );

Map<String, dynamic> _$WithdrawRequestToJson(WithdrawRequest instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'account_type': instance.account_type,
      'account': instance.account,
      'account_name': instance.account_name,
      'remark': instance.remark,
    };

WithdrawalRecord _$WithdrawalRecordFromJson(Map<String, dynamic> json) =>
    WithdrawalRecord(
      id: json['id'] as String,
      user_id: json['user_id'] as String,
      amount: (json['amount'] as num).toDouble(),
      account_type: json['account_type'] as String,
      account: json['account'] as String,
      account_name: json['account_name'] as String?,
      status: json['status'] as String,
      remark: json['remark'] as String?,
      processed_at: json['processed_at'] as String?,
      created_at: json['created_at'] as String,
      updated_at: json['updated_at'] as String,
    );

Map<String, dynamic> _$WithdrawalRecordToJson(WithdrawalRecord instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.user_id,
      'amount': instance.amount,
      'account_type': instance.account_type,
      'account': instance.account,
      'account_name': instance.account_name,
      'status': instance.status,
      'remark': instance.remark,
      'processed_at': instance.processed_at,
      'created_at': instance.created_at,
      'updated_at': instance.updated_at,
    };
