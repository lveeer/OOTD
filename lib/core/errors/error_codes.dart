/// 业务错误码定义
/// 参考API文档: https://api.jinrichuanda.com
class ErrorCodes {
  // 成功
  static const int success = 0;

  // 通用错误码
  static const int badRequest = 400;
  static const int unauthorized = 401;
  static const int forbidden = 403;
  static const int notFound = 404;
  static const int tooManyRequests = 429;
  static const int internalServerError = 500;

  // 认证相关 (1001-1008)
  static const int phoneFormatError = 1001;
  static const int smsCodeError = 1002;
  static const int smsCodeExpired = 1003;
  static const int smsCodeTooFrequent = 1004;
  static const int userAlreadyExists = 1005;
  static const int userNotFound = 1006;
  static const int tokenInvalid = 1007;
  static const int tokenExpired = 1008;

  // 帖子相关 (2001-2007)
  static const int postNotFound = 2001;
  static const int postNoPermission = 2002;
  static const int postDeleted = 2003;
  static const int postAlreadyLiked = 2004;
  static const int postNotLiked = 2005;
  static const int postAlreadyCollected = 2006;
  static const int postNotCollected = 2007;

  // 商品相关 (3001-3003)
  static const int productNotFound = 3001;
  static const int productParseFailed = 3002;
  static const int productPlatformNotSupported = 3003;

  // 钱包相关 (4001-4004)
  static const int insufficientBalance = 4001;
  static const int withdrawAmountExceedsBalance = 4002;
  static const int withdrawAmountTooSmall = 4003;
  static const int accountInfoError = 4004;

  // 草稿相关 (5001-5002)
  static const int draftNotFound = 5001;
  static const int draftNoPermission = 5002;

  // 上传相关 (6001-6004)
  static const int uploadFailed = 6001;
  static const int fileSizeExceedsLimit = 6002;
  static const int unsupportedFileFormat = 6003;
  static const int batchUploadLimitExceeded = 6004;
}

/// 错误码对应的用户友好消息
class ErrorMessages {
  static String getMessage(int code, {String? defaultData}) {
    switch (code) {
      // 通用错误
      case ErrorCodes.badRequest:
        return '请求参数错误';
      case ErrorCodes.unauthorized:
        return '未授权，请重新登录';
      case ErrorCodes.forbidden:
        return '无权限访问';
      case ErrorCodes.notFound:
        return '资源不存在';
      case ErrorCodes.tooManyRequests:
        return '请求过于频繁，请稍后重试';
      case ErrorCodes.internalServerError:
        return '服务器内部错误，请稍后重试';

      // 认证相关
      case ErrorCodes.phoneFormatError:
        return '手机号格式错误，请输入11位数字';
      case ErrorCodes.smsCodeError:
        return '验证码错误，请重新输入';
      case ErrorCodes.smsCodeExpired:
        return '验证码已过期，请重新获取';
      case ErrorCodes.smsCodeTooFrequent:
        return '验证码发送过于频繁，请稍后再试';
      case ErrorCodes.userAlreadyExists:
        return '用户已存在，请直接登录';
      case ErrorCodes.userNotFound:
        return '用户不存在，请检查手机号';
      case ErrorCodes.tokenInvalid:
        return '登录已失效，请重新登录';
      case ErrorCodes.tokenExpired:
        return '登录已过期，请重新登录';

      // 帖子相关
      case ErrorCodes.postNotFound:
        return '帖子不存在或已删除';
      case ErrorCodes.postNoPermission:
        return '无权操作该帖子';
      case ErrorCodes.postDeleted:
        return '帖子已被删除';
      case ErrorCodes.postAlreadyLiked:
        return '已经点赞过了';
      case ErrorCodes.postNotLiked:
        return '尚未点赞';
      case ErrorCodes.postAlreadyCollected:
        return '已经收藏过了';
      case ErrorCodes.postNotCollected:
        return '尚未收藏';

      // 商品相关
      case ErrorCodes.productNotFound:
        return '商品不存在';
      case ErrorCodes.productParseFailed:
        return '商品链接解析失败，请检查链接是否正确';
      case ErrorCodes.productPlatformNotSupported:
        return '暂不支持该平台，目前仅支持淘宝和京东';

      // 钱包相关
      case ErrorCodes.insufficientBalance:
        return '余额不足';
      case ErrorCodes.withdrawAmountExceedsBalance:
        return '提现金额超过可用余额';
      case ErrorCodes.withdrawAmountTooSmall:
        return '提现金额过小';
      case ErrorCodes.accountInfoError:
        return '提现账户信息错误，请检查后重试';

      // 草稿相关
      case ErrorCodes.draftNotFound:
        return '草稿不存在';
      case ErrorCodes.draftNoPermission:
        return '无权操作该草稿';

      // 上传相关
      case ErrorCodes.uploadFailed:
        return '文件上传失败，请重试';
      case ErrorCodes.fileSizeExceedsLimit:
        return '文件大小超过限制，请压缩后重试';
      case ErrorCodes.unsupportedFileFormat:
        return '不支持的文件格式';
      case ErrorCodes.batchUploadLimitExceeded:
        return '批量上传数量超过限制，最多一次上传10个文件';

      default:
        return defaultData ?? '未知错误，请稍后重试';
    }
  }
}

/// 错误码类型枚举
enum ErrorType {
  // 通用错误
  generic,
  // 认证相关
  auth,
  // 帖子相关
  post,
  // 商品相关
  product,
  // 钱包相关
  wallet,
  // 草稿相关
  draft,
  // 上传相关
  upload,
}

/// 获取错误码类型
ErrorType getErrorType(int code) {
  if (code >= 1001 && code <= 1008) {
    return ErrorType.auth;
  } else if (code >= 2001 && code <= 2007) {
    return ErrorType.post;
  } else if (code >= 3001 && code <= 3003) {
    return ErrorType.product;
  } else if (code >= 4001 && code <= 4004) {
    return ErrorType.wallet;
  } else if (code >= 5001 && code <= 5002) {
    return ErrorType.draft;
  } else if (code >= 6001 && code <= 6004) {
    return ErrorType.upload;
  } else {
    return ErrorType.generic;
  }
}

/// 是否需要重新登录的错误码
bool shouldReLogin(int code) {
  return code == ErrorCodes.unauthorized ||
      code == ErrorCodes.tokenInvalid ||
      code == ErrorCodes.tokenExpired;
}

/// 是否需要重试的错误码
bool shouldRetry(int code) {
  return code == ErrorCodes.tooManyRequests ||
      code == ErrorCodes.internalServerError ||
      code == ErrorCodes.smsCodeTooFrequent;
}
