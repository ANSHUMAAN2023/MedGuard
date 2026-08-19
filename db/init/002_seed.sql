INSERT INTO patients (id, external_id, full_name, date_of_birth)
VALUES
    ('11111111-1111-1111-1111-111111111111', 'patient-001', 'Asha Mehta', '1968-04-12'),
    ('22222222-2222-2222-2222-222222222222', 'patient-002', 'Rohan Sen', '1975-09-03')
ON CONFLICT (external_id) DO NOTHING;

INSERT INTO medications (id, name, generic_name, strength, form, manufacturer)
VALUES
    ('aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'Metformin', 'Metformin Hydrochloride', '500 mg', 'tablet', 'Mock Pharma Ltd.'),
    ('bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb', 'Amlodipine', 'Amlodipine Besylate', '5 mg', 'tablet', 'CareWell Generics'),
    ('cccccccc-cccc-cccc-cccc-cccccccccccc', 'Atorvastatin', 'Atorvastatin Calcium', '10 mg', 'tablet', 'HealthBridge Labs')
ON CONFLICT (id) DO NOTHING;

INSERT INTO medication_schedules (
    id,
    patient_id,
    medication_id,
    dose_instructions,
    scheduled_time,
    window_minutes,
    active
)
VALUES
    (
        '33333333-3333-3333-3333-333333333333',
        '11111111-1111-1111-1111-111111111111',
        'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa',
        'Take one tablet with breakfast.',
        '09:00',
        60,
        TRUE
    ),
    (
        '44444444-4444-4444-4444-444444444444',
        '11111111-1111-1111-1111-111111111111',
        'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb',
        'Take one tablet after dinner.',
        '20:00',
        90,
        TRUE
    ),
    (
        '55555555-5555-5555-5555-555555555555',
        '22222222-2222-2222-2222-222222222222',
        'cccccccc-cccc-cccc-cccc-cccccccccccc',
        'Take one tablet at bedtime.',
        '22:00',
        60,
        TRUE
    )
ON CONFLICT (id) DO NOTHING;

INSERT INTO known_packages (id, medication_id, label_text, batch_number, expiry_date)
VALUES
    (
        '66666666-6666-6666-6666-666666666666',
        'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa',
        'METFORMIN 500 MG TABLETS',
        'MTF2401',
        '2027-12-31'
    ),
    (
        '77777777-7777-7777-7777-777777777777',
        'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb',
        'AMLODIPINE 5 MG TABLETS',
        'AML2407',
        '2027-07-31'
    ),
    (
        '88888888-8888-8888-8888-888888888888',
        'cccccccc-cccc-cccc-cccc-cccccccccccc',
        'ATORVASTATIN 10 MG TABLETS',
        'ATV2410',
        '2028-10-31'
    )
ON CONFLICT (id) DO NOTHING;
