# FitDNA AI Coach

Premium AI-powered fitness coaching platform built as a Flutter mobile app and FastAPI backend.

## Project structure
- `docs/architecture.md` — full system architecture, scalability model, MVP flow, AI and vision readiness.
- `docs/database_design.sql` — PostgreSQL schema for users, profiles, body analysis, exercises, plans, progress, and subscriptions.
- `backend/app/main.py` — FastAPI application entry point.
- `backend/app/api/v1/routes.py` — MVP REST endpoints for health, onboarding fitness level, workout generation, nutrition, and body photo upload.
- `backend/app/services/fitness/` — fitness level calculation and rule-based MVP workout scaffolding.
- `backend/app/services/nutrition/` — calorie, macro, and culturally aware meal-plan scaffolding.
- `backend/app/services/ai/` — OpenAI-ready coach interface that does not fabricate AI output when no key is configured.
- `mobile/lib/` — Flutter feature-first source tree with theme, i18n, onboarding, body analysis, workout, nutrition, progress, subscription, settings, and shared widgets.
- `mobile/assets/i18n/` — JSON translations for English, Persian, Arabic, German, French, Spanish, and Turkish.


## Public web deployment on Vercel
1. Push this repository to GitHub/GitLab/Bitbucket.
2. Import the repository in Vercel as a new project.
3. Keep the root directory as the repository root. Vercel reads `vercel.json`, runs `cd mobile && bash scripts/vercel_build.sh`, and serves `mobile/build/web`.
4. After deployment, Vercel will provide a public URL such as `https://fitdna-ai-coach.vercel.app`. Direct URLs work because `vercel.json` rewrites every route to `/index.html`.

## Run backend
```bash
cd backend
python -m venv .venv
. .venv/bin/activate
pip install -e .
uvicorn app.main:app --reload
```

## Run mobile
```bash
cd mobile
flutter pub get
flutter run
```

## MVP status
This repository includes the first production-oriented MVP foundation: architecture docs, database schema, backend API contracts, fitness-level engine, AI-provider abstraction, body-analysis upload placeholder, nutrition planner, Flutter premium UI shell, and global i18n/RTL-ready localization assets.
