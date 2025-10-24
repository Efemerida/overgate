import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:overgate/static/app_colors.dart';
import 'package:overgate/static/text_styles.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Заголовок
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Настройки', style: TextStyles.black_36_600),
                ],
              ),
              const SizedBox(height: 20),

              // Блок уведомлений
              _buildSettingsCard(
                context,
                title: 'Уведомления',
                icon: Icons.notifications_outlined,
                onTap: () {},
              ),
              const SizedBox(height: 10),

              // Блок "Помощь"
              _buildSettingsCard(
                context,
                title: 'Помощь',
                icon: Icons.help_outline,
                onTap: () {},
              ),
              const SizedBox(height: 10),

              // Блок "О приложении"
              _buildSettingsCard(
                context,
                title: 'О приложении',
                icon: Icons.info_outline,
                onTap: () {},
              ),
              const SizedBox(height: 30),

              // Кнопка "Выйти"
              _buildLogoutButton(context),
            ],
          ),
    );
  }

  /// Карточка для пункта меню
  Widget _buildSettingsCard(BuildContext context,
      {required String title, required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.indigoAccent, size: 28),
            const SizedBox(width: 15),
            Expanded(
              child: Text(title, style: TextStyles.black_18_500),
            ),
            const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 18),
          ],
        ),
      ),
    );
  }

  /// Кнопка "Выйти"
  Widget _buildLogoutButton(BuildContext context) {
    return Container(
      width: double.infinity,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.indigoAccent,
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          elevation: 5,
        ),
        onPressed: () {
          // например, очистка токена или выход
          context.go('/login'); // пример перехода на экран входа
        },
        icon: const Icon(Icons.logout, color: Colors.white),
        label: Text('Выйти', style: TextStyles.white_18_600),
      ),
    );
  }
}
