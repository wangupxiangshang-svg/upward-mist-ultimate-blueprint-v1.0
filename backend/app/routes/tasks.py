from uuid import uuid4
from fastapi import APIRouter
from pydantic import BaseModel, Field

router = APIRouter(tags=["tasks"])

class TaskCreate(BaseModel):
    title: str = Field(min_length=1, max_length=200)
    input_text: str | None = None

@router.post("/tasks")
def create_task(payload: TaskCreate):
    # TODO: replace in-memory response with authenticated database persistence.
    return {
        "id": str(uuid4()),
        "title": payload.title,
        "status": "draft",
        "implementation": "SKELETON_NOT_PERSISTED"
    }
