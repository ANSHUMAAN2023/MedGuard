CREATE TABLE IF NOT EXISTS patients (
    id UUID PRIMARY KEY,
    external_id TEXT NOT NULL UNIQUE,
    full_name TEXT NOT NULL,
    date_of_birth DATE NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS medications (
    id UUID PRIMARY KEY,
    name TEXT NOT NULL,
    generic_name TEXT,
    strength TEXT NOT NULL,
    form TEXT NOT NULL,
    manufacturer TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS medication_schedules (
    id UUID PRIMARY KEY,
    patient_id UUID NOT NULL REFERENCES patients(id) ON DELETE CASCADE,
    medication_id UUID NOT NULL REFERENCES medications(id) ON DELETE CASCADE,
    dose_instructions TEXT NOT NULL,
    scheduled_time TIME NOT NULL,
    window_minutes INTEGER NOT NULL DEFAULT 60,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS known_packages (
    id UUID PRIMARY KEY,
    medication_id UUID NOT NULL REFERENCES medications(id) ON DELETE CASCADE,
    label_text TEXT NOT NULL,
    batch_number TEXT,
    expiry_date DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS scan_results (
    id UUID PRIMARY KEY,
    patient_id UUID REFERENCES patients(id) ON DELETE SET NULL,
    medication_id UUID REFERENCES medications(id) ON DELETE SET NULL,
    status TEXT NOT NULL,
    classifier_confidence NUMERIC(5, 4),
    ocr_confidence NUMERIC(5, 4),
    blur_score NUMERIC(10, 2),
    degraded_packaging BOOLEAN NOT NULL DEFAULT FALSE,
    safety_level TEXT NOT NULL,
    voice_text TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_medication_schedules_patient_active
    ON medication_schedules(patient_id, active);

CREATE INDEX IF NOT EXISTS idx_scan_results_created_at
    ON scan_results(created_at);
