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
