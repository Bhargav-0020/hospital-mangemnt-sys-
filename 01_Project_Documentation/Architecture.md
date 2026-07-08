# Architecture (High Level)

## Data model layers

- **Core entities**: Patients, Departments, Staff (Doctors/Nurses), Rooms
- **Operations**: Appointments, Admissions
- **Clinical**: MedicalRecords, Prescriptions
- **Pharmacy**: Medicines, Pharmacy (inventory)
- **Finance**: Billing, Payments
- **Insurance**: Insurance (providers), PatientInsurance (policies)

## Key design choices

- Patient is the central entity and is referenced by appointments, admissions, billing, payments, medical records, and insurance policies.
- Doctors and nurses are represented as specialized roles, with a general `Staff` table for shared attributes.
- Prescriptions are associated to an appointment (outpatient) and can also be tied to an admission (inpatient) if needed.
- Billing is generated per admission or appointment (supported via nullable references with a check constraint pattern).

## Data integrity

- Foreign keys enforce relationships.
- Unique constraints prevent duplicates (e.g., department name, medicine name+strength).
- Check constraints validate status fields and numeric ranges.

