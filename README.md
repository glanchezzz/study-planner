# Study Planner

A local Rails workspace for organizing subjects, assignment deadlines, and focused study sessions.

This first trial is **single-user and local only**, with no authentication. Do not expose it publicly or store sensitive coursework in a shared deployment.

## Run

Ruby 3.3.5, Rails 8.1, SQLite. In Ubuntu/WSL:

```sh
cd /mnt/e/git/portfolio/projects/study-planner
rbenv exec bundle check
rbenv exec bin/rails db:prepare
rbenv exec bin/rails server -b 127.0.0.1 -p 3101
```

Open http://localhost:3101. If dependencies are missing, use `bundle config set --local path vendor/bundle` before `bundle install`; never change the global Ruby or shared gems.

```sh
rbenv exec bin/rails test
rbenv exec bin/rails zeitwerk:check
```

## Trial features

- Add subjects and assignments with deadlines and notes.
- Filter pending, completed, overdue, and this-week work.
- Complete and reopen assignments; repeated completion preserves its original timestamp.
- Log dated sessions with whole-minute durations from 1 to 720 minutes.
- See current-week minutes (Monday–Sunday) and your five most recent sessions.
- Invalid form submissions keep entered values and return validation feedback.
- Responsive layout, explicit field labels, request-forgery protection, and a strict content-security policy.

## Demo data

```sh
DEMO_DATA=1 rbenv exec bin/rails db:seed
```

All sample subjects, assignments, and sessions are fictional. Repeating the seed on the same date does not duplicate them. The default seed does nothing unless DEMO_DATA=1.

## Verification and boundaries

The trial suite passes 12 tests with 59 assertions, including assignment workflows, deadline filtering, invalid-input preservation, safe notes rendering, date/duration bounds, weekly boundaries, and association protection.

Rails eager loading and asset compilation are also checked. This is source code for a local trial, not a public hosted service. Authentication, account isolation, assignment editing/deletion, study targets, and export remain future work in BACKLOG.md. There is no external API, mail delivery, or paid service dependency.

Run `bin/rails assets:clobber` after manually precompiling assets before returning to development CSS edits. SQLite databases, credentials keys, and local installed dependencies are excluded from Git. The Docker scaffold is not a verified deployment configuration.

## Visual direction

Study Room uses a notebook-inspired workspace: an ink-colored navigation rail, serif headings, paper surfaces, a seven-day deadline overview, and a dedicated focus log. The compact statistics row and coursework list keep the app distinct from the job application tracker's dashboard.
