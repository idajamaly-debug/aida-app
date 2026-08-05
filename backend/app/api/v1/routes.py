from fastapi import APIRouter, UploadFile, File
from app.schemas.profile import OnboardingProfile
from app.services.fitness.level_engine import calculate_fitness_level
from app.services.fitness.workout_generator import build_mvp_workout
from app.services.nutrition.planner import calculate_nutrition_plan

router = APIRouter(prefix="/api/v1")

@router.get("/health")
def health() -> dict:
    return {"status": "ok", "service": "FitDNA AI Coach"}

@router.post("/onboarding/fitness-level")
def fitness_level(profile: OnboardingProfile):
    return calculate_fitness_level(profile)

@router.post("/workouts/generate")
def generate_workout(profile: OnboardingProfile):
    level = calculate_fitness_level(profile)["level"]
    return build_mvp_workout(profile, level)

@router.post("/nutrition/generate")
def generate_nutrition(profile: OnboardingProfile, culture: str = "international"):
    return calculate_nutrition_plan(profile, culture)

@router.post("/body-analysis/upload")
async def upload_body_photos(front: UploadFile = File(...), side: UploadFile = File(...), back: UploadFile = File(...)):
    return {
        "status": "pending_ai_analysis",
        "photos": {"front": front.filename, "side": side.filename, "back": back.filename},
        "message": "Photos received. Vision analysis provider is intentionally not mocked in MVP.",
    }
