# Screens (from low-fi wireframes)

## Teacher
- T1 Quiz dashboard: list of quizzes (title, question count, status Draft/Downloaded), "+ New quiz", bottom nav (Quizzes, Sessions, Reports)
- T2 Quiz editor: title, time limit (minutes), questions with 4 options each, "+ Add question", "Save draft", "Download for class"
- T3 Start session: pick quiz, QR code for this session, "Joined: x / total", "Start quiz"
- T4 Live monitor: countdown timer, "Submitted x / total", per-student status (Done, In progress, Offline pending sync), "End session"
- T5 Results: average score %, score distribution chart, "Topics to review", student list with scores, "Back to quizzes"

## Student
- S1 Home: reminders (e.g. quiz due tomorrow), upcoming quizzes, past results, "Scan QR to join"
- S2 Scan QR: camera view, "Cancel"
- S3 Join and pin screen: quiz title, duration, question count, "Waiting for teacher to start", Android screen-pin confirmation, "Start"
- S4 Timed quiz: "Q3 of 10" and countdown, question, options A-D, Back/Next
- S5 Offline state: same as S4 plus banner "Offline: answers saved on this phone", "Will sync when connection returns", "Submit"
- S6 Results: score (e.g. 8/10), feedback per teacher settings, sync status, "Done"

## Flows
- Teacher: log in -> dashboard -> create/edit quiz -> download before class -> start session -> QR generated -> live monitor -> results
- Student online: log in -> home -> scan QR -> join (quiz saved to phone) -> pin prompt -> timed quiz -> auto-score -> results
- Student offline: connection lost -> answers saved locally, banner -> keep answering and submit -> connection returns -> auto-sync -> score appears in teacher results
- Live monitoring covers connected devices only; offline answers appear after sync.