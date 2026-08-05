from abc import ABC, abstractmethod
from app.core.config import get_settings

class AIClient(ABC):
    @abstractmethod
    async def generate_coaching_json(self, prompt: str, language: str) -> dict:
        """Return provider JSON for personalized coaching in the requested language."""

class OpenAICoachClient(AIClient):
    async def generate_coaching_json(self, prompt: str, language: str) -> dict:
        settings = get_settings()
        if not settings.openai_api_key:
            return {"status": "ai_not_configured", "message": "Set OPENAI_API_KEY to enable personalized AI generation."}
        from openai import AsyncOpenAI
        client = AsyncOpenAI(api_key=settings.openai_api_key)
        response = await client.responses.create(
            model="gpt-4.1-mini",
            input=f"Respond in {language}. Return strict JSON. {prompt}",
        )
        return {"status": "generated", "raw_text": response.output_text}
