import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ProfileView();
  }
}

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Subtle Background Stars/Dots
        ...List.generate(15, (index) {
          final top = (index * 150) % 800.0;
          final left = (index * 70) % 400.0;
          return Positioned(
            top: top,
            left: left,
            child: Container(
              width: 2,
              height: 2,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                shape: BoxShape.circle,
              ),
            ),
          );
        }),
        SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _StaggeredEntry(
                index: 0,
                child: const Text(
                  'Profile',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 32),
              // Free Plan Card
              _StaggeredEntry(
                index: 1,
                child: _buildProfileCard(
                  context,
                  icon: Icons.workspace_premium,
                  iconBgColor: const Color(0xFF7CB342),
                  title: 'Free Plan',
                  subtitle: 'Unlock premium features',
                  buttonText: 'Upgrade to Premium',
                  onTap: () {},
                  isPremium: true,
                ),
              ),
              const SizedBox(height: 24),
              // Sign In Card
              _StaggeredEntry(
                index: 2,
                child: _buildProfileCard(
                  context,
                  icon: Icons.person_outline,
                  iconBgColor: const Color(0xFF2E3B52),
                  title: 'Not Signed In',
                  subtitle: 'Sign in to sync your wellness journey',
                  buttonText: 'Sign In',
                  onTap: () {},
                ),
              ),
              const SizedBox(height: 32),

              // Achievements Section
              _StaggeredEntry(
                index: 3,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: const [
                        Icon(
                          Icons.bookmark_border,
                          color: Color(0xFF9CCC65),
                          size: 28,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Achievements',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      '3/4',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.5),
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              _StaggeredEntry(
                index: 4,
                child: SizedBox(
                  height: 140,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _buildAchievementCard(
                        '7 Day Streak',
                        Icons.emoji_events_outlined,
                        [const Color(0xFFFFB300), const Color(0xFFFF8F00)],
                      ),
                      const SizedBox(width: 12),
                      _buildAchievementCard(
                        'Self Care',
                        Icons.favorite_border,
                        [const Color(0xFFEC407A), const Color(0xFFD81B60)],
                      ),
                      const SizedBox(width: 12),
                      _buildAchievementCard(
                        'Music Lover',
                        Icons.music_note_outlined,
                        [const Color(0xFF7E57C2), const Color(0xFF5E35B1)],
                      ),
                      const SizedBox(width: 12),
                      _buildAchievementCard(
                        'Focused Mind',
                        Icons.center_focus_weak_outlined,
                        [const Color(0xFF37474F), const Color(0xFF263238)],
                        isLocked: true,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // Account Section
              _StaggeredEntry(
                index: 5,
                child: const Text(
                  'Account',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _StaggeredEntry(
                index: 6,
                child: _buildAccountItem('Edit Profile', Icons.person_outline, [
                  const Color(0xFF03A9F4),
                  const Color(0xFF0288D1),
                ]),
              ),
              const SizedBox(height: 12),
              _StaggeredEntry(
                index: 7,
                child: _buildAccountItem('Email Settings', Icons.mail_outline, [
                  const Color(0xFFEC407A),
                  const Color(0xFFD81B60),
                ]),
              ),
              const SizedBox(height: 12),
              _StaggeredEntry(
                index: 8,
                child: _buildAccountItem(
                  'Notifications',
                  Icons.notifications_none_outlined,
                  [const Color(0xFFFF7043), const Color(0xFFF4511E)],
                ),
              ),

              const SizedBox(height: 32),

              // Preferences Section
              _StaggeredEntry(
                index: 9,
                child: const Text(
                  'Preferences',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _StaggeredEntry(
                index: 10,
                child: _buildAccountItem(
                  'Privacy & Data',
                  Icons.security_outlined,
                  [const Color(0xFF00BFA5), const Color(0xFF00796B)],
                ),
              ),
              const SizedBox(height: 12),
              _StaggeredEntry(
                index: 11,
                child: _buildAccountItem(
                  'Subscription',
                  Icons.credit_card_outlined,
                  [const Color(0xFFFFB300), const Color(0xFFF57C00)],
                ),
              ),
              const SizedBox(height: 12),
              _StaggeredEntry(
                index: 12,
                child: _buildAccountItem(
                  'App Settings',
                  Icons.settings_outlined,
                  [const Color(0xFF90A4AE), const Color(0xFF607D8B)],
                ),
              ),

              const SizedBox(height: 32),

              // Support Section
              _StaggeredEntry(
                index: 13,
                child: const Text(
                  'Support',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _StaggeredEntry(
                index: 14,
                child: _buildAccountItem('About Us', Icons.info_outline, [
                  const Color(0xFF9575CD),
                  const Color(0xFF673AB7),
                ]),
              ),
              const SizedBox(height: 12),
              _StaggeredEntry(
                index: 15,
                child: _buildAccountItem(
                  'Rate App',
                  Icons.star_border_outlined,
                  [const Color(0xFFFFD54F), const Color(0xFFFFA000)],
                ),
              ),

              const SizedBox(height: 48),

              // Footer Version
              _StaggeredEntry(
                index: 16,
                child: Center(
                  child: Text(
                    'Kiara AI v1.0.0',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.2),
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAchievementCard(
    String title,
    IconData icon,
    List<Color> colors, {
    bool isLocked = false,
  }) {
    return Container(
      width: 110,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isLocked
              ? [
                  const Color(0xFF1B2339).withOpacity(0.5),
                  const Color(0xFF1B2339).withOpacity(0.5),
                ]
              : colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: isLocked
            ? Border.all(color: Colors.white.withOpacity(0.05), width: 1)
            : null,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: isLocked ? Colors.white.withOpacity(0.2) : Colors.white,
            size: 32,
          ),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isLocked ? Colors.white.withOpacity(0.2) : Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountItem(String title, IconData icon, List<Color> colors) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1B2339).withOpacity(0.4),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.05), width: 1),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: colors,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Icon(
            Icons.chevron_right,
            color: Colors.white.withOpacity(0.3),
            size: 24,
          ),
        ],
      ),
    );
  }

  Widget _buildProfileCard(
    BuildContext context, {
    required IconData icon,
    required Color iconBgColor,
    required String title,
    required String subtitle,
    required String buttonText,
    required VoidCallback onTap,
    bool isPremium = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1B2339).withOpacity(0.4),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.05), width: 1),
        boxShadow: isPremium
            ? [
                BoxShadow(
                  color: const Color(0xFF7CB342).withOpacity(0.1),
                  blurRadius: 40,
                  spreadRadius: 5,
                  offset: const Offset(-10, -10),
                ),
              ]
            : null,
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: iconBgColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(icon, color: Colors.white, size: 30),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.5),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF9CCC65),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 0,
              ),
              child: Text(
                buttonText,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StaggeredEntry extends StatefulWidget {
  final Widget child;
  final int index;

  const _StaggeredEntry({required this.child, required this.index});

  @override
  State<_StaggeredEntry> createState() => _StaggeredEntryState();
}

class _StaggeredEntryState extends State<_StaggeredEntry> {
  bool _isVisible = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(milliseconds: widget.index * 60), () {
      if (mounted) {
        setState(() {
          _isVisible = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: _isVisible ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOutCubic,
      child: AnimatedSlide(
        offset: _isVisible ? Offset.zero : const Offset(0, 0.1),
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeOutCubic,
        child: widget.child,
      ),
    );
  }
}
