import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kids_app/core/di/service_locator.dart';
import '../../../../core/widgets/app_background.dart';
import '../../../../core/widgets/custom_appBar.dart';
import '../../../../core/widgets/child_avatar_widget.dart';
import '../bloc/remedial_board_bloc.dart';
import '../bloc/remedial_board_event.dart';
import '../bloc/remedial_board_state.dart';
import '../widgets/custom_bottom_nav_bar.dart';
import '../widgets/main_board_tab.dart';

class RemedialBoardPage extends StatelessWidget {
  final String childId;
  final String avatarCode;

  const RemedialBoardPage({
    super.key,
    required this.childId,
    required this.avatarCode,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          sl<RemedialBoardBloc>()..add(RemedialBoardLoadRequested(childId)),
      child: _RemedialBoardView(childId: childId, avatarCode: avatarCode),
    );
  }
}

class _RemedialBoardView extends StatefulWidget {
  final String childId;
  final String avatarCode;

  const _RemedialBoardView({required this.childId, required this.avatarCode});

  @override
  State<_RemedialBoardView> createState() => _RemedialBoardViewState();
}

class _RemedialBoardViewState extends State<_RemedialBoardView> {
  int _currentIndex = 0;

  String _getCurrentAppBarTitle() {
    switch (_currentIndex) {
      case 0:
        return 'اللوحة العلاجية';
      case 1:
        return 'تقارير التقدم';
      case 2:
        return 'جوائز الطفل';
      case 3:
        return 'بوابة الأهل';
      default:
        return 'اللوحة العلاجية';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: CustomAppBar(
        title: _getCurrentAppBarTitle(),
        leadingWidget: ChildAvatarWidget(
          avatarCode: widget.avatarCode,
          size: 40,
        ),
      ),
      body: AppBackground(
        child: SafeArea(
          child: BlocBuilder<RemedialBoardBloc, RemedialBoardState>(
            builder: (context, state) {
              if (state is RemedialBoardLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is RemedialBoardError) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'عذرا حدث خطأ ، يرجى المحاولة لاحقا ',
                        style: TextStyle(fontSize: 48),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        state.message,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: () => context.read<RemedialBoardBloc>().add(
                          RemedialBoardRetried(widget.childId),
                        ),
                        child: const Text('حاول مجدداً'),
                      ),
                    ],
                  ),
                );
              }

              if (state is RemedialBoardLoaded) {
                return IndexedStack(
                  index: _currentIndex,
                  children: [
                    MainBoardTab(
                      state: state,
                      onTaskTap: _handleNavigationToActivities,
                    ),
                    _buildReportsTab(state),
                    _buildRewardsTab(state),
                    _buildParentsTab(state),
                  ],
                );
              }

              return const SizedBox();
            },
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }

  Widget _buildReportsTab(RemedialBoardLoaded state) {
    return const Center(
      child: Text('محتوى التقارير سيظهر هنا', style: TextStyle(fontSize: 18)),
    );
  }

  Widget _buildRewardsTab(RemedialBoardLoaded state) {
    return const Center(
      child: Text('محتوى الجوائز سيظهر هنا', style: TextStyle(fontSize: 18)),
    );
  }

  Widget _buildParentsTab(RemedialBoardLoaded state) {
    return const Center(
      child: Text(
        'محتوى بوابة الأهل سيظهر هنا',
        style: TextStyle(fontSize: 18),
      ),
    );
  }

  //________________________________________________________________________
  void _handleNavigationToActivities(
    BuildContext context,
    String taskType,
    bool isLocked,
    String taskId,
  ) {
    if (isLocked) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('هذه المهمة مغلقة حالياً! 🔒'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    switch (taskType) {
      case 'sound_box':
        // context.push(AppRoutes.soundBox, extra: taskId);
        break;
      case 'trace':
        // context.push(AppRoutes.letterTracing, extra: taskId);
        break;
      case 'story':
        // context.push(AppRoutes.story, extra: taskId);
        break;
      case 'search':
        // context.push(AppRoutes.wordSearch, extra: taskId);
        break;
    }
  }
}
