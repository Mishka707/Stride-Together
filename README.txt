STRIDE TOGETHER — version 1
Different places. Same team.

TRY IT FIRST
Open index.html in a modern desktop browser. Local mode is ready immediately:
Settings > switch profiles, rename each one, set weekly goals, and make check-ins.
No real account or network is needed for local mode. The two profiles in local
mode exist only in that browser; they are NOT two connected phones/computers.

HOST IT LIKE BOOK HAVEN
1. Make a new GitHub repository (e.g. stride-together).
2. Extract the ZIP and upload the files at the repository root, not the ZIP.
   You need index.html, manifest.webmanifest, sw.js and both PNG icons.
   README.txt and setup.sql do not need to be publicly hosted.
3. GitHub Settings > Pages > Deploy from a branch > main > / (root) > Save.
4. Open the Pages URL on your devices. On iPhone, use Safari > Share > Add to
   Home Screen. On a desktop, bookmark it or install if the browser offers it.
   GitHub Pages hosts the code, NOT your private workout data. A public repo
   does not make the database public if the database policies are set correctly.
   Do not commit photos, backup JSON, account credentials or secret keys.

CONNECT TWO PEOPLE (optional, separate private database)
This is a first-version integration; it has not been exercised against a live
Supabase project. Use a new dedicated project and test with dummy entries first.
1. Create a project at https://supabase.com/ (free tier may be sufficient; check
   current limits/terms). In SQL Editor, open a new query, paste setup.sql, run once.
2. Authentication > Providers: ensure email/password sign-up is enabled. Keep
   email confirmation enabled if available. Confirm each email if required.
3. Find the project's HTTPS URL and publishable key (or legacy anon public key)
   in the project's Connect / API Keys settings. NEVER use a secret or service
   role key. Share the URL and publishable key with your partner privately.
4. On the hosted app, first person opens Settings > Set up private sync. Enter
   the URL, publishable key, personal email and password (8+ characters). Leave
   invite blank. Create account. If asked, confirm email then Sign in with same
   details. If a confirmation message redirects somewhere unexpected, reopen the
   hosted app manually. Once signed in, Settings displays the team invite code.
5. Second person opens same app on their own device, enters the same project URL
   and publishable key, uses their OWN email and password, and pastes the first
   person's invite code. Create account, confirm if needed, then sign in with the
   code again. Do not leave the invite field blank on the second person's first
   sign-in, or they will create a separate team.
6. Set both display names/goals. Make a dummy check-in from each device. Keep the
   page open for up to 20 seconds or tap Settings > Refresh. Verify both see the
   same two profiles and records. Delete dummy check-ins when done.
7. Test privacy with a third dummy account in a separate team: it should see
   only its own team; a third account cannot join a full team. Use the Supabase
   admin dashboard to remove test accounts if needed. Row-level policies are
   designed to limit reads to the caller's team and changes to their own record.

HOW THIS VERSION WORKS
- Personal active-day goals; one or multiple workouts on a day count as one day.
- Monday-start weeks use the calendar date entered by each person in their local
  timezone. A 0-day goal is an intentional rest week, not a failure.
- Team streak counts consecutive successful weeks, skipping fully resting weeks
  within the streak. Current unfinished week does not break last week's streak.
- Optional check-in photo, duration, notes, edits, deletion, cheering, nudges,
  monthly calendar, personal weekly wagers, and a streak-based treat target.
- Wagers are text only, not money transfers or automatically settled debts.
- Cloud changes require internet and update by polling, not push notifications.
  Offline cloud mode may show the last cached data; edits are not queued offline.
- Cloud and local preview data are separate. Each person has their own login.
- Photos are compressed and stored with workout records. This simple first
  version is suited to two users and modest photo use, not a large photo library.
  Local browser storage can fill up. Cloud requests grow as photo history grows.
- Export backups in Settings. Local backups can be restored in local mode; cloud
  export is a readable data copy, not an automatic cloud restore. Save backups
  somewhere private. Signing out removes the cached cloud data from that browser.
- Auth tokens and cached records live in browser storage; use your own device,
  strong unique passwords, and never share an invite publicly. Supabase project
  admins can access the data. This is not end-to-end encrypted.
- There is no in-app team transfer, password reset, account deletion, or invite
  rotation yet. Manage accounts through your Supabase dashboard if necessary.
- No background reminders, geolocation, wearable sync, or native widgets.
