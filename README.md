# Jobinja Mobile App

A Flutter-based, Persian-language job-search app inspired by Jobinja. This educational project recreates a job seeker's core experience with a right-to-left Material interface and an in-memory mock API. It is not an official Jobinja application or connected to live job listings.

## Features

- Sign in and create a local demo account.
- Browse jobs and search by title, company, or skill; filter by location and contract type.
- View job descriptions, salary, experience level, remote-work availability, and required skills.
- Browse company profiles and their job openings.
- Simulate applying for a job and view submitted applications from the profile.

## Screenshots

<p align="center">
  <img src="docs/screenshots/login.png" width="230" alt="Login screen" />
  <img src="docs/screenshots/signup.png" width="230" alt="Signup screen" />
  <img src="docs/screenshots/job-search.png" width="230" alt="Job search screen" />
</p>
<p align="center">
  <img src="docs/screenshots/location-filter.png" width="230" alt="Location filter" />
  <img src="docs/screenshots/contract-filter.png" width="230" alt="Contract type filter" />
  <img src="docs/screenshots/job-details.png" width="230" alt="Job details" />
</p>
<p align="center">
  <img src="docs/screenshots/company.png" width="230" alt="Company profile" />
</p>

## Architecture

The project uses a Model–View–Presenter (MVP) organization with a separate API service abstraction.

| Directory | Responsibility |
| --- | --- |
| `lib/models/` | Users, jobs, companies, and API responses |
| `lib/views/` | Flutter screens and UI |
| `lib/presenters/` | Authentication, job, company, and profile logic |
| `lib/services/` | Mock API, HTTP service stub, and session management |
| `assets/` | Images and Persian fonts |
| `test/` | Widget smoke test |

## Run locally

Install Flutter with Dart 3.4 or newer (compatible with the SDK constraint in `pubspec.yaml`), and configure an Android emulator or device.

```bash
flutter pub get
flutter run
```

The mock service is enabled by default (`Constants.useMockApi`). Demo login: `demo1@example.com` / `demo-pass-123`. The HTTP service is a stub, not a production backend. Job applications and accounts are simulated in memory; no real applications are submitted.

```bash
flutter test
```

**Built with:** Flutter · Dart · Material Design 3 · MVP

*Educational project. Jobinja branding is used for demonstration; no affiliation is implied.*
