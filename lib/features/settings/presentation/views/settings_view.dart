import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:otlob/features/settings/presentation/cubit/theme_cubit.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Header ──────────────────────────────────────────────
              Text(
                'Settings',
                style: TextStyle(
                  fontSize: 28.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                'Customize your app experience',
                style: TextStyle(
                  fontSize: 14.sp,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                ),
              ),
              SizedBox(height: 28.h),

              // ── Appearance Section ───────────────────────────────────
              _SectionLabel(label: 'Appearance'),
              SizedBox(height: 12.h),
              _SettingsCard(
                children: [
                  BlocBuilder<ThemeCubit, ThemeState>(
                    builder: (context, state) {
                      final cubit = context.read<ThemeCubit>();
                      return _SettingsToggleRow(
                        icon: Icons.dark_mode_rounded,
                        iconBgColor: const Color(0xFF3D3D7A),
                        title: 'Dark Mode',
                        subtitle: cubit.isDark ? 'On' : 'Off',
                        value: cubit.isDark,
                        onChanged: (_) => cubit.toggleTheme(),
                      );
                    },
                  ),
                ],
              ),

              SizedBox(height: 24.h),

              // ── Notifications Section ────────────────────────────────
              _SectionLabel(label: 'Notifications'),
              SizedBox(height: 12.h),
              _SettingsCard(
                children: [
                  _SettingsToggleRow(
                    icon: Icons.notifications_active_rounded,
                    iconBgColor: const Color(0xffD61355),
                    title: 'Push Notifications',
                    subtitle: 'Order updates & promotions',
                    value: true,
                    onChanged: (_) {},
                  ),
                  _Divider(),
                  _SettingsToggleRow(
                    icon: Icons.email_rounded,
                    iconBgColor: const Color(0xFF1565C0),
                    title: 'Email Alerts',
                    subtitle: 'Receive weekly deals',
                    value: false,
                    onChanged: (_) {},
                  ),
                ],
              ),

              SizedBox(height: 24.h),

              // ── Account Section ──────────────────────────────────────
              _SectionLabel(label: 'Account'),
              SizedBox(height: 12.h),
              _SettingsCard(
                children: [
                  _SettingsNavRow(
                    icon: Icons.lock_rounded,
                    iconBgColor: const Color(0xFF2E7D32),
                    title: 'Change Password',
                    onTap: () {},
                  ),
                  _Divider(),
                  _SettingsNavRow(
                    icon: Icons.language_rounded,
                    iconBgColor: const Color(0xFF6A1B9A),
                    title: 'Language',
                    trailing: 'English',
                    onTap: () {},
                  ),
                  _Divider(),
                  _SettingsNavRow(
                    icon: Icons.info_outline_rounded,
                    iconBgColor: const Color(0xFF00838F),
                    title: 'About',
                    onTap: () {},
                  ),
                ],
              ),

              SizedBox(height: 24.h),

              // ── Danger Zone ──────────────────────────────────────────
              _SettingsCard(
                children: [
                  _SettingsNavRow(
                    icon: Icons.logout_rounded,
                    iconBgColor: const Color(0xffD61355),
                    title: 'Log Out',
                    titleColor: const Color(0xffD61355),
                    onTap: () {},
                  ),
                ],
              ),

              SizedBox(height: 100.h), // nav bar padding
            ],
          ),
        ),
      ),
    );
  }
}

// ── Reusable Widgets ─────────────────────────────────────────────────────────

class _SectionLabel extends StatelessWidget {
  final String label;
  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label.toUpperCase(),
      style: TextStyle(
        fontSize: 11.sp,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.4,
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.45),
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  final List<Widget> children;
  const _SettingsCard({required this.children});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(children: children),
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 58.w),
      child: const Divider(height: 1, thickness: 0.5),
    );
  }
}

class _IconBadge extends StatelessWidget {
  final IconData icon;
  final Color color;
  const _IconBadge({required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36.w,
      height: 36.w,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Icon(icon, color: Colors.white, size: 18.r),
    );
  }
}

class _SettingsToggleRow extends StatelessWidget {
  final IconData icon;
  final Color iconBgColor;
  final String title;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SettingsToggleRow({
    required this.icon,
    required this.iconBgColor,
    required this.title,
    this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      child: Row(
        children: [
          _IconBadge(icon: icon, color: iconBgColor),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                        fontSize: 15.sp, fontWeight: FontWeight.w600)),
                if (subtitle != null)
                  Text(subtitle!,
                      style: TextStyle(
                          fontSize: 12.sp,
                          color: Theme.of(context)
                              .colorScheme
                              .onSurface
                              .withValues(alpha: 0.5))),
              ],
            ),
          ),
          Switch.adaptive(
            value: value,
            onChanged: onChanged,
          activeTrackColor: const Color(0xffD61355),
          ),
        ],
      ),
    );
  }
}

class _SettingsNavRow extends StatelessWidget {
  final IconData icon;
  final Color iconBgColor;
  final String title;
  final String? trailing;
  final Color? titleColor;
  final VoidCallback onTap;

  const _SettingsNavRow({
    required this.icon,
    required this.iconBgColor,
    required this.title,
    this.trailing,
    this.titleColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
        child: Row(
          children: [
            _IconBadge(icon: icon, color: iconBgColor),
            SizedBox(width: 14.w),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                  color: titleColor,
                ),
              ),
            ),
            if (trailing != null)
              Text(trailing!,
                  style: TextStyle(
                      fontSize: 13.sp,
                      color: Theme.of(context)
                          .colorScheme
                          .onSurface
                          .withValues(alpha: 0.45))),
            SizedBox(width: 6.w),
            Icon(
              Icons.chevron_right_rounded,
              size: 20.r,
              color: Theme.of(context)
                  .colorScheme
                  .onSurface
                  .withValues(alpha: 0.3),
            ),
          ],
        ),
      ),
    );
  }
}
