import 'package:genrevibes_core/genrevibes_core.dart';
import 'package:genrevibes_developer_access/genrevibes_developer_access.dart';
import 'package:flutter/material.dart';

import 'dev_tools_host.dart';
import 'pages/analytics_page.dart';
import 'pages/capability_pages.dart';
import 'pages/developer_access_page.dart';
import 'pages/event_log_page.dart';
import 'pages/exit_prompt_page.dart';
import 'pages/log_page.dart';
import 'pages/modules_page.dart';
import 'pages/navigation_bar_page.dart';
import 'pages/rating_page.dart';
import 'pages/remote_config_page.dart';
import 'pages/session_replay_page.dart';

/// The Starter Kit Lab.
///
/// One entry per capability. A capability the application has not wired shows
/// as unavailable rather than being hidden, so this doubles as a migration
/// checklist: what is greyed out is what is left to adopt.
class StarterKitLabScreen extends StatelessWidget {
  /// Creates the hub.
  const StarterKitLabScreen({required this.host, super.key});

  /// Everything the bench may touch.
  final DevToolsHost host;

  @override
  Widget build(BuildContext context) {
    final entries = <_Entry>[
      _Entry(
          id: 'rating',
          title: 'Rating',
          subtitle: 'History, ask now, store sheet and reset',
          icon: Icons.star_outline,
          build: host.rating == null
              ? null
              : () => DevRatingPage(
                    controller: host.rating!,
                    storeReview: host.storeReview,
                    tools: host.ratingTools,
                    clock: host.clock,
                  ),
          missing: 'rating controller wiring'),
      _Entry(
          id: 'onboarding',
          title: 'Onboarding',
          subtitle: 'Completion state and reset',
          icon: Icons.flag_outlined,
          build: host.onboarding == null
              ? null
              : () => DevOnboardingPage(controller: host.onboarding!),
          missing: 'onboarding controller wiring'),
      _Entry(
        id: 'modules',
        title: 'Modules',
        subtitle:
            '${host.kit.registeredModuleIds.length} registered · health and timeline',
        icon: Icons.widgets,
        build: () => DevModulesPage(kit: host.kit),
      ),
      _Entry(
        id: 'analytics',
        title: 'Analytics',
        subtitle: '${host.catalogue.events.length} events, fired individually',
        icon: Icons.insights,
        build: host.analytics == null
            ? null
            : () => DevAnalyticsPage(
                  pipeline: host.analytics!,
                  catalogue: host.catalogue,
                ),
        missing: 'genrevibes_analytics',
      ),
      _Entry(
        id: 'session_replay',
        title: 'Session replay',
        subtitle: host.sessionReplay == null
            ? 'not wired'
            : host.sessionReplay!.plan.recording
                ? 'recording · ${host.sessionReplay!.plan.percentOfUsers}% rollout'
                : 'not recording · '
                    '${host.sessionReplay!.plan.percentOfUsers}% rollout',
        icon: Icons.videocam,
        build: host.sessionReplay == null
            ? null
            : () => DevSessionReplayPage(controller: host.sessionReplay!),
        missing: 'a SessionReplayController passed from bootstrap',
      ),
      _Entry(
        id: 'event_log',
        title: 'Event log',
        subtitle: 'Every analytics event the app emits, live',
        icon: Icons.receipt_long,
        build: host.eventLog == null
            ? null
            : () => DevEventLogPage(observer: host.eventLog!),
        missing: 'a RecordingDeliveryObserver passed from bootstrap',
      ),
      _Entry(
        id: 'kit_log',
        title: 'Kit log',
        subtitle: 'What every module reported',
        icon: Icons.article,
        build:
            host.logger == null ? null : () => DevLogPage(logger: host.logger!),
        missing: 'a RecordingKitLogger passed from bootstrap',
      ),
      _Entry(
        id: 'remote_config',
        title: 'Remote config',
        subtitle: host.remoteConfigSchema == null
            ? 'not wired'
            : '${host.remoteConfigSchema!.keys.length} keys',
        icon: Icons.tune,
        build: host.remoteConfig == null || host.remoteConfigSchema == null
            ? null
            : () => DevRemoteConfigPage(
                  coordinator: host.remoteConfig!,
                  schema: host.remoteConfigSchema!,
                ),
        missing: 'genrevibes_remote_config',
      ),
      _Entry(
        id: 'ads',
        title: 'Ads',
        subtitle: 'Load, show, and why one is blocked',
        icon: Icons.ads_click,
        build: host.ads == null
            ? null
            : () => DevAdsPage(
                  provider: host.ads!,
                  policy: host.adPolicy,
                  placements: host.adPlacements,
                  switches: host.developerAdSwitches,
                ),
        missing: 'genrevibes_ads',
      ),
      _Entry(
        id: 'consent',
        title: 'Consent',
        subtitle: 'UMP snapshot and forms',
        icon: Icons.privacy_tip,
        build: host.consent == null
            ? null
            : () => DevConsentPage(gate: host.consent!),
        missing: 'genrevibes_consent',
      ),
      _Entry(
        id: 'purchases',
        title: 'Purchases',
        subtitle: 'Entitlements, products, paywall',
        icon: Icons.shopping_cart,
        build: host.iap == null
            ? null
            : () => DevPurchasesPage(provider: host.iap!),
        missing: 'genrevibes_iap',
      ),
      _Entry(
        id: 'push',
        title: 'Push',
        subtitle: 'Subscription, permission, tags',
        icon: Icons.notifications_active,
        build:
            host.push == null ? null : () => DevPushPage(provider: host.push!),
        missing: 'genrevibes_notifications',
      ),
      _Entry(
        id: 'local_notifications',
        title: 'Local notifications',
        subtitle: 'Show, schedule, list pending',
        icon: Icons.schedule,
        build: host.localNotifications == null
            ? null
            : () => DevNotificationsPage(scheduler: host.localNotifications!),
        missing: 'genrevibes_notifications_local',
      ),
      _Entry(
        id: 'permissions',
        title: 'Permissions',
        subtitle: 'Check and request every kind',
        icon: Icons.lock_open,
        build: host.permissions == null
            ? null
            : () => DevPermissionsPage(provider: host.permissions!),
        missing: 'genrevibes_permissions',
      ),
      _Entry(
        id: 'identity_engagement',
        title: 'Identity & engagement',
        subtitle: 'Install id, retention, targeting',
        icon: Icons.fingerprint,
        build: host.identity == null && host.retention == null
            ? null
            : () => DevIdentityPage(
                  identity: host.identity,
                  retention: host.retention,
                ),
        missing: 'genrevibes_device_identity / genrevibes_engagement',
      ),
      _Entry(
        id: 'developer_access',
        title: 'Developer access',
        subtitle: host.developerAccess == null
            ? 'not wired'
            : describeDeveloperAccess(host.developerAccess!.current.reason),
        icon: Icons.admin_panel_settings,
        build: host.developerAccess == null
            ? null
            : () => DevDeveloperAccessPage(
                  controller: host.developerAccess!,
                  identity: host.identity,
                  advertisingId: host.advertisingId,
                ),
        missing: 'genrevibes_developer_access',
      ),
      _Entry(
        id: 'exit_prompt',
        title: 'Exit prompt',
        subtitle: 'Preview every Back style with this app\'s content',
        icon: Icons.exit_to_app,
        build: host.exitPrompt == null
            ? null
            : () => DevExitPromptPage(config: host.exitPrompt!),
        missing: 'genrevibes_exit_prompt',
      ),
      _Entry(
        id: 'navigation_bar',
        title: 'Navigation bar',
        subtitle: host.navigationBar == null
            ? 'not wired'
            : host.navigationBar!.developerShowsEverywhere
                ? 'shown on every screen for developers'
                : 'as users see it',
        icon: Icons.smartphone,
        build: host.navigationBar == null
            ? null
            : () => DevNavigationBarPage(controller: host.navigationBar!),
        missing: 'genrevibes_system_ui',
      ),
      _Entry(
        id: 'storage',
        title: 'Storage',
        subtitle: 'Namespaced keys beside their legacy keys',
        icon: Icons.storage,
        build: host.store == null
            ? null
            : () => DevStoragePage(
                  store: host.store!,
                  groups: host.storageKeys,
                ),
        missing: 'genrevibes_storage',
      ),
      _Entry(
        id: 'crash',
        title: 'Crash',
        subtitle: 'Non-fatal, breadcrumb, uncaught',
        icon: Icons.bug_report,
        build:
            host.crash == null ? null : () => DevCrashPage(crash: host.crash!),
        missing: 'genrevibes_crash',
      ),
      _Entry(
        id: 'feedback',
        title: 'Feedback',
        subtitle: 'Submit feedback, contact, rating',
        icon: Icons.feedback,
        build: host.feedback == null
            ? null
            : () => DevFeedbackPage(provider: host.feedback!),
        missing: 'genrevibes_feedback',
      ),
    ];

    final adopted = entries.where((entry) => entry.build != null).length;

    return _DevAccessGuard(
        host: host,
        child: Scaffold(
          appBar: AppBar(title: const Text('Starter Kit Lab')),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 96),
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.only(bottom: 8, left: 4),
                child: Text(
                  '$adopted of ${entries.length} tools connected',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              for (final entry in entries) _EntryTile(entry: entry, host: host),
            ],
          ),
        ));
  }
}

class _Entry {
  const _Entry({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.build,
    this.missing,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;

  /// Null when the application has not wired this capability.
  final Widget Function()? build;

  /// What to adopt to enable it.
  final String? missing;
}

class _EntryTile extends StatelessWidget {
  const _EntryTile({required this.entry, required this.host});

  final DevToolsHost host;

  final _Entry entry;

  @override
  Widget build(BuildContext context) {
    final available = entry.build != null;
    final scheme = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 6),
      child: ListTile(
        enabled: available,
        leading: Icon(
          entry.icon,
          color: available ? scheme.primary : scheme.outline,
        ),
        title: Text(entry.title),
        subtitle: Text(
          available ? entry.subtitle : 'Not connected — needs ${entry.missing}',
          style: const TextStyle(fontSize: 11),
        ),
        trailing: available
            ? const Icon(Icons.chevron_right)
            : Icon(Icons.block, size: 16, color: scheme.outline),
        onTap: available
            ? () {
                KitUiTelemetry.action('kit_lab', 'open_section',
                    option: entry.id);
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    settings: RouteSettings(name: 'kit_lab_${entry.id}'),
                    builder: (_) =>
                        _DevAccessGuard(host: host, child: entry.build!()),
                  ),
                );
              }
            : null,
      ),
    );
  }
}

/// Rechecks access on every pushed Lab page, including revocation mid-session.
class _DevAccessGuard extends StatelessWidget {
  const _DevAccessGuard({required this.host, required this.child});
  final DevToolsHost host;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    if (!host.requireDeveloperAccess) return child;
    final access = host.developerAccess;
    return StreamBuilder<DeveloperAccess>(
      stream: access?.changes,
      initialData: access?.current,
      builder: (context, _) => access?.allows(DeveloperAction.diagnostics) ==
              true
          ? child
          : Scaffold(
              appBar: AppBar(title: const Text('Developer tools')),
              body: const Center(child: Text('Developer access is required.'))),
    );
  }
}
