-- Loads the clinic's exports exactly as received. Every column stays as text, so nothing is
-- changed or rejected on the way in. line_no records each row's position in its file.
-- Safe to run again: it rebuilds the raw schema from the files.
\set ON_ERROR_STOP on
BEGIN;
DROP SCHEMA IF EXISTS raw CASCADE;
CREATE SCHEMA raw;

CREATE TABLE raw.patients (
    line_no integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    pt_no text,
    last_nm text,
    first_nm text,
    mid_init text,
    dob text,
    sex text,
    ssn text,
    addr1 text,
    city text,
    st text,
    zip text,
    phone text,
    reg_dt text
);
\copy raw.patients (pt_no, last_nm, first_nm, mid_init, dob, sex, ssn, addr1, city, st, zip, phone, reg_dt) FROM '/data/raw/patients.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

CREATE TABLE raw.allergies (
    line_no integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    pt_no text,
    allergen text,
    reaction text,
    severity text,
    onset_dt text,
    status text
);
\copy raw.allergies (pt_no, allergen, reaction, severity, onset_dt, status) FROM '/data/raw/allergies.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

CREATE TABLE raw.medications (
    line_no integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    rx_no text,
    pt_no text,
    drug_cd text,
    drug_nm text,
    start_dt text,
    stop_dt text,
    active text
);
\copy raw.medications (rx_no, pt_no, drug_cd, drug_nm, start_dt, stop_dt, active) FROM '/data/raw/medications.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

CREATE TABLE raw.conditions (
    line_no integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    prob_no text,
    pt_no text,
    dx_cd text,
    dx_desc text,
    onset_dt text,
    resolved_dt text
);
\copy raw.conditions (prob_no, pt_no, dx_cd, dx_desc, onset_dt, resolved_dt) FROM '/data/raw/conditions.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

CREATE TABLE raw.visits (
    line_no integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    visit_no text,
    pt_no text,
    start_tm text,
    end_tm text,
    provider text,
    reason text
);
\copy raw.visits (visit_no, pt_no, start_tm, end_tm, provider, reason) FROM '/data/raw/visits.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

CREATE TABLE raw.labs (
    line_no integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    result_no text,
    pt_no text,
    test_cd text,
    test_nm text,
    result_val text,
    units text,
    result_dt text
);
\copy raw.labs (result_no, pt_no, test_cd, test_nm, result_val, units, result_dt) FROM '/data/raw/labs.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

CREATE TABLE raw.manifest (
    line_no integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    file_nm text,
    rows_exported text,
    exported_at text
);
\copy raw.manifest (file_nm, rows_exported, exported_at) FROM '/data/raw/manifest.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

COMMIT;
