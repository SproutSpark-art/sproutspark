# SproutSpark Parent Dashboard — setup

The dashboard interface is committed in `index.html`. It uses Supabase Auth for parent email/password accounts and Supabase Postgres with Row Level Security (RLS) for child profiles and progress.

## 1. Create a free Supabase project
1. Create a project at https://supabase.com/.
2. In Project Settings → API, copy the Project URL and the publishable/anon client key.
3. In SQL Editor, run the complete script in `supabase-setup.sql`.
4. In Authentication → URL Configuration, add your GitHub Pages website URL to the allowed Site URL / Redirect URLs, for example `https://sproutspark-art.github.io/sproutspark/`.
5. In Authentication → Providers → Email, keep Email enabled. For production, keep email confirmation enabled.

## 2. Connect the website
In `index.html`, find the two constants near the Parent Dashboard script and replace:
- `YOUR_SUPABASE_PROJECT_URL` with your Project URL.
- `YOUR_SUPABASE_PUBLISHABLE_KEY` with the publishable/anon key.

The publishable/anon key is designed for browser use when RLS is correctly enabled. **Never** put a Supabase service-role or secret key in this public repository.

## 3. Test
1. Wait for GitHub Pages to publish the commit.
2. Open the website and go to Parent login.
3. Create a parent account and confirm the email if requested.
4. Sign in, add two or more child profiles, and select each profile to view its progress.
5. Test password reset and sign-out.

## Current scope and important limitations
- Parent email/password sign-up, sign-in, sign-out and password-reset UI are included.
- Multiple child profiles (nickname, age 3–10, learning-language preference) are supported.
- RLS policies restrict each parent to their own profiles and their children's progress.
- The dashboard can display game progress rows, but game completion tracking still needs to be connected to each game's completion event before real play activity will appear.
- The dashboard's controls are currently English. English, Bahasa Malaysia and Mandarin are available as a child's learning-language preference; full dashboard/game translation is a separate localization task.
- No payment/subscription processing or premium-content gating is included.
- Because SproutSpark is for children, collect as little personal information as possible. Use nicknames rather than full names, avoid collecting birth dates, photos, addresses or contact details, and have a parent manage the account. Review applicable Malaysian privacy and child-safety obligations before public launch.

## Security notes
- Do not disable RLS.
- Do not expose service-role/secret keys.
- The SQL grants no anonymous access to profile or progress tables.
