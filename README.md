# Study Buddy

An AI study buddy built with Serverpod (Dart backend) and Flutter. Paste your notes or a question and get a structured answer from Google Gemini.

## Tech stack
- Serverpod 4.2.0 backend with PostgreSQL (Docker)
- Flutter web app (runs in Edge or Chrome)
- Google Gemini API

## Setup
1. Install Flutter, Docker Desktop, and the Serverpod CLI:
   ```
   dart pub global activate serverpod_cli
   ```
2. Get a free Gemini API key at https://aistudio.google.com/apikey
3. In `my_app_server/config/`, copy `passwords.example.yaml` to `passwords.yaml` and set `geminiKey` to your key.

## Run
Terminal 1 (server):
```
cd my_app_server
docker compose up --detach
dart bin/main.dart --apply-migrations
```

Terminal 2 (app):
```
cd my_app_flutter
flutter run -d edge
```

## Project structure
- `my_app_server/`: backend, including the AI endpoint in `lib/src/endpoints/study_endpoint.dart`
- `my_app_flutter/`: Flutter UI
- `my_app_client/`: generated client code
