# Discover K frontend

This is the main Flutter app. It contains the Discover K screens and uses
Supabase Auth for email/password sign-up, sign-in, and sign-out.

## Configure Supabase

1. Copy `.env.example` to `.env`.
2. Set `SUPABASE_URL` and `SUPABASE_PUBLISHABLE_KEY` in `.env`. Use the
   publishable key (or legacy anon key), never a service-role or secret key.
   The frontend config is bundled with the app and must contain public values
   only.
3. In Supabase, enable **Authentication → Providers → Email**. Configure email
   confirmation as desired. When confirmation is enabled, new users need to
   verify their email before signing in.
4. Run `supabase/profiles.sql` from the repository root in the Supabase SQL
   Editor if the profile table and sign-up trigger have not been set up yet.

## Run

From this directory:

```bash
flutter pub get
flutter run -d web-server --web-port 8080
```

Open `http://localhost:8080` in a browser. Keep the terminal running while
using the app; press `q` there to stop it. To use an Android emulator or device
instead, run `flutter run` after starting or connecting that device.

Sign-up creates the account in Supabase Auth and sends first name, last name,
and the selected dorm as user metadata for the `public.profiles` trigger. The
dorm dropdown options are read from the existing `public.dorms` enum through
the `get_dorm_options` database function. Users can bookmark the main section
pages; those bookmarks are stored in `public.saved_pages` and are visible only
to the signed-in user. Run `supabase/profiles.sql` again to create this table
and its row-level security policies. Passwords are managed only by Supabase
Auth.
