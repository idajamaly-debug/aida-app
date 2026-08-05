from app.schemas.profile import OnboardingProfile
from app.services.fitness.level_engine import calculate_fitness_level


def test_beginner_profile_scores_beginner():
    profile = OnboardingProfile(
        name="Mina",
        age=29,
        gender="female",
        height_cm=165,
        weight_kg=68,
        goal="Weight loss",
        experience="Beginner",
        sports_history="Never trained",
        training_location="Home",
        equipment=["None"],
        training_minutes=30,
        training_frequency=2,
        language="en",
    )

    result = calculate_fitness_level(profile)

    assert result.level == "Beginner"
    assert result.score < 35
