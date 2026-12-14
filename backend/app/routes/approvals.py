from fastapi import APIRouter, HTTPException
from pydantic import BaseModel

router = APIRouter(tags=["approvals"])

class ApprovalDecision(BaseModel):
    approved: bool

@router.post("/approvals/{approval_id}/decision")
def decide_approval(approval_id: str, payload: ApprovalDecision):
    # TODO: persist decision after authentication and ownership verification.
    # This endpoint does NOT authorize or execute a provider call yet.
    raise HTTPException(
        status_code=501,
        detail="Approval workflow is not implemented in this P0 skeleton."
    )
