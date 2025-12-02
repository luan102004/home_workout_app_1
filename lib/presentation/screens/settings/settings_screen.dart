import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/theme_provider.dart';
import '../../providers/language_provider.dart';
import '../../providers/auth_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cài Đặt'),
      ),
      body: ListView(
        children: [
          const SizedBox(height: 16),

          // Appearance Section
          _buildSectionHeader('Giao diện'),
          Consumer<ThemeProvider>(
            builder: (context, themeProvider, child) {
              return SwitchListTile(
                title: const Text('Chế độ tối'),
                subtitle: const Text('Bật/tắt giao diện tối'),
                secondary: Icon(
                  themeProvider.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                ),
                value: themeProvider.isDarkMode,
                onChanged: (value) {
                  themeProvider.toggleTheme();
                },
              );
            },
          ),

          // Language
          Consumer<LanguageProvider>(
            builder: (context, languageProvider, child) {
              return ListTile(
                leading: const Icon(Icons.language),
                title: const Text('Ngôn ngữ'),
                subtitle: Text(languageProvider.currentLanguageName),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () => _showLanguageDialog(context, languageProvider),
              );
            },
          ),

          const Divider(),

          // Notifications Section
          _buildSectionHeader('Thông báo'),
          SwitchListTile(
            title: const Text('Nhắc nhở luyện tập'),
            subtitle: const Text('Nhận thông báo nhắc nhở'),
            secondary: const Icon(Icons.notifications),
            value: true,
            onChanged: (value) {
              // TODO: Implement notification settings
            },
          ),
          ListTile(
            leading: const Icon(Icons.schedule),
            title: const Text('Thời gian nhắc nhở'),
            subtitle: const Text('8:00 AM hàng ngày'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // TODO: Show time picker
            },
          ),

          const Divider(),

          // Account Section
          _buildSectionHeader('Tài khoản'),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Chỉnh sửa hồ sơ'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // Navigate to edit profile
            },
          ),
          ListTile(
            leading: const Icon(Icons.lock),
            title: const Text('Đổi mật khẩu'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // Navigate to change password
            },
          ),
          ListTile(
            leading: const Icon(Icons.privacy_tip),
            title: const Text('Quyền riêng tư'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // Navigate to privacy settings
            },
          ),

          const Divider(),

          // Data Section
          _buildSectionHeader('Dữ liệu'),
          ListTile(
            leading: const Icon(Icons.backup),
            title: const Text('Sao lưu dữ liệu'),
            subtitle: const Text('Lần cuối: Hôm nay'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              _showBackupDialog(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.download),
            title: const Text('Xuất dữ liệu'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // Export data
            },
          ),
          ListTile(
            leading: const Icon(Icons.delete_forever, color: Colors.red),
            title: const Text(
              'Xóa tất cả dữ liệu',
              style: TextStyle(color: Colors.red),
            ),
            onTap: () {
              _showDeleteDataDialog(context);
            },
          ),

          const Divider(),

          // About Section
          _buildSectionHeader('Về ứng dụng'),
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('Về chúng tôi'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              _showAboutDialog(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.star),
            title: const Text('Đánh giá ứng dụng'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // Open app store
            },
          ),
          ListTile(
            leading: const Icon(Icons.share),
            title: const Text('Chia sẻ ứng dụng'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // Share app
            },
          ),
          ListTile(
            leading: const Icon(Icons.help),
            title: const Text('Trợ giúp & Hỗ trợ'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // Navigate to help
            },
          ),
          ListTile(
            leading: const Icon(Icons.description),
            title: const Text('Điều khoản sử dụng'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // Show terms
            },
          ),
          ListTile(
            leading: const Icon(Icons.policy),
            title: const Text('Chính sách bảo mật'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // Show privacy policy
            },
          ),

          const SizedBox(height: 16),

          // Version
          Center(
            child: Text(
              'Phiên bản 1.0.0',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
            ),
          ),

          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.blue.shade700,
        ),
      ),
    );
  }

  void _showLanguageDialog(BuildContext context, LanguageProvider provider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Chọn ngôn ngữ'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: const Text('Tiếng Việt'),
              value: 'vi',
              groupValue: provider.locale.languageCode,
              onChanged: (value) {
                if (value != null) {
                  provider.changeLanguage(value);
                  Navigator.pop(context);
                }
              },
            ),
            RadioListTile<String>(
              title: const Text('English'),
              value: 'en',
              groupValue: provider.locale.languageCode,
              onChanged: (value) {
                if (value != null) {
                  provider.changeLanguage(value);
                  Navigator.pop(context);
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showBackupDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sao lưu dữ liệu'),
        content: const Text(
          'Dữ liệu của bạn sẽ được sao lưu lên Firebase Cloud. Tiếp tục?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Hủy'),
          ),
          ElevatedButton(
            onPressed: () {
              // Perform backup
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Đang sao lưu dữ liệu...')),
              );
            },
            child: const Text('Sao lưu'),
          ),
        ],
      ),
    );
  }

  void _showDeleteDataDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Xóa tất cả dữ liệu?'),
        content: const Text(
          'Hành động này sẽ xóa toàn bộ dữ liệu của bạn và không thể hoàn tác. Bạn có chắc chắn?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Hủy'),
          ),
          ElevatedButton(
            onPressed: () {
              // Delete all data
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Đã xóa tất cả dữ liệu'),
                  backgroundColor: Colors.red,
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Xóa'),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'Home Workout',
      applicationVersion: '1.0.0',
      applicationIcon: const Icon(Icons.fitness_center, size: 48),
      children: [
        const Text(
          'Ứng dụng luyện tập tại nhà với đầy đủ tính năng theo dõi tiến độ, '
          'kế hoạch ăn uống và nhiều hơn nữa.',
        ),
      ],
    );
  }
}
