CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

CREATE TABLE users (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  email TEXT UNIQUE NOT NULL,
  full_name TEXT NOT NULL,
  auth_provider TEXT NOT NULL DEFAULT 'email',
  preferred_language TEXT NOT NULL DEFAULT 'en',
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE user_profiles (
  user_id UUID PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
  age INT NOT NULL CHECK (age BETWEEN 13 AND 100),
  gender TEXT NOT NULL,
  height_cm NUMERIC(5,2) NOT NULL,
  weight_kg NUMERIC(5,2) NOT NULL,
  goal TEXT NOT NULL,
  experience TEXT NOT NULL,
  sports_history TEXT NOT NULL,
  location TEXT NOT NULL,
  equipment TEXT[] NOT NULL DEFAULT '{}',
  training_minutes INT NOT NULL,
  health_limitations TEXT[] NOT NULL DEFAULT '{}',
  training_frequency INT NOT NULL DEFAULT 3,
  strength_tests JSONB NOT NULL DEFAULT '{}',
  fitness_level TEXT NOT NULL,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE body_analysis_requests (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  front_photo_url TEXT,
  side_photo_url TEXT,
  back_photo_url TEXT,
  status TEXT NOT NULL DEFAULT 'pending_ai_analysis',
  provider_payload JSONB NOT NULL DEFAULT '{}',
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE exercises (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name TEXT NOT NULL,
  description TEXT NOT NULL,
  muscle_group TEXT NOT NULL,
  difficulty TEXT NOT NULL,
  technique TEXT NOT NULL,
  common_mistakes TEXT NOT NULL,
  video_url TEXT,
  equipment TEXT[] NOT NULL DEFAULT '{}'
);

CREATE TABLE workout_plans (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  language TEXT NOT NULL,
  goal TEXT NOT NULL,
  plan JSONB NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE nutrition_plans (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  culture TEXT NOT NULL,
  calories INT NOT NULL,
  macros JSONB NOT NULL,
  meals JSONB NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE progress_logs (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  weight_kg NUMERIC(5,2),
  measurements JSONB NOT NULL DEFAULT '{}',
  workout_completed BOOLEAN NOT NULL DEFAULT FALSE,
  strength_metrics JSONB NOT NULL DEFAULT '{}',
  photo_urls TEXT[] NOT NULL DEFAULT '{}',
  logged_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE subscriptions (
  user_id UUID PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
  tier TEXT NOT NULL CHECK (tier IN ('free','premium','vip')),
  status TEXT NOT NULL DEFAULT 'active',
  current_period_end TIMESTAMPTZ
);
