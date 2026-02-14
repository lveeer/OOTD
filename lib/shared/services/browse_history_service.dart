import 'package:hive/hive.dart';
import '../../core/models/post_models.dart';
import '../../core/utils/logger.dart';

/// 浏览历史记录模型
class BrowseHistoryItem {
  final int postId;
  final String? coverImage;
  final String? content;
  final int? likeCount;
  final int? commentCount;
  final DateTime viewedAt;
  final String? authorName;
  final String? authorAvatar;

  BrowseHistoryItem({
    required this.postId,
    this.coverImage,
    this.content,
    this.likeCount,
    this.commentCount,
    required this.viewedAt,
    this.authorName,
    this.authorAvatar,
  });

  Map<String, dynamic> toJson() {
    return {
      'postId': postId,
      'coverImage': coverImage,
      'content': content,
      'likeCount': likeCount,
      'commentCount': commentCount,
      'viewedAt': viewedAt.toIso8601String(),
      'authorName': authorName,
      'authorAvatar': authorAvatar,
    };
  }

  factory BrowseHistoryItem.fromJson(Map<String, dynamic> json) {
    return BrowseHistoryItem(
      postId: json['postId'] as int,
      coverImage: json['coverImage'] as String?,
      content: json['content'] as String?,
      likeCount: json['likeCount'] as int?,
      commentCount: json['commentCount'] as int?,
      viewedAt: DateTime.parse(json['viewedAt'] as String),
      authorName: json['authorName'] as String?,
      authorAvatar: json['authorAvatar'] as String?,
    );
  }

  factory BrowseHistoryItem.fromPost(Post post) {
    return BrowseHistoryItem(
      postId: post.id,
      coverImage: post.images.isNotEmpty ? post.images.first : null,
      content: post.content,
      likeCount: post.like_count,
      commentCount: post.comment_count,
      viewedAt: DateTime.now(),
      authorName: post.author?.nickname,
      authorAvatar: post.author?.avatar,
    );
  }
}

/// 浏览历史服务
class BrowseHistoryService {
  static const String _boxName = 'browse_history';
  static const int _maxHistoryCount = 100;
  
  static BrowseHistoryService? _instance;
  
  BrowseHistoryService._();
  
  /// 获取单例实例
  static BrowseHistoryService get instance {
    _instance ??= BrowseHistoryService._();
    return _instance!;
  }

  Future<Box<Map<dynamic, dynamic>>> _getBox() async {
    if (!Hive.isBoxOpen(_boxName)) {
      return await Hive.openBox<Map<dynamic, dynamic>>(_boxName);
    }
    return Hive.box<Map<dynamic, dynamic>>(_boxName);
  }

  /// 添加浏览记录
  Future<void> addHistory(BrowseHistoryItem item) async {
    try {
      AppLogger.info('开始保存浏览历史: postId=${item.postId}');
      final box = await _getBox();
      AppLogger.info('成功打开 Hive Box: $_boxName');
      // 如果已存在，先删除旧的
      final existingKey = box.keys.firstWhere(
        (key) => box.get(key)?['postId'] == item.postId,
        orElse: () => null,
      );
      if (existingKey != null) {
        await box.delete(existingKey);
        AppLogger.info('删除旧的浏览记录: $existingKey');
      }
      // 添加新记录
      final key = DateTime.now().millisecondsSinceEpoch;
      await box.put(key, item.toJson());
      AppLogger.info('浏览历史保存成功: key=$key, postId=${item.postId}');
      // 清理旧记录
      await _cleanOldHistory(box);
    } catch (e, stackTrace) {
      AppLogger.error('保存浏览历史失败: ${item.postId}', error: e, stackTrace: stackTrace);
    }
  }

  /// 获取浏览历史
  Future<List<BrowseHistoryItem>> getHistory({int limit = 50}) async {
    try {
      AppLogger.info('开始获取浏览历史');
      final box = await _getBox();
      final items = <BrowseHistoryItem>[];
      
      final sortedKeys = box.keys.toList()
        ..sort((a, b) => (b as int).compareTo(a as int));
      
      for (final key in sortedKeys.take(limit)) {
        final data = box.get(key);
        if (data != null) {
          items.add(BrowseHistoryItem.fromJson(Map<String, dynamic>.from(data)));
        }
      }
      
      AppLogger.info('获取浏览历史成功: ${items.length} 条记录');
      return items;
    } catch (e, stackTrace) {
      AppLogger.error('获取浏览历史失败', error: e, stackTrace: stackTrace);
      return [];
    }
  }

  /// 删除单条记录
  Future<void> removeHistory(int postId) async {
    try {
      final box = await _getBox();
      final key = box.keys.firstWhere(
        (key) => box.get(key)?['postId'] == postId,
        orElse: () => null,
      );
      if (key != null) {
        await box.delete(key);
      }
    } catch (e) {
      // 静默处理错误
    }
  }

  /// 清空历史
  Future<void> clearHistory() async {
    try {
      final box = await _getBox();
      await box.clear();
    } catch (e) {
      // 静默处理错误
    }
  }

  /// 清理旧记录
  Future<void> _cleanOldHistory(Box<Map<dynamic, dynamic>> box) async {
    if (box.length > _maxHistoryCount) {
      final sortedKeys = box.keys.toList()
        ..sort((a, b) => (a as int).compareTo(b as int));
      
      final keysToDelete = sortedKeys.take(box.length - _maxHistoryCount);
      for (final key in keysToDelete) {
        await box.delete(key);
      }
    }
  }
}
