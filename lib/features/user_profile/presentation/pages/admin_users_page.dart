import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/loading_widget.dart';

class AdminUsersPage extends StatefulWidget {
  const AdminUsersPage({super.key});

  @override
  State<AdminUsersPage> createState() => _AdminUsersPageState();
}

class _AdminUsersPageState extends State<AdminUsersPage> {
  final TextEditingController _searchController = TextEditingController();
  bool _isLoading = false;
  String _selectedStatus = 'all';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onRefresh() {
    setState(() {
      _isLoading = true;
    });
    // TODO: 实现刷新逻辑
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        _isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;
    final labelColor = AppColors.labelColor(brightness);
    final secondaryLabelColor = AppColors.secondaryLabelColor(brightness);
    final fillColor = AppColors.fillColor(brightness);

    return Scaffold(
      appBar: AppBar(
        title: const Text('用户管理'),
        leading: IconButton(
          icon: Icon(
            PhosphorIcons.arrowLeft(),
            color: labelColor,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppConstants.spacingM),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                      color: fillColor,
                      borderRadius: BorderRadius.circular(AppConstants.radiusL),
                    ),
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: '搜索用户',
                        hintStyle: TextStyle(
                          color: secondaryLabelColor,
                          fontSize: AppConstants.fontSizeM,
                        ),
                        prefixIcon: Icon(
                          PhosphorIcons.magnifyingGlass(),
                          color: secondaryLabelColor,
                          size: 20,
                        ),
                        suffixIcon: _searchController.text.isNotEmpty
                            ? IconButton(
                                icon: Icon(
                                  PhosphorIcons.x(),
                                  color: secondaryLabelColor,
                                  size: 18,
                                ),
                                onPressed: () {
                                  _searchController.clear();
                                  setState(() {});
                                },
                              )
                            : null,
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: AppConstants.spacingM,
                          vertical: AppConstants.spacingS,
                        ),
                      ),
                      style: TextStyle(
                        color: labelColor,
                        fontSize: AppConstants.fontSizeM,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: AppConstants.spacingM),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.spacingM,
                  ),
                  height: 40,
                  decoration: BoxDecoration(
                    color: fillColor,
                    borderRadius: BorderRadius.circular(AppConstants.radiusL),
                    border: Border.all(
                      color: AppColors.separatorColor(brightness),
                      width: 0.5,
                    ),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _selectedStatus,
                      icon: Icon(
                        PhosphorIcons.caretDown(),
                        color: secondaryLabelColor,
                        size: 16,
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: 'all',
                          child: Text('全部'),
                        ),
                        DropdownMenuItem(
                          value: 'active',
                          child: Text('正常'),
                        ),
                        DropdownMenuItem(
                          value: 'banned',
                          child: Text('已封禁'),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          _selectedStatus = value ?? 'all';
                        });
                      },
                      style: TextStyle(
                        color: labelColor,
                        fontSize: AppConstants.fontSizeM,
                      ),
                      dropdownColor: fillColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                _onRefresh();
              },
              child: _isLoading
                  ? const LoadingWidget(message: '加载中...')
                  : _buildUserList(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserList(BuildContext context) {
    // TODO: 实现真实的用户列表数据
    final users = _getMockUsers();

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: AppConstants.spacingM),
      itemCount: users.length,
      itemBuilder: (context, index) {
        return _buildUserItem(context, users[index]);
      },
    );
  }

  Widget _buildUserItem(BuildContext context, AdminUser user) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;
    final labelColor = AppColors.labelColor(brightness);
    final secondaryLabelColor = AppColors.secondaryLabelColor(brightness);
    final fillColor = AppColors.fillColor(brightness);

    return Container(
      padding: const EdgeInsets.all(AppConstants.spacingM),
      margin: const EdgeInsets.only(bottom: AppConstants.spacingS),
      decoration: BoxDecoration(
        color: fillColor,
        borderRadius: BorderRadius.circular(AppConstants.radiusM),
        border: Border.all(
          color: user.isBanned
              ? Colors.red.withOpacity(0.3)
              : AppColors.separatorColor(brightness),
          width: user.isBanned ? 1 : 0.5,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppConstants.radiusM),
                          image: user.avatar != null && user.avatar!.isNotEmpty
                              ? DecorationImage(
                                  image: NetworkImage(user.avatar!),
                                  fit: BoxFit.cover,
                                )
                              : null,
                          color: AppColors.separatorColor(brightness),
                        ),
                        child: user.avatar == null || user.avatar!.isEmpty
                            ? Icon(
                                PhosphorIcons.user(),
                                color: secondaryLabelColor,
                                size: 24,
                              )
                            : null,          ),
          const SizedBox(width: AppConstants.spacingM),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      user.nickname,
                      style: TextStyle(
                        color: labelColor,
                        fontSize: AppConstants.fontSizeM,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (user.isVerified) ...[
                      const SizedBox(width: AppConstants.spacingXS),
                      Icon(
                        PhosphorIcons.sealCheck(),
                        color: Colors.blue,
                        size: 14,
                      ),
                    ],
                    if (user.isBanned) ...[
                      const SizedBox(width: AppConstants.spacingXS),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppConstants.spacingXS,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(AppConstants.radiusS),
                        ),
                        child: Text(
                          '已封禁',
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: AppConstants.fontSizeXS,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: AppConstants.spacingXS),
                Text(
                  user.phone,
                  style: TextStyle(
                    color: secondaryLabelColor,
                    fontSize: AppConstants.fontSizeS,
                  ),
                ),
                const SizedBox(height: AppConstants.spacingXS),
                Row(
                  children: [
                    Icon(
                      PhosphorIcons.calendar(),
                      color: secondaryLabelColor,
                      size: 12,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '注册于 ${_formatDate(user.createdAt)}',
                      style: TextStyle(
                        color: secondaryLabelColor,
                        fontSize: AppConstants.fontSizeXS,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(
              user.isBanned
                  ? PhosphorIcons.lockOpen()
                  : PhosphorIcons.lock(),
              color: user.isBanned ? Colors.red : labelColor,
            ),
            onPressed: () {
              _showBanDialog(context, user);
            },
          ),
        ],
      ),
    );
  }

  void _showBanDialog(BuildContext context, AdminUser user) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;
    final labelColor = AppColors.labelColor(brightness);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(user.isBanned ? '解封用户' : '封禁用户'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '用户：${user.nickname}',
              style: TextStyle(
                color: labelColor,
                fontSize: AppConstants.fontSizeM,
              ),
            ),
            const SizedBox(height: AppConstants.spacingM),
            if (!user.isBanned) ...[
              Text(
                '封禁原因',
                style: TextStyle(
                  color: labelColor,
                  fontSize: AppConstants.fontSizeS,
                ),
              ),
              const SizedBox(height: AppConstants.spacingS),
              TextField(
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: '请输入封禁原因',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppConstants.radiusM),
                  ),
                ),
              ),
            ] else ...[
              Text(
                '确定要解封该用户吗？',
                style: TextStyle(
                  color: labelColor,
                  fontSize: AppConstants.fontSizeM,
                ),
              ),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('取消'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              // TODO: 实现封禁/解封逻辑
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(user.isBanned ? '用户已解封' : '用户已封禁'),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: user.isBanned ? Colors.green : Colors.red,
              foregroundColor: Colors.white,
            ),
            child: Text(user.isBanned ? '解封' : '封禁'),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  List<AdminUser> _getMockUsers() {
    return [
      AdminUser(
        id: '1',
        nickname: '时尚达人',
        phone: '138****8888',
        avatar: null,
        isVerified: true,
        isBanned: false,
        createdAt: DateTime.now().subtract(const Duration(days: 365)),
      ),
      AdminUser(
        id: '2',
        nickname: '穿搭博主',
        phone: '139****6666',
        avatar: null,
        isVerified: false,
        isBanned: false,
        createdAt: DateTime.now().subtract(const Duration(days: 180)),
      ),
      AdminUser(
        id: '3',
        nickname: '违规用户',
        phone: '137****9999',
        avatar: null,
        isVerified: false,
        isBanned: true,
        createdAt: DateTime.now().subtract(const Duration(days: 90)),
      ),
      AdminUser(
        id: '4',
        nickname: '新用户',
        phone: '136****5555',
        avatar: null,
        isVerified: false,
        isBanned: false,
        createdAt: DateTime.now().subtract(const Duration(days: 30)),
      ),
    ];
  }
}

class AdminUser {
  final String id;
  final String nickname;
  final String phone;
  final String? avatar;
  final bool isVerified;
  final bool isBanned;
  final DateTime createdAt;

  AdminUser({
    required this.id,
    required this.nickname,
    required this.phone,
    this.avatar,
    required this.isVerified,
    required this.isBanned,
    required this.createdAt,
  });
}