from app.schemas.profile import OnboardingProfile, FitnessLevelResponse

EXPERIENCE_SCORE = {"beginner": 0, "intermediate": 25, "advanced": 40}
HISTORY_SCORE = {"never trained": 0, "less than 6 months": 8, "6 months to 2 years": 18, "more than 2 years": 30}

def calculate_fitness_level(profile: OnboardingProfile) -> FitnessLevelResponse:
    """Score experience, history, frequency, and strength tests without overstating capability."""
    score = 0
    rationale: list[str] = []
    exp = profile.experience.lower()
    history = profile.sports_history.lower()
    score += EXPERIENCE_SCORE.get(exp, 0); rationale.append(f"Experience contributes {EXPERIENCE_SCORE.get(exp, 0)} points.")
    score += HISTORY_SCORE.get(history, 0); rationale.append(f"Sports history contributes {HISTORY_SCORE.get(history, 0)} points.")
    frequency_points = min(profile.training_frequency * 4, 20)
    score += frequency_points; rationale.append(f"Training frequency contributes {frequency_points} points.")
    strength_points = min(sum(profile.strength_tests.values()) // 10, 10) if profile.strength_tests else 0
    score += strength_points; rationale.append(f"Strength tests contribute {strength_points} points.")
    level = "Beginner" if score < 35 else "Intermediate" if score < 70 else "Advanced"
    return FitnessLevelResponse(level=level, score=score, rationale=rationale)
