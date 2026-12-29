# Discovery: Juniper Family Clinic

*Fictional customer. These notes stand in for a kickoff call.*

## The customer

Juniper Family Clinic is a single-location primary care practice in California with four providers. Its current patient system is being retired, and the clinic needs its records in a new system before that happens.

## Who we are working with

| Person | Role | What they care about |
|---|---|---|
| Dr. Lena Ortiz | Medical director | No patient is harmed by missing or wrong data |
| Marcus Bell | Office manager | The front desk can work normally on day one |
| Priya Shah | Part-time IT contact | Clear instructions, and someone to call when it breaks |

## What we heard

- The old system can only export CSV files. Nobody at the clinic has a full description of the columns.
- Some patients were registered more than once, often after a name change.
- Staff typed some fields by hand, so formats vary.
- Marcus does not know what time zone the exported visit times use.
- The clinic can close its system over one weekend, but must see patients on Monday morning.

## What is moving

| Data | Why it matters | Risk if wrong |
|---|---|---|
| Patients | Everything else attaches to a patient | High |
| Allergies | Prevents dangerous prescriptions | **Critical** |
| Medications | Prevents interactions and missed refills | **Critical** |
| Conditions | Gives providers the patient's history | High |
| Lab results | Guides treatment; units must be correct | High |
| Visits | Shows past care | Medium |

**Not moving in version one:** billing, insurance claims, scanned documents and images.

## Questions to answer from the data

1. Does every allergy, medication and lab result belong to a patient we have?
2. How many patients appear more than once?
3. Which date, time and unit formats are in use?
4. What time zone are visit times stored in?

## Decisions

Each decision has a choice and a reason. Every source record ends in exactly one of three states:

| State | Meaning |
|---|---|
| **Migrated** | Loaded into the new system as its own record |
| **Merged** | Combined with a confirmed duplicate, with the original kept |
| **Held** | Kept out of the new system for clinic review, with a documented reason |

A record is **accounted for** when it is in one of these states. Merged records count as migrated in the percentages below.

### D1. What must be true before go-live?

- **Choice:** Every record must be accounted for. In addition:

  | Data | Must migrate | Held records |
  |---|---|---|
  | Allergies, medications | No fixed percentage | Clinic staff review every one before go-live |
  | Patients, conditions, lab results | At least 99% | Clinic reviews and approves before go-live |
  | Visits | At least 95% | May be fixed after go-live with the clinic's approval |

- **Reason:** An unexplained missing record means the clinic cannot identify what information was lost. Requirements are strictest for allergies and medications because a gap there could lead to an unsafe prescription. Older visit records are less time-sensitive, so delaying go-live over them would disrupt the clinic without a meaningful safety benefit.

### D2. What happens to suspected duplicate patients?

Options considered: merge automatically, send every match to clinic staff, or merge only exact matches and send the rest to staff.

- **Choice:** Merge automatically only when full name, date of birth and a strong identifier, such as Social Security number, all match. Send every other suspected match to clinic staff. Keep the original records so any merge can be undone.
- **Reason:** Wrongly merging two people is more dangerous and harder to reverse than temporarily leaving a duplicate.

### D3. What happens to a record we cannot repair with confidence?

Options considered: load it with a warning, hold it for clinic review, or drop it and log it.

- **Choice:** Hold the record outside the new system, log the reason and send it to the clinic for review. Allergies and medications must be reviewed before go-live. Never guess a value or permanently delete the original.
- **Reason:** A log only helps if someone acts on it. The clinic has the knowledge to resolve these records, and we don't.
