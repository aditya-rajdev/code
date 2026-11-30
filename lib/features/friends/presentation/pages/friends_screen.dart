import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/widgets/neo_badge.dart';
import '../../../../core/widgets/neo_button.dart';
import '../../../../core/widgets/neo_card.dart';
import '../../../../core/widgets/neo_dialog.dart';
import '../../../../core/widgets/neo_text_field.dart';
import '../../../../shared/layout/app_layout.dart';
import '../../../../shared/providers/friends_provider.dart';

class FriendsScreen extends ConsumerStatefulWidget {
  const FriendsScreen({super.key});

  @override
  ConsumerState<FriendsScreen> createState() => _FriendsScreenState();
}

class _FriendsScreenState extends ConsumerState<FriendsScreen> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showChallengeDialog(BuildContext context, FriendModel friend) {
    NeoDialog.show(
      context: context,
      title: 'Challenge ${friend.username} to 1v1',
      headerColor: AppColors.orange,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.purple,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.border, width: 2),
                ),
                child: Center(
                  child: Text(
                    friend.avatarLetter,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(friend.username, style: AppTextStyles.h3.copyWith(fontSize: 16)),
                  Text('Rating: ${friend.rating} • ${friend.wins} Wins', style: AppTextStyles.bodySmall),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text('Select Duel Parameters:', style: AppTextStyles.h4.copyWith(fontSize: 13)),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF7F7F0),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.border, width: 1.5),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Duration:', style: AppTextStyles.bodySmall),
                    Text('30 Minutes', style: AppTextStyles.button.copyWith(fontSize: 12)),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Difficulty:', style: AppTextStyles.bodySmall),
                    NeoBadge(text: 'MEDIUM', backgroundColor: AppColors.yellow),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Anti-Cheat:', style: AppTextStyles.bodySmall),
                    Text('Fullscreen + Blur Watch', style: AppTextStyles.button.copyWith(fontSize: 11, color: AppColors.green)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancel')),
        NeoButton(
          text: 'Send Challenge Request ⚔️',
          variant: NeoButtonVariant.orange,
          height: 38,
          onPressed: () {
            Navigator.of(context).pop();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Challenge sent to ${friend.username}! Starting Duel room...'),
                backgroundColor: AppColors.orange,
              ),
            );
            context.go(RouteNames.duel1v1);
          },
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final friends = ref.watch(friendsProvider);
    final filtered = friends.where((f) {
      if (_searchQuery.isEmpty) return true;
      return f.username.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          f.fullName.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    return AppLayout(
      title: 'Friends & Community',
      currentRoute: RouteNames.friends,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          NeoCard(
            padding: const EdgeInsets.all(14),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isNarrow = constraints.maxWidth < 450;
                if (isNarrow) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      NeoTextField(
                        controller: _searchController,
                        hintText: 'Search friends by unique username or name...',
                        prefixIcon: const Icon(Icons.search_rounded),
                        onChanged: (val) => setState(() => _searchQuery = val),
                      ),
                      const SizedBox(height: 10),
                      NeoButton(
                        text: '+ Add Friend',
                        variant: NeoButtonVariant.primary,
                        height: 40,
                        isFullWidth: true,
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Enter username to send friend request.')),
                          );
                        },
                      ),
                    ],
                  );
                }

                return Row(
                  children: [
                    Expanded(
                      child: NeoTextField(
                        controller: _searchController,
                        hintText: 'Search friends by unique username or name...',
                        prefixIcon: const Icon(Icons.search_rounded),
                        onChanged: (val) => setState(() => _searchQuery = val),
                      ),
                    ),
                    const SizedBox(width: 12),
                    NeoButton(
                      text: '+ Add Friend',
                      variant: NeoButtonVariant.primary,
                      height: 44,
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Enter username to send friend request.')),
                        );
                      },
                    ),
                  ],
                );
              },
            ),
          ),
          const SizedBox(height: 14),

          Expanded(
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final friend = filtered[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: NeoCard(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final isMobileCard = constraints.maxWidth < 520;

                        final avatarWidget = Stack(
                          children: [
                            Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: AppColors.purple,
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColors.border, width: 2),
                              ),
                              child: Center(
                                child: Text(
                                  friend.avatarLetter,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              right: 0,
                              bottom: 0,
                              child: Container(
                                width: 12,
                                height: 12,
                                decoration: BoxDecoration(
                                  color: friend.isOnline ? AppColors.green : Colors.grey,
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.white, width: 2),
                                ),
                              ),
                            ),
                          ],
                        );

                        final userInfo = Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      friend.username,
                                      style: AppTextStyles.h4.copyWith(fontSize: 15),
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Flexible(
                                    child: Text(
                                      '(${friend.fullName})',
                                      style: AppTextStyles.bodySmall,
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 3),
                              Text(
                                friend.status,
                                style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                              ),
                            ],
                          ),
                        );

                        if (isMobileCard) {
                          final isNarrowMobile = constraints.maxWidth < 420;

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Row(
                                children: [
                                  avatarWidget,
                                  const SizedBox(width: 12),
                                  userInfo,
                                ],
                              ),
                              const SizedBox(height: 10),
                              if (isNarrowMobile) ...[
                                Row(
                                  children: [
                                    Text('${friend.rating} Rating', style: AppTextStyles.button.copyWith(fontSize: 12)),
                                    const SizedBox(width: 8),
                                    const Icon(Icons.local_fire_department_rounded, size: 14, color: AppColors.orange),
                                    const SizedBox(width: 2),
                                    Text('${friend.streak} Streak', style: AppTextStyles.bodySmall.copyWith(fontSize: 11)),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                NeoButton(
                                  text: 'Challenge ⚔️',
                                  variant: NeoButtonVariant.orange,
                                  height: 32,
                                  isFullWidth: true,
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                  onPressed: () => _showChallengeDialog(context, friend),
                                ),
                              ] else ...[
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Text('${friend.rating} Rating', style: AppTextStyles.button.copyWith(fontSize: 12)),
                                        const SizedBox(width: 8),
                                        const Icon(Icons.local_fire_department_rounded, size: 14, color: AppColors.orange),
                                        Text('${friend.streak} Streak', style: AppTextStyles.bodySmall.copyWith(fontSize: 11)),
                                      ],
                                    ),
                                    NeoButton(
                                      text: 'Challenge ⚔️',
                                      variant: NeoButtonVariant.orange,
                                      height: 32,
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                      onPressed: () => _showChallengeDialog(context, friend),
                                    ),
                                  ],
                                ),
                              ],
                            ],
                          );
                        }

                        return Row(
                          children: [
                            avatarWidget,
                            const SizedBox(width: 14),
                            userInfo,
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text('${friend.rating} Rating', style: AppTextStyles.button.copyWith(fontSize: 13)),
                                Row(
                                  children: [
                                    const Icon(Icons.local_fire_department_rounded, size: 14, color: AppColors.orange),
                                    Text(' ${friend.streak} Streak', style: AppTextStyles.bodySmall.copyWith(fontSize: 11)),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(width: 16),
                            NeoButton(
                              text: 'Challenge ⚔️',
                              variant: NeoButtonVariant.orange,
                              height: 36,
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                              onPressed: () => _showChallengeDialog(context, friend),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
