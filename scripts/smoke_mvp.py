from pathlib import Path
from types import SimpleNamespace
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "backend"))

from app.services.fitness.level_engine import calculate_fitness_level
from app.services.fitness.workout_generator import build_mvp_workout
from app.services.nutrition.planner import calculate_nutrition_plan

profile = SimpleNamespace(
    name="Sara",
    age=31,
    gender="female",
    height_cm=168,
    weight_kg=70,
    goal="Weight loss",
    experience="Intermediate",
    sports_history="6 months to 2 years",
    training_location="Gym",
    equipment=["Dumbbells", "Full gym equipment"],
    training_minutes=45,
    health_limitations=["Knee pain"],
    training_frequency=4,
    strength_tests={"pushups": 20, "squats": 40},
    language="en",
)

level = calculate_fitness_level(profile)
workout = build_mvp_workout(profile, str(level["level"]))
nutrition = calculate_nutrition_plan(profile, culture="iranian")
print({"fitness_level": level, "first_workout_day": workout["weekly_plan"][0], "nutrition": nutrition})
