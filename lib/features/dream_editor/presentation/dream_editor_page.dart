import 'package:morpheus/features/dream_editor/presentation/widgets/link_text_editing_controller.dart';
import 'package:morpheus/features/dream_editor/presentation/widgets/daily_record_flow.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:morpheus/app/main_bottom_navigation.dart';
import 'package:morpheus/app/navigation_activity.dart';
import 'package:morpheus/features/dream_editor/application/dream_editor_controller.dart';
import 'package:morpheus/features/dream_editor/application/dream_editor_state.dart';
import 'package:morpheus/features/dream_editor/domain/dream_entry.dart';
import 'package:morpheus/features/dream_editor/presentation/widgets/editor_menu_drawer.dart';
import 'package:morpheus/features/dream_editor/presentation/widgets/menu_reminder_intro.dart';
import 'package:morpheus/features/dream_history/application/dream_history_provider.dart';
import 'package:morpheus/features/dream_export/domain/dream_export_data.dart';
import 'package:morpheus/features/dream_export/presentation/dream_export_page.dart';
import 'package:morpheus/features/reminders/application/reminder_controller.dart';
import 'package:morpheus/l10n/app_text.dart';

/// The first visible feature of the practice application.
///
/// This is a ConsumerStatefulWidget for two reasons:
/// 1. Riverpod's `ref` is needed to watch and call the controller.
/// 2. TextEditingController and app lifecycle observation have lifecycles of
///    their own and therefore must be created/disposed by a State object.
class DreamEditorPage extends ConsumerStatefulWidget {
  const DreamEditorPage({super.key});

  @override
  ConsumerState<DreamEditorPage> createState() => _DreamEditorPageState();
}

class _DreamEditorPageState extends ConsumerState<DreamEditorPage>
    with WidgetsBindingObserver {
  final LinkTextEditingController _textController = LinkTextEditingController();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool _menuHintQueued = false;
  bool _menuHintShown = false;

  // 一次只处理一个页面/日期导航操作，防止快速连点弹出多个页面或并发切日。
  // 这是页面交互状态；正文、保存结果与所选日期仍由 Controller 管理。
  bool _isNavigating = false;

  void _openMenu() {
    if (_isNavigating || ref.read(dreamEditorControllerProvider).isLoading) {
      return;
    }
    FocusScope.of(context).unfocus();
    _scaffoldKey.currentState?.openDrawer();
  }

  void _openRemindersFromMenu() {
    // closeDrawer 只关闭抽屉，不会误把编辑器路由 pop 掉。设置导航继续沿用
    // 原有的保存等待和失败保护，避免搬动入口时改变正文的保存行为。
    _scaffoldKey.currentState?.closeDrawer();
    unawaited(_openMenuDestination('/reminders'));
  }

  void _openPrivacyFromMenu() {
    _scaffoldKey.currentState?.closeDrawer();
    unawaited(_openMenuDestination('/privacy'));
  }

  bool _canShowMenuHint(ReminderState reminder) {
    return !_menuHintShown &&
        !_isNavigating &&
        !ref.read(navigationActivityProvider.notifier).isBusy &&
        !ref.read(dreamEditorControllerProvider).isLoading &&
        !reminder.isLoading &&
        !reminder.isBusy &&
        reminder.settings != null &&
        !reminder.settings!.menuHintSeen &&
        ModalRoute.of(context)?.isCurrent == true &&
        _scaffoldKey.currentState?.isDrawerOpen != true;
  }

  void _queueMenuHint(ReminderState reminder) {
    if (_menuHintQueued || !_canShowMenuHint(reminder)) return;
    _menuHintQueued = true;
    // 不能在 build 中直接弹窗。等本帧完成后再次检查当前路由，防止加载
    // 期间用户已经进入月历，提示却又盖到另一个页面上。
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _menuHintQueued = false;
      if (!mounted || !_canShowMenuHint(ref.read(reminderControllerProvider))) {
        return;
      }
      _menuHintShown = true;
      unawaited(_showMenuHint());
    });
  }

  Future<void> _showMenuHint() async {
    final openMenu = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => const MenuReminderIntro(),
    );
    if (!mounted) return;
    // 入口提示与“是否读过系统通知授权说明”是两个独立状态，不能互相覆盖。
    // 本次会话已经显示过，即使磁盘写入失败，也不反复弹窗打断用户记录。
    await ref.read(reminderControllerProvider.notifier).acknowledgeMenuHint();
    if (mounted && openMenu == true) _openMenu();
  }

  Future<void> _openMenuDestination(String route) async {
    if (_isNavigating) return;
    final activity = ref.read(navigationActivityProvider.notifier);
    final token = activity.begin();
    if (token == null) return;
    FocusScope.of(context).unfocus();
    setState(() => _isNavigating = true);
    try {
      // 从抽屉进入次级页面也沿用草稿保护；保存失败就留在编辑器。
      do {
        final saved = await ref
            .read(dreamEditorControllerProvider.notifier)
            .flushPendingSave();
        if (!mounted || !activity.isCurrent(token)) return;
        if (!saved) {
          _showNavigationFailure();
          return;
        }
      } while (ref.read(dreamEditorControllerProvider).hasPendingSave);
      await context.push<void>(route);
    } finally {
      activity.end(token);
      if (mounted) setState(() => _isNavigating = false);
    }
  }

  Future<void> _chooseDate() async {
    if (_isNavigating) return;
    final activity = ref.read(navigationActivityProvider.notifier);
    final token = activity.begin();
    if (token == null) return;
    FocusScope.of(context).unfocus();
    setState(() => _isNavigating = true);
    try {
      // 月历的圆点来自已写入数据库的记录。先保存最新草稿，再打开月历，
      // 刚新增/清空的日期才会立即出现/移除标记；失败时留在编辑器重试。
      do {
        final saved = await ref
            .read(dreamEditorControllerProvider.notifier)
            .flushPendingSave();
        if (!mounted || !activity.isCurrent(token)) return;
        if (!saved) {
          _showNavigationFailure();
          return;
        }
        // await 期间输入法可能交付末尾文字，导航前同步确认一次。
      } while (ref.read(dreamEditorControllerProvider).hasPendingSave);
      final chosen = await context.push<DateTime>(
        '/calendar-picker',
        extra: ref.read(dreamEditorControllerProvider).date,
      );
      if (mounted && activity.isCurrent(token) && chosen != null) {
        await _applyDate(chosen);
      }
    } finally {
      activity.end(token);
      if (mounted) setState(() => _isNavigating = false);
    }
  }

  Future<void> _openHistory() async {
    if (_isNavigating) return;
    final activity = ref.read(navigationActivityProvider.notifier);
    final token = activity.begin();
    if (token == null) return;
    FocusScope.of(context).unfocus();
    setState(() => _isNavigating = true);
    try {
      // 等待真正写入后再进入列表，避免用户刚输入的梦境还没出现在历史中。
      do {
        final saved = await ref
            .read(dreamEditorControllerProvider.notifier)
            .flushPendingSave();
        if (!mounted || !activity.isCurrent(token)) return;
        if (!saved) {
          _showNavigationFailure();
          return;
        }
        // await 让出执行权期间，输入法可能刚好提交最后一段文字。导航前再
        // 确认一次；这个最终检查与 push 之间没有 await，不留未提交窗口。
      } while (ref.read(dreamEditorControllerProvider).hasPendingSave);
      ref.invalidate(dreamHistoryProvider);
      final date = await context.push<DateTime>('/history');
      if (mounted && activity.isCurrent(token) && date != null) {
        await _applyDate(date);
      }
    } finally {
      activity.end(token);
      if (mounted) setState(() => _isNavigating = false);
    }
  }

  Future<void> _backToToday() async {
    if (_isNavigating) return;
    final activity = ref.read(navigationActivityProvider.notifier);
    final token = activity.begin();
    if (token == null) return;
    FocusScope.of(context).unfocus();
    setState(() => _isNavigating = true);
    try {
      await _applyDate(DreamEntry.dateOnly(DateTime.now()));
    } finally {
      activity.end(token);
      if (mounted) setState(() => _isNavigating = false);
    }
  }

  Future<void> _openSearch() async {
    if (_isNavigating) return;
    final activity = ref.read(navigationActivityProvider.notifier);
    final token = activity.begin();
    if (token == null) return;
    FocusScope.of(context).unfocus();
    setState(() => _isNavigating = true);
    try {
      // 搜索只查已落盘正文，必须先提交当前草稿。await 间隙输入法还可能
      // 交付末尾文字，因此循环确认最新草稿；失败时留在原页保留输入。
      do {
        final saved = await ref
            .read(dreamEditorControllerProvider.notifier)
            .flushPendingSave();
        if (!mounted || !activity.isCurrent(token)) return;
        if (!saved) {
          _showNavigationFailure();
          return;
        }
      } while (ref.read(dreamEditorControllerProvider).hasPendingSave);
      final date = await context.push<DateTime>('/search');
      if (mounted && activity.isCurrent(token) && date != null) {
        await _applyDate(date);
      }
    } finally {
      activity.end(token);
      if (mounted) setState(() => _isNavigating = false);
    }
  }

  Future<void> _applyDate(DateTime date) async {
    final selected = await ref
        .read(dreamEditorControllerProvider.notifier)
        .selectDate(date);
    if (mounted && !selected) _showNavigationFailure();
  }

  Future<void> _deleteRecord(DateTime date, int revision) async {
    if (_isNavigating) return;
    final controller = ref.read(dreamEditorControllerProvider.notifier);
    if (!ref.read(dreamEditorControllerProvider).canDeleteRecord ||
        controller.dateRevision != revision) {
      return;
    }
    final activity = ref.read(navigationActivityProvider.notifier);
    final token = activity.begin();
    if (token == null) return;
    FocusScope.of(context).unfocus();
    setState(() => _isNavigating = true);
    try {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          scrollable: true,
          title: Text(dialogContext.l10n.deleteRecordTitle),
          content: Text(
            dialogContext.l10n.deleteRecordMessage(
              dialogContext.l10n.dreamDate(date.year, date.month, date.day),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(dialogContext.l10n.cancel),
            ),
            TextButton(
              key: const Key('confirm-delete-record'),
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(
                dialogContext.l10n.delete,
                style: TextStyle(
                  color: Theme.of(dialogContext).colorScheme.error,
                ),
              ),
            ),
          ],
        ),
      );
      if (!mounted || !activity.isCurrent(token) || confirmed != true) return;
      final deleted = await controller.deleteCurrentRecord(
        date: date,
        loadRevision: revision,
      );
      if (!mounted || !activity.isCurrent(token)) return;
      if (deleted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.recordDeleted)),
        );
      } else {
        _showNavigationFailure();
      }
    } finally {
      activity.end(token);
      if (mounted) setState(() => _isNavigating = false);
    }
  }

  Future<void> _openExport() async {
    if (_isNavigating || !ref.read(dreamEditorControllerProvider).canEdit) {
      return;
    }
    final activity = ref.read(navigationActivityProvider.notifier);
    final token = activity.begin();
    if (token == null) return;
    FocusScope.of(context).unfocus();
    setState(() => _isNavigating = true);
    try {
      // 分享也属于离开编辑器的操作：等待相册导入和串行写入结束，并再次
      // 检查输入法在await间隙交付的末尾文字。失败时留在原页，不导出旧值。
      do {
        final saved = await ref
            .read(dreamEditorControllerProvider.notifier)
            .flushPendingSave();
        if (!mounted || !activity.isCurrent(token)) return;
        if (!saved) {
          _showNavigationFailure();
          return;
        }
      } while (ref.read(dreamEditorControllerProvider).hasPendingSave);
      final state = ref.read(dreamEditorControllerProvider);
      if (!state.canEdit) return;
      final data = DreamExportData(
        date: state.date,
        content: state.content,
        images: state.images,
        links: state.links,
      );
      if (!data.hasContent) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(context.l10n.exportEmpty)));
        return;
      }
      await Navigator.of(context).push<void>(
        MaterialPageRoute(builder: (context) => DreamExportPage(data: data)),
      );
    } finally {
      activity.end(token);
      if (mounted) setState(() => _isNavigating = false);
    }
  }

  void _showNavigationFailure() {
    final state = ref.read(dreamEditorControllerProvider);
    // 读写失败已有页面内错误和“重试”。额外 Snackbar 会盖住底部重试按钮，
    // 因此让用户直接操作现有错误入口；仅没有具体错误状态时显示一般提示。
    if (state.failure != null) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(context.l10n.navigationIncomplete)));
  }

  @override
  void initState() {
    super.initState();

    // 通知导航可能在页面创建前就加载了当天记录。既处理已加载状态，
    // 也继续在 ref.listen 中处理后续异步加载，避免重建后出现空输入框。
    final current = ref.read(dreamEditorControllerProvider);
    if (!current.isLoading) _textController.text = current.content;

    // Register for events such as the app moving to the background. Mobile
    // operating systems may terminate a background app later, so pending text
    // should be flushed before that can happen.
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState lifecycleState) {
    super.didChangeAppLifecycleState(lifecycleState);

    if (lifecycleState == AppLifecycleState.inactive ||
        lifecycleState == AppLifecycleState.paused) {
      final editorState = ref.read(dreamEditorControllerProvider);
      if (editorState.hasPendingSave) {
        // 生命周期回调不能等待 Future 完成，所以这里只能“尽力提交”。
        // 如果旧版本文字正在写入，Controller 会排队保存最新草稿。
        // 系统强杀、断电或进程突然崩溃时，不保证还能执行这个回调；
        // 验收时必须先看到“已保存”，再关闭 App 检查数据库持久化。
        unawaited(ref.read(dreamEditorControllerProvider.notifier).saveNow());
      }
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(navigationActivityProvider);
    final editorState = ref.watch(dreamEditorControllerProvider);
    final navigationBusy =
        _isNavigating ||
        ref.read(navigationActivityProvider.notifier).isBusy ||
        editorState.isAdvancing ||
        editorState.isAddingImages ||
        editorState.isDeleting;
    final editorController = ref.read(dreamEditorControllerProvider.notifier);
    final dateRevision = editorController.dateRevision;
    _textController.onLinkTap = editorState.canEdit && !navigationBusy
        ? (match) {
            FocusManager.instance.primaryFocus?.unfocus();
            unawaited(
              editorController.openContentLink(
                date: editorState.date,
                loadRevision: dateRevision,
                match: match,
              ),
            );
          }
        : null;
    final reminderState = ref.watch(reminderControllerProvider);
    _queueMenuHint(reminderState);

    // Repository reads finish asynchronously. When loading completes, copy the
    // stored content into TextEditingController exactly once. Writing the
    // controller from every build would move the cursor while the user types.
    ref.listen<DreamEditorState>(dreamEditorControllerProvider, (
      previous,
      next,
    ) {
      final loadingJustFinished =
          previous?.isLoading == true && next.isLoading == false;

      final deletionJustFinished =
          previous?.isDeleting == true &&
          !next.isDeleting &&
          next.failure == null;
      if ((loadingJustFinished || deletionJustFinished) &&
          _textController.text != next.content) {
        _textController.value = TextEditingValue(
          text: next.content,
          selection: TextSelection.collapsed(offset: next.content.length),
        );
      }
    });

    return Scaffold(
      key: _scaffoldKey,
      bottomNavigationBar: const MainBottomNavigation(selectedIndex: 0),
      drawer: EditorMenuDrawer(
        canNavigate: !navigationBusy && !editorState.isLoading,
        onOpenReminders: _openRemindersFromMenu,
        onOpenPrivacy: _openPrivacyFromMenu,
        onClose: () => _scaffoldKey.currentState?.closeDrawer(),
      ),
      onDrawerChanged: (isOpen) {
        // 若配置恰好在抽屉打开期间读完，等抽屉关闭后再考虑首次提示。
        if (!isOpen && mounted) setState(() {});
      },
      appBar: AppBar(
        leading: IconButton(
          key: const Key('open-menu-button'),
          tooltip: context.l10n.openMenu,
          icon: const Icon(Icons.menu),
          onPressed: navigationBusy || editorState.isLoading ? null : _openMenu,
        ),
        title: Text(context.l10n.appTitle),
        centerTitle: false,
        actions: [
          IconButton(
            key: const Key('open-search-button'),
            tooltip: context.l10n.searchDreams,
            icon: const Icon(Icons.search),
            onPressed: navigationBusy || editorState.isLoading
                ? null
                : _openSearch,
          ),
          IconButton(
            key: const Key('select-date-button'),
            tooltip: context.l10n.selectDate,
            icon: const Icon(Icons.calendar_month_outlined),
            onPressed: navigationBusy || editorState.isLoading
                ? null
                : _chooseDate,
          ),
          IconButton(
            key: const Key('open-history-button'),
            tooltip: context.l10n.dreamHistory,
            icon: const Icon(Icons.history),
            onPressed: navigationBusy || editorState.isLoading
                ? null
                : _openHistory,
          ),
          PopupMenuButton<String>(
            key: const Key('record-more-actions'),
            tooltip: context.l10n.recordMoreActions,
            enabled: !navigationBusy && editorState.canEdit,
            icon: const Icon(Icons.more_horiz),
            onSelected: (action) {
              if (action == 'full') {
                unawaited(_openExport());
              } else if (action == 'delete:$dateRevision') {
                unawaited(_deleteRecord(editorState.date, dateRevision));
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'full',
                child: Text(context.l10n.shareFullRecord),
              ),
              if (editorState.canDeleteRecord)
                PopupMenuItem(
                  key: const Key('delete-record-menu-item'),
                  // 菜单打开后也可能收到切日通知，确认必须使用弹出时的日期。
                  value: 'delete:$dateRevision',
                  child: Text(
                    context.l10n.deleteRecord,
                    style: TextStyle(color: Theme.of(context).colorScheme.error),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          child: editorState.isLoading
              ? const Center(child: CircularProgressIndicator())
              : _EditorBody(
                  state: editorState,
                  controller: ref.read(dreamEditorControllerProvider.notifier),
                  navigationBusy: navigationBusy,
                  textController: _textController,
                  onBackToToday: navigationBusy ? null : _backToToday,
                  onRetry: () {
                    unawaited(
                      ref
                          .read(dreamEditorControllerProvider.notifier)
                          .retryLastOperation(),
                    );
                  },
                ),
        ),
      ),
    );
  }
}

/// Pure presentation for the loaded editor state.
///
/// Keeping this widget separate makes the top-level page easier to read and
/// makes individual visual states easier to test.
class _EditorBody extends StatelessWidget {
  const _EditorBody({
    required this.state,
    required this.controller,
    required this.navigationBusy,
    required this.textController,
    required this.onBackToToday,
    required this.onRetry,
  });

  final DreamEditorState state;
  final DreamEditorController controller;
  final bool navigationBusy;
  final TextEditingController textController;
  final VoidCallback? onBackToToday;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    // 正文页的保存状态也参与文档排版，图片增高时不能仍悬在图片前面。
    // 分类/评分等其他步骤维持既有的固定保存提示，不扩大此次 UI 调整范围。
    final statusFollowsContent =
        state.step == DailyRecordStep.content ||
        state.failure == DreamEditorFailure.load;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                context.l10n.dreamDate(
                  state.date.year,
                  state.date.month,
                  state.date.day,
                ),
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
            if (state.date != DreamEntry.dateOnly(DateTime.now()))
              TextButton(
                key: const Key('back-to-today-button'),
                onPressed: onBackToToday,
                child: Text(context.l10n.backToToday),
              ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          state.date == DreamEntry.dateOnly(DateTime.now())
              ? context.l10n.editorTodayPrompt
              : context.l10n.editorPastPrompt,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: DailyRecordFlow(
            state: state,
            controller: controller,
            textController: textController,
            navigationBusy: navigationBusy,
            contentFooter: statusFollowsContent
                ? _SaveStatusLine(state: state, onRetry: onRetry)
                : null,
          ),
        ),
        if (!statusFollowsContent) ...[
          const SizedBox(height: 12),
          _SaveStatusLine(state: state, onRetry: onRetry),
        ],
      ],
    );
  }
}

/// Converts machine-oriented save state into concise user feedback.
class _SaveStatusLine extends StatelessWidget {
  const _SaveStatusLine({required this.state, required this.onRetry});

  final DreamEditorState state;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final (icon, label, color) = switch ((state.isDeleting, state.saveStatus)) {
      (true, _) => (
        Icons.sync,
        context.l10n.deleteRecordInProgress,
        Theme.of(context).colorScheme.primary,
      ),
      (false, DreamSaveStatus.idle) => (
        Icons.edit_note,
        context.l10n.saveIdle,
        Theme.of(context).colorScheme.onSurfaceVariant,
      ),
      (false, DreamSaveStatus.unsaved) => (
        Icons.schedule,
        context.l10n.savePending,
        Theme.of(context).colorScheme.tertiary,
      ),
      (false, DreamSaveStatus.saving) => (
        Icons.sync,
        context.l10n.saveInProgress,
        Theme.of(context).colorScheme.primary,
      ),
      (false, DreamSaveStatus.saved) => (
        Icons.check_circle_outline,
        context.l10n.saveComplete,
        Theme.of(context).colorScheme.primary,
      ),
      (false, DreamSaveStatus.failed) => (
        Icons.error_outline,
        state.errorMessage ?? context.l10n.operationFailed,
        Theme.of(context).colorScheme.error,
      ),
    };

    return Row(
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            key: const Key('save-status-label'),
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: color),
          ),
        ),
        if (state.saveStatus == DreamSaveStatus.failed &&
            state.failure != DreamEditorFailure.delete)
          TextButton(onPressed: onRetry, child: Text(context.l10n.retry)),
      ],
    );
  }
}
