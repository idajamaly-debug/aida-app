from pydantic import BaseModel, Field

class OnboardingProfile(BaseModel):
    name: str
    age: int = Field(ge=13, le=100)
    gender: str
    height_cm: float
    weight_kg: float
    goal: str
    experience: str
    sports_history: str
    training_location: str
    equipment: list[str]
    training_minutes: int
    health_limitations: list[str] = []
    training_frequency: int = Field(default=3, ge=0, le=14)
    strength_tests: dict[str, int] = {}
    language: str = "en"

class FitnessLevelResponse(BaseModel):
    level: str
    score: int
    rationale: list[str]
