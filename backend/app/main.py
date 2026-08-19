from uuid import uuid4

from fastapi import FastAPI, File, HTTPException, UploadFile
from fastapi.middleware.cors import CORSMiddleware

from app.config import get_settings
from app.db import check_database
from app.schemas import (
    HealthResponse,
    MedicationCandidate,
    OcrResult,
    PackagingAssessment,
    SafetyResult,
    ScanResponse,
    ScheduleCheck,
)

settings = get_settings()

app = FastAPI(
    title="MedGuard API",
    description="Medication safety assistant API scaffold.",
    version="0.1.0",
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=settings.cors_origin_list,
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


@app.get("/health", response_model=HealthResponse)
def health() -> HealthResponse:
    try:
        database_connected = check_database()
    except Exception as exc:
        raise HTTPException(status_code=503, detail=f"Database unavailable: {exc}") from exc

    return HealthResponse(
        status="ok" if database_connected else "error",
        database="connected" if database_connected else "unavailable",
        app=settings.app_name,
    )


@app.post("/scan", response_model=ScanResponse)
async def scan_medication(photo: UploadFile | None = File(default=None)) -> ScanResponse:
    _ = photo
    return ScanResponse(
        scan_id=str(uuid4()),
        status="completed",
        medication=MedicationCandidate(
            name="Metformin",
            strength="500 mg",
            form="tablet",
            manufacturer="Mock Pharma Ltd.",
            confidence=0.94,
        ),
        ocr=OcrResult(
            extracted_text="METFORMIN 500 MG TABLETS\nBatch: MTF2401\nExp: 2027-12",
            batch_number="MTF2401",
            expiry_date="2027-12",
            confidence=0.89,
        ),
        packaging=PackagingAssessment(
            degraded=False,
            blur_score=132.6,
            issues=[],
        ),
        schedule_check=ScheduleCheck(
            patient_id="patient-001",
            expected_medication="Metformin 500 mg",
            due_window="08:00-10:00",
            matched_schedule=True,
            warnings=[],
        ),
        safety_result=SafetyResult(
            level="safe",
            can_take=True,
            summary="The scanned medicine appears to match the current mock schedule and no packaging degradation was flagged.",
            actions=[
                "Confirm the patient name before administration.",
                "Take one tablet with food as scheduled.",
            ],
        ),
        voice_text=(
            "Safety check complete. This appears to be Metformin 500 milligrams. "
            "It matches the morning schedule, and the package quality looks acceptable. "
            "Please confirm the patient name before taking it with food."
        ),
    )
