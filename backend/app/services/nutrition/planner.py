from typing import Protocol


class ProfileLike(Protocol):
    age: int
    height_cm: float
    weight_kg: float
    goal: str
    language: str
    health_limitations: list[str]


def calculate_nutrition_plan(profile: ProfileLike, culture: str = "international") -> dict:
    bmr = 10 * profile.weight_kg + 6.25 * profile.height_cm - 5 * profile.age + 5
    calories = int(bmr * 1.45)
    if profile.goal.lower() == "weight loss":
        calories -= 350
    elif profile.goal.lower() == "muscle building":
        calories += 250
    protein = int(profile.weight_kg * 1.8)
    return {
        "culture": culture,
        "calories": calories,
        "macros": {"protein_g": protein, "fat_g": int(calories * 0.25 / 9), "carbs_g": int((calories - protein * 4 - calories * 0.25) / 4)},
        "meals": [
            {"type": "breakfast", "options": ["eggs", "Greek yogurt", "Persian omelette"]},
            {"type": "lunch", "options": ["grilled chicken", "fish", "beans with rice"]},
            {"type": "dinner", "options": ["lean protein salad", "kebab with vegetables", "lentil stew"]},
            {"type": "snack", "options": ["fruit", "nuts", "doogh with herbs"]},
        ],
    }
