# Report Tracker

This prototype now supports two modes:

- Local mode: uses browser local storage only
- Cloud mode: uses Supabase for shared team data and live updates

## Turn On Shared Live Data

1. Create a Supabase project.
2. Run the SQL in `supabase-schema.sql` in the Supabase SQL editor.
3. Copy `config.example.js` to `config.js`.
4. Paste your project URL and anon key into `config.js`.
5. Open `index.html`.

When `config.js` contains a valid Supabase URL and anon key, the app will:

- read reports from Supabase
- write add/edit/delete/reassign changes to Supabase
- sync team member changes to Supabase
- subscribe to live updates so other users see changes automatically

## Vercel

This is still a static frontend, so it can be hosted on Vercel as a static site.

Files to deploy:

- `index.html`
- `config.js`

For your team, the safest production version would be:

- keep Supabase for shared data
- host the frontend on Vercel
- later add authentication and tighter row-level security
# report-tracker
