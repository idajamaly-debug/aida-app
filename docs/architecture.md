# FitDNA AI Coach Architecture

FitDNA AI Coach is a premium AI-powered fitness platform composed of a Flutter mobile client, a FastAPI backend, PostgreSQL storage, and provider-agnostic AI service interfaces.

## System components
- **Mobile app (`mobile/`)**: Flutter/Dart app with feature-first modules, premium dark UI, onboarding, body-photo upload flow, workout, nutrition, progress, subscription, and settings screens.
- **Backend (`backend/`)**: FastAPI REST API with layered modules for API routes, schemas, models, services, database access, and app configuration.
- **Database**: PostgreSQL stores users, onboarding profiles, body analysis requests/results, exercise library entries, workout plans, nutrition plans, progress logs, subscriptions, and localization metadata.
- **AI layer**: `AIClient` defines safe text-generation contracts. `OpenAICoachClient` is wired for production API use, while deterministic domain services return structured placeholders when AI is not configured. This avoids fake AI results.
- **Computer vision readiness**: Body and form-analysis services persist uploaded photo metadata and create pending analysis jobs for future pose/body composition providers.
- **Internationalization**: Mobile translations live in JSON files under `mobile/assets/i18n`. Backend stores `preferred_language` and passes language/culture into AI prompts.

## MVP flow
1. User selects language and completes onboarding.
2. Backend calculates fitness level from experience, training history, frequency, and strength-test scores.
3. User can submit body photos; backend creates an analysis request marked `pending_ai_analysis`.
4. User requests a weekly workout plan; backend uses profile, goals, equipment, limitations, language, and optional body analysis.
5. User can request nutrition targets and culturally appropriate meal scaffolds.
6. Mobile dashboard shows plan, progress, premium tiers, and settings.

## Scalability principles
- Stateless API services deploy horizontally behind a load balancer.
- PostgreSQL uses UUID primary keys, JSONB for provider payloads, and indexed foreign keys.
- Heavy AI/vision jobs should move to a queue worker such as Celery/RQ with object storage for photos.
- AI providers are hidden behind interfaces so OpenAI, vision models, or regional nutrition engines can be swapped independently.
