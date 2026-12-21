PROJECT PROPOSAL 

Smart Quiz App 

A Live Classroom Quiz and Assessment System 

 

1. Introduction 

Mobile technology creates opportunities to make teaching and learning more interactive and accessible. However, teachers in high schools and tutoring centres may spend considerable time preparing classroom quizzes, distributing questions, collecting answers, and evaluating student performance. 

The proposed Smart Quiz App is a mobile-based classroom assessment system for teachers and students. Teachers will be able to create and manage quizzes, start classroom sessions, and monitor participation and results. Students will join a session by scanning a QR code with their smartphone cameras, complete timed quizzes, and view their results according to the assessment settings. 

The system will also support quiz preparation and offline assessment workflows. Quiz content can be prepared and downloaded by the teacher before class. Student responses will be stored locally when connectivity is unavailable and synchronized with the central system when an internet connection returns. The application will also use Android screen pinning and mobile notifications to support the assessment process. 

2. Problem Statement 

Teachers in high schools and tutoring centres need practical ways to conduct classroom assessments, collect student responses, and understand learning outcomes. Traditional assessment methods can require printed materials, manual answer collection, and time-consuming grading. These processes may delay results and make it harder for teachers to review the performance of an entire class. 

Digital assessments can also be interrupted by unreliable internet connectivity. If responses are not saved safely on students’ devices, a connection failure may interrupt a quiz or result in lost work. Teachers therefore need a system that supports classroom participation, efficient assessment management, and reliable handling of student responses both online and during temporary connectivity loss. 

This project proposes a mobile classroom quiz and assessment system that uses QR-code session access, automated scoring, teacher monitoring, offline response storage, and later synchronization to address these needs. 

3. General Objective 

To design and develop a mobile-based classroom quiz and assessment system that enables teachers to conduct and manage interactive quizzes, monitor student participation and performance, and support reliable assessment through offline response storage and synchronization. 

4. Specific Objectives 

1. To develop a mobile application with separate teacher and student functionalities. 

2. To enable teachers to create, edit, manage, and prepare quizzes for classroom sessions. 

3. To generate session-specific QR codes that allow students to join classroom quizzes. 

4. To implement timed quiz sessions with automatic answer evaluation and scoring. 

5. To provide teachers with a dashboard for monitoring student participation and results during connected sessions. 

6. To allow teachers to download quiz content to their devices before class and make the prepared quiz available for the session. 

7. To store students’ answers locally when an internet connection is unavailable and synchronize them when connectivity is restored. 

8. To integrate Android screen pinning through a Flutter platform channel to help keep students within the quiz application during timed assessments. 

9. To send mobile notifications reminding students about upcoming quiz deadlines and scheduled assessments. 

10. To provide assessment summaries that help teachers review student performance and identify topics that may require further attention. 

5. Description of the Proposed System 

The Smart Quiz App will connect teachers and students through classroom quiz sessions. The system will include the following main components: 

A. Teacher Module 

Teachers will be able to create and edit quizzes, add questions and answer options, set time limits, and prepare quizzes for classroom use. Before class, a teacher will be able to download the prepared quiz content to the device. When starting a session, the application will generate a QR code linked to that specific session. During a connected session, the teacher will be able to monitor student participation and submitted responses through a dashboard. After the session, the teacher will be able to review scores and assessment summaries. 

B. Student Module 

Students will be able to access the application, scan the teacher’s session QR code using their smartphone cameras, and join the corresponding quiz. They will answer questions within the allocated time and submit their responses through the application. The system will calculate scores automatically and display results or feedback according to the teacher’s assessment settings. 

C. Offline Functionality and Data Synchronization 

The teacher will download the prepared quiz content before class. When students join the session while connected, the quiz content will be made available on their devices so the assessment can continue if connectivity is interrupted. Student responses and progress will be saved locally on each student’s phone. When connectivity is restored, the application will synchronize the stored responses with the central database and update the corresponding results. Real-time teacher monitoring will be available while devices are connected; responses recorded offline will appear in the teacher’s results after synchronization. 

D. Mobile Device Integration 

During timed assessments, the application will request Android screen pinning functionality through a Flutter platform channel to help maintain a focused quiz environment. Screen pinning is an Android operating-system feature and may require user confirmation on the device. The application will also use mobile notifications to remind students about upcoming quiz deadlines and scheduled assessments. 

6. Main Features of the Application 

• User Authentication: Allows teachers and students to access the system through their accounts. 

• Role-Based Access: Provides different functions for teachers and students. 

• Quiz Creation and Management: Allows teachers to create, edit, and prepare quizzes with questions, answer options, and time limits. 

• Quiz Download Before Class: Allows teachers to download prepared quiz content to their devices before a classroom session. 

• QR Code Generation: Generates a unique QR code for each classroom quiz session. 

• QR Code Scanning: Uses the smartphone camera to let students join the correct quiz session. 

• Timed Quiz Sessions: Enforces the configured time limit for classroom assessments. 

• Automatic Scoring: Evaluates submitted answers and calculates student scores. 

• Live Teacher Dashboard: Shows student participation and submitted results during connected sessions. 

• Offline Answer Storage: Saves student responses locally when internet connectivity is unavailable. 

• Automatic Data Synchronization: Sends locally stored responses to the central database when connectivity returns. 

• Android Screen Pinning: Invokes Android screen pinning through a Flutter platform channel during timed assessments. 

• Mobile Notifications: Reminds students about upcoming quiz deadlines and scheduled assessments. 

• Results and Performance Reports: Displays scores and assessment summaries for teachers and students. 

7. Target Users 

The initial target users will be: 

• High school teachers who conduct classroom quizzes and need to prepare assessments, monitor participation, and review student results. 

• High school students who participate in classroom assessments using their smartphones. 

Tutoring centres may also use the system for practice assessments. However, the initial development will focus on high school classroom teachers and students to keep the project directed toward one primary educational setting. 

8. Project Scope 

The project will focus on developing an Android-oriented mobile classroom quiz and assessment system using Flutter, supported by a backend service and central database. The initial implementation will include teacher and student accounts, role-based access, quiz creation and preparation, QR-code-based session joining, timed assessments, automatic scoring, and a teacher dashboard for connected sessions. 

The system will allow teachers to download prepared quiz content before class. Student devices will store responses locally when connectivity is unavailable and synchronize them with the central database when a connection is restored. Live monitoring will operate when the teacher and student devices are connected; offline responses will be visible after synchronization. The application will also integrate Android screen pinning through a Flutter platform channel and mobile notifications for quiz deadlines. 

The initial implementation will not include: 

• Artificial intelligence-based question generation. 

• Video conferencing or live online classes. 

• Integration with external learning management systems. 

• Advanced predictive analytics for student performance. 

• Online payment or subscription management. 

• iOS-specific screen-pinning functionality. 

These items may be considered for future development but are outside the scope of the initial project. 

9. Expected Outcomes 

At the end of the project, the team expects to deliver a functional mobile classroom assessment application that: 

1. Allows teachers to create, prepare, and manage classroom quizzes. 

2. Allows students to join quiz sessions by scanning QR codes. 

3. Supports timed assessments and automatic scoring. 

4. Provides teachers with participation and result information during connected sessions. 

5. Allows teachers to download quiz content before class. 

6. Stores student responses locally during connectivity loss and synchronizes them when internet access returns. 

7. Integrates Android screen pinning and mobile notifications. 

8. Provides assessment results and summaries that support classroom review. 

The completed system is expected to reduce the manual effort involved in classroom quiz administration and provide a more organized way to conduct assessments and review student performance. 

10. Interview Questions 

The following questions will be used to gather requirements from high school teachers and students. They focus on specific past experiences and current assessment processes rather than asking participants to imagine features or design the application. 

Questions for Teachers 

1. How did you prepare and distribute your most recent classroom quiz? 

2. How did you grade your most recent classroom quiz, and how long did the process take? 

3. How did you identify which students understood the lesson and which needed additional support during your most recent assessment? 

4. How did you collect and organize students’ answers in your most recent quiz? 

5. How were student participation and answer submissions managed during your most recent classroom quiz? 

6. How did you record and review the results of your most recent classroom quiz? 

7. How did you inform students about the most recent quiz deadline or scheduled assessment? 

Questions for Students 

8. How did you receive the questions and submit your answers in your most recent classroom quiz? 

9. When did an internet connection last interrupt an academic activity on your phone, and what happened? 

10. When did you receive the results or feedback from your most recent classroom quiz, and how were they shared? 