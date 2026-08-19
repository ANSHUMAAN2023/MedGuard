from pydantic import BaseModel, Field


class HealthResponse(BaseModel):
    status: str
    database: str
    app: str


class MedicationCandidate(BaseModel):
    name: str
    strength: str
    form: str
    manufacturer: str
    confidence: float = Field(ge=0, le=1)


class OcrResult(BaseModel):
    extracted_text: str
    batch_number: str | None
    expiry_date: str | None
    confidence: float = Field(ge=0, le=1)


class PackagingAssessment(BaseModel):
    degraded: bool
    blur_score: float
    issues: list[str]


class ScheduleCheck(BaseModel):
    patient_id: str
    expected_medication: str
    due_window: str
    matched_schedule: bool
    warnings: list[str]


class SafetyResult(BaseModel):
    level: str
    can_take: bool
    summary: str
    actions: list[str]


class ScanResponse(BaseModel):
    scan_id: str
    status: str
    medication: MedicationCandidate
    ocr: OcrResult
    packaging: PackagingAssessment
    schedule_check: ScheduleCheck
    safety_result: SafetyResult
    voice_text: str
