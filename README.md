# Kuku Wangu — Poultry Business Manager v2.0

## Included
- Responsive Swahili / English interface
- Daily morning/evening feeding log
- Flock movements (added, sold, lost) with calculated current flock
- Egg collection records
- Income and expense tracking in TZS
- Vaccination schedule and health diary
- Dashboard, monthly summaries and six-month charts
- CSV export and JSON backup/restore
- Dark mode and installable PWA/offline cache

## Preview on Android
Open the deployed HTTPS website in Chrome. Use the browser menu and choose **Add to Home screen** or **Install app** when available.

## Data and privacy
This build stores app data in this browser's localStorage. It does not upload data. Clearing browser storage can erase records. Use Settings → Download backup regularly. A backup JSON file can be restored from Settings.

## Cloud accounts and sync
`supabase_schema.sql` is a starter database schema. It is not connected to a live Supabase project. Cloud accounts and sync are not activated in this source package.

## Android APK
This package is a Progressive Web App source, not a signed APK.

## Important limitations
- Vaccination dates are reminders in the app; follow a qualified veterinarian or livestock officer.
- Browser notifications require HTTPS, browser permission and a supported platform. This build does not run a background notification scheduler.
- Cloud sync, secure login, multi-user access and signed APK packaging are not activated in this source package.
