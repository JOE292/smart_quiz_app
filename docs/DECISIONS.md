# Project Decisions (Smart Quiz App)

## Project setup

- Platform: Android only, Flutter
- Package ID: com.joe.smart_quiz_app
- Backend: Firebase (Auth, Firestore). No Cloud Functions, no Blaze plan
- State management: Riverpod
- Navigation: go_router
- Imports: use package:material_ui/material_ui.dart (not flutter/material.dart); the new Flutter template decouples Material into a package
- Workflow: small steps, plan first, I approve before any code is written; commit after every working step

## Architecture
- Feature-first folders; layers: screens -> providers -> repositories -> models
- Screens never touch Firestore directly; only repositories do
- Scoring lives behind a ScoringService so Cloud Functions could replace it later
- Local storage package is chosen in Phase 8

## Data model
- Classes with join codes (minimal): students join a teacher's class once
- Quiz has a `settings` map: showScoreImmediately, showCorrectAnswers, scheduledAt, dueAt
- Question has a `topic` field (powers "Topics to review")
- Session copies the quiz questions at start (snapshot), so later quiz edits never affect it
- Sessions have a joinCode; the QR encodes it, and manual code entry is the fallback (needed for emulator testing)
- Submissions are top-level, doc ID {sessionId}_{studentId}, so repeated syncs overwrite instead of duplicating
- Participants hold live status, answeredCount, lastSeen, pinStatus
- "Downloaded" label is a per-device local flag, not a Firestore field

## Behavior
- Offline: quiz cached on phone at join; every answer saved locally; auto-sync on reconnect
- Scoring: phone scores instantly and uploads raw answers; the teacher app recomputes the score from the raw answers. Student sees device score immediately, with sync status on S6
- Known limitation: answer key is on student phones (needed for offline scoring); state this in the report
- Teacher "Download for class": pre-caches the quiz on the teacher's device. Starting and joining a session still needs internet
- Timer: based on server `endsAt`; auto-submit at 0:00
- Live monitor presence: `lastSeen` heartbeat; "Offline" shown when it goes stale
- Screen pinning: Android confirmation required; if