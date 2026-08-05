from typing import TYPE_CHECKING, Protocol

if TYPE_CHECKING:
    from app.schemas.profile import FitnessLevelResponse


class FitnessProfileLike(Protocol):
    experience: str
    sports_history: str
    training_frequency: int
    strength_tests: dict[str, int]


EXPERIENCE_SCORE = {"beginner": 0, "intermediate": 25, "advanced": 40}
HISTORY_SCORE = {"never trained": 0, "less than 6 months": 8, "6 months to 2 years": 18, "more than 2 years": 30}


def calculate_fitness_level(profile: FitnessProfileLike) -> dict[str, object]:
    """Score experience, history, frequency, and strength tests without overstating capability.

    The service accepts any object with the required profile attributes. That keeps the
    core domain engine testable without FastAPI/Pydantic while API schemas remain the
    runtime validation boundary.
    """
    score = 0
    rationale: list[str] = []
    exp = profile.experience.lower()
    history = profile.sports_history.lower()
    experience_points = EXPERIENCE_SCORE.get(exp, 0)
    history_points = HISTORY_SCORE.get(history, 0)
    score += experience_points
    rationale.append(f"Experience contributes {experience_points} points.")
    score += history_points
    rationale.append(f"Sports history contributes {history_points} points.")
    frequency_points = min(profile.training_frequency * 4, 20)
    score += frequency_points
    rationale.append(f"Training frequency contributes {frequency_points} points.")
    strength_points = min(sum(profile.strength_tests.values()) // 10, 10) if profile.strength_tests else 0
    score += strength_points
    rationale.append(f"Strength tests contribute {strength_points} points.")
    level = "Beginner" if score < 35 else "Intermediate" if score < 70 else "Advanced"
    return {"level": level, "score": score, "rationale": rationale}
