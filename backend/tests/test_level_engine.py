from types import SimpleNamespace

from app.services.fitness.level_engine import calculate_fitness_level


def test_beginner_profile_scores_beginner():
    profile = SimpleNamespace(
        experience="Beginner",
        sports_history="Never trained",
        training_frequency=2,
        strength_tests={},
    )

    result = calculate_fitness_level(profile)

    assert result["level"] == "Beginner"
    assert result["score"] < 35


def test_advanced_profile_scores_advanced():
    profile = SimpleNamespace(
        experience="Advanced",
        sports_history="More than 2 years",
        training_frequency=5,
        strength_tests={"pushups": 50, "squats": 80},
    )

    result = calculate_fitness_level(profile)

    assert result["level"] == "Advanced"
    assert result["score"] >= 70
