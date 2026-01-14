import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_flutter_app/features/sounds/presentation/bloc/sound_bloc.dart';
import 'package:my_flutter_app/features/sounds/presentation/bloc/sound_event.dart';
import 'package:my_flutter_app/features/sounds/presentation/bloc/sound_state.dart';
import 'package:my_flutter_app/features/sounds/presentation/widgets/category_tabs.dart';
import 'package:my_flutter_app/features/sounds/presentation/widgets/sound_header.dart';
import 'package:my_flutter_app/features/sounds/presentation/widgets/sound_card.dart';
import 'package:my_flutter_app/features/profile/presentation/pages/profile_page.dart';
import 'package:my_flutter_app/features/kiara/presentation/pages/kiara_page.dart';
import 'package:my_flutter_app/injection_container.dart';

class SoundsPage extends StatelessWidget {
  const SoundsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<SoundBloc>()..add(LoadAllDataEvent()),
      child: const SoundsView(),
    );
  }
}

class SoundsView extends StatefulWidget {
  const SoundsView({super.key});

  @override
  State<SoundsView> createState() => _SoundsViewState();
}

class _SoundsViewState extends State<SoundsView> {
  int _selectedIndex = 3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E27),
      body: SafeArea(child: _buildBody()),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBody() {
    switch (_selectedIndex) {
      case 3: // Sounds
        return BlocBuilder<SoundBloc, SoundState>(
          builder: (context, state) {
            if (state is SoundInitial || state is SoundLoading) {
              return const Center(
                child: CircularProgressIndicator(color: Color(0xFF7CB342)),
              );
            } else if (state is SoundLoaded) {
              return CustomScrollView(
                slivers: [
                  const SliverToBoxAdapter(child: SoundHeader()),
                  SliverToBoxAdapter(
                    child: CategoryTabs(
                      categories: state.categories,
                      selectedCategory: state.selectedCategory,
                      onCategorySelected: (categoryName) {
                        context.read<SoundBloc>().add(
                          SelectCategoryEvent(categoryName),
                        );
                      },
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.all(20),
                    sliver: SliverGrid(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 15,
                            mainAxisSpacing: 15,
                            childAspectRatio: 0.65,
                          ),
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final sounds =
                              state.soundsByCategory[state.selectedCategory] ??
                              [];
                          return SoundCard(sound: sounds[index], index: index);
                        },
                        childCount:
                            (state.soundsByCategory[state.selectedCategory] ??
                                    [])
                                .length,
                      ),
                    ),
                  ),
                ],
              );
            } else if (state is SoundError) {
              return Center(
                child: Text(
                  state.message,
                  style: const TextStyle(color: Colors.white),
                ),
              );
            }
            return const SizedBox.shrink();
          },
        );
      case 2: // Kiara
        return const KiaraPage();
      case 4: // Profile
        return const ProfileView();
      default:
        return const Center(
          child: Text('Coming Soon', style: TextStyle(color: Colors.white)),
        );
    }
  }

  Widget _buildBottomNav() {
    return Container(
      height: 80,
      margin: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      decoration: BoxDecoration(
        color: const Color(0xFF1B2339).withOpacity(0.8),
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(32),
        child: Stack(
          children: [
            // Sliding Highlight
            AnimatedPositioned(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOutCubic,
              left:
                  (MediaQuery.of(context).size.width - 48) / 5 * _selectedIndex,
              width: (MediaQuery.of(context).size.width - 48) / 5,
              height: 80,
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF9CCC65),
                    borderRadius: BorderRadius.circular(26),
                  ),
                ),
              ),
            ),
            // Navigation Items
            Row(
              children: [
                _buildNavItem(0, Icons.home_outlined, Icons.home, 'Home'),
                _buildNavItem(
                  1,
                  Icons.bar_chart_outlined,
                  Icons.bar_chart,
                  'Insights',
                ),
                _buildNavItem(
                  2,
                  Icons.favorite_outline,
                  Icons.favorite,
                  'Kiara',
                ),
                _buildNavItem(
                  3,
                  Icons.music_note_outlined,
                  Icons.music_note,
                  'Sounds',
                ),
                _buildNavItem(4, Icons.person_outline, Icons.person, 'Profile'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(
    int index,
    IconData icon,
    IconData activeIcon,
    String label,
  ) {
    bool isSelected = _selectedIndex == index;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _selectedIndex = index),
        highlightColor: Colors.transparent,
        splashColor: Colors.transparent,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isSelected ? activeIcon : icon,
              color: isSelected ? Colors.white : Colors.white.withOpacity(0.4),
              size: 26,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected
                    ? Colors.white
                    : Colors.white.withOpacity(0.4),
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
