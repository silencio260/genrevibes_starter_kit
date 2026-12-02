# Changelog

## 0.1.0-dev.1

- `daysSinceInstall` counts local calendar days, not 24-hour periods. An
  evening install opened the next morning is day 1, so `retention_day_1_returned`
  fires then; before, it stayed day 0 and later sessions that day were never
  checked, so most day-after returns went unreported or were reported a day
  late. Day-N targeting rules (onboarding tips, offers, rating window) now
  follow calendar days too.
- `recordSession()` now marks the first session of each day active and
  reports its milestone, so apps that stay alive across days (launchers)
  still report day-N returns on resume.
- Adds day 2, 4, 5 and 6 milestones (`retention_day_<n>_returned`), so
  days 1 to 7 have no gaps.

- Add `RetentionTracker`, `EngagementSnapshot`, `UserTargetingPolicy`, canonical
  `EngagementEvents`, the analytics observer, and legacy-key adoption.
