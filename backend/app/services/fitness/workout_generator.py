from app.schemas.profile import OnboardingProfile

BASE_EXERCISES = [
    {"name": "Goblet Squat", "target_muscle": "Legs", "sets": 3, "reps": "10-12", "rest_seconds": 75, "difficulty": "Beginner"},
    {"name": "Dumbbell Press", "target_muscle": "Chest", "sets": 3, "reps": "8-12", "rest_seconds": 90, "difficulty": "Intermediate"},
    {"name": "Resistance Band Row", "target_muscle": "Back", "sets": 3, "reps": "12-15", "rest_seconds": 60, "difficulty": "Beginner"},
]

def build_mvp_workout(profile: OnboardingProfile, fitness_level: str) -> dict:
    return {
        "status": "rule_based_mvp",
        "language": profile.language,
        "fitness_level": fitness_level,
        "weekly_plan": [
            {"day": 1, "focus": "Chest + Shoulder + Core", "exercises": BASE_EXERCISES[1:]},
            {"day": 2, "focus": "Lower Body + Mobility", "exercises": [BASE_EXERCISES[0]]},
            {"day": 3, "focus": "Back + Conditioning", "exercises": [BASE_EXERCISES[2], BASE_EXERCISES[0]]},
        ],
        "safety_notes": profile.health_limitations,
    }
