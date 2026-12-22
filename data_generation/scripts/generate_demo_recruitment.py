
import os
import random
from datetime import date, datetime, timedelta, timezone

import psycopg


# ---------------------------------------------------------
# CONFIGURATION
# ---------------------------------------------------------

DATABASE_URL = os.getenv("DATABASE_URL")

if not DATABASE_URL:
    raise RuntimeError("DATABASE_URL is not set.")

ORG_NAME = "Talentra Demo Recruitment"
RECRUITER_USER_ID = 2501
RECRUITER_ROLE_ID = 5
INR_CURRENCY_ID = 1
APPLIED_STAGE_ID = 1

SEED_TAG = "demo20261221"
EMAIL_PATTERN = f"{SEED_TAG}.%@talentra.test"

rng = random.Random(20261221)

JOBS = [
    ("Business Analyst", 3600),
    ("Cyber Security Analyst", 2800),
    ("DevOps Engineer", 3400),
    ("Full Stack Developer", 3100),
    ("Java Developer", 2100),
    ("Python Developer", 2200),
    ("Data Analyst", 1900),
    ("Software Engineer", 2700),
    ("Backend Developer", 2500),
    ("Network Security Engineer", 1600),
    ("Cloud Engineer", 2300),
    ("AI/ML Engineer", 1800),
]

EXPECTED_TOTAL = sum(count for _, count in JOBS)

FIRST_NAMES = [
    "Aarav", "Aadhya", "Ishaan", "Ananya", "Vihaan",
    "Diya", "Arjun", "Meera", "Rohan", "Kavya",
    "Aditya", "Saanvi", "Rahul", "Priya", "Kiran",
    "Nikhil", "Sneha", "Varun", "Pooja", "Akash",
]

LAST_NAMES = [
    "Sharma", "Reddy", "Patel", "Kumar", "Verma",
    "Rao", "Gupta", "Nair", "Shah", "Mehta",
    "Singh", "Joshi", "Mishra", "Das", "Iyer",
    "Naidu", "Pillai", "Chowdary", "Bhat", "Kapoor",
]


# ---------------------------------------------------------
# DATA GENERATION
# ---------------------------------------------------------

def generate_candidate(index, city_ids, now):
    first = rng.choice(FIRST_NAMES)
    last = rng.choice(LAST_NAMES)

    dob = date(
        rng.randint(1985, 2005),
        rng.randint(1, 12),
        1,
    ) + timedelta(days=rng.randint(0, 27))

    created_at = now - timedelta(days=rng.randint(0, 365))

    return (
        first,
        last,
        f"{SEED_TAG}.{index:05d}@talentra.test",
        f"{rng.randint(6000000000, 9999999999)}",
        dob,
        rng.choice(city_ids),
        f"Interested in opportunities related to technology, "
        f"problem solving and professional development.",
        None,
        None,
        created_at,
        created_at,
    )


def random_applied_at(now):
    return now - timedelta(
        days=rng.randint(0, 365),
        hours=rng.randint(0, 23),
        minutes=rng.randint(0, 59),
    )


def chunks(items, size=1000):
    for start in range(0, len(items), size):
        yield items[start:start + size]


# ---------------------------------------------------------
# MAIN SEED OPERATION
# ---------------------------------------------------------

def main():
    if EXPECTED_TOTAL != 30000:
        raise RuntimeError(
            f"Job distribution must total 30000, got {EXPECTED_TOTAL}"
        )

    now = datetime.now(timezone.utc)

    print("Connecting to Supabase...")

    with psycopg.connect(DATABASE_URL) as conn:
        with conn.cursor() as cur:

            # -------------------------------------------------
            # 1. CONFIRM TARGET DATABASE AND ADMIN SESSION
            # -------------------------------------------------

            cur.execute("""
                SELECT current_database(), current_user, session_user
            """)
            database, current_user, session_user = cur.fetchone()

            print("Database:", database)
            print("Current user:", current_user)
            print("Session user:", session_user)

            if database != "postgres" or session_user != "postgres":
                raise RuntimeError(
                    "Wrong database or login. "
                    "This seed must run on Supabase as postgres."
                )

            # Transaction-local authorization flag.
            cur.execute("""
                SELECT set_config('app.synthetic_seed', 'on', true)
            """)

            # -------------------------------------------------
            # 2. VERIFY REQUIRED REFERENCE RECORDS
            # -------------------------------------------------

            cur.execute("""
                SELECT 1
                FROM public.users
                WHERE user_id = %s
            """, (RECRUITER_USER_ID,))

            if cur.fetchone() is None:
                raise RuntimeError("Recruiter user 2501 does not exist.")

            cur.execute("""
                SELECT 1
                FROM public.roles
                WHERE role_id = %s
            """, (RECRUITER_ROLE_ID,))

            if cur.fetchone() is None:
                raise RuntimeError("Recruiter role ID 5 is invalid.")

            cur.execute("""
                SELECT 1
                FROM common.currencies
                WHERE currency_id = %s
            """, (INR_CURRENCY_ID,))

            if cur.fetchone() is None:
                raise RuntimeError("INR currency ID 1 does not exist.")

            cur.execute("""
                SELECT 1
                FROM candidate_recruitment.recruitment_stages
                WHERE stage_id = %s
                  AND stage_name = 'Applied'
                  AND is_active = TRUE
            """, (APPLIED_STAGE_ID,))

            if cur.fetchone() is None:
                raise RuntimeError("Active Applied stage ID 1 not found.")

            cur.execute("""
                SELECT city_id
                FROM common.cities
                ORDER BY city_id
            """)
            city_ids = [row[0] for row in cur.fetchall()]

            if not city_ids:
                raise RuntimeError("No cities found in common.cities.")

            # -------------------------------------------------
            # 3. PROTECT EXISTING ORGANISATION 5
            # -------------------------------------------------

            cur.execute("""
                SELECT
                    COUNT(DISTINCT jp.job_id),
                    COUNT(DISTINCT ja.application_id),
                    COUNT(DISTINCT cp.candidate_id)
                FROM candidate_recruitment.job_postings jp
                LEFT JOIN candidate_recruitment.job_applications ja
                    ON ja.job_id = jp.job_id
                LEFT JOIN candidate_recruitment.candidate_profiles cp
                    ON cp.candidate_id = ja.candidate_id
                WHERE jp.organisation_id = 5
            """)

            org5_before = cur.fetchone()

            print("Organisation 5 baseline:", org5_before)

            # -------------------------------------------------
            # 4. ENSURE DEMO ORGANISATION DOES NOT ALREADY EXIST
            # -------------------------------------------------

            cur.execute("""
                SELECT organisation_id
                FROM public.organisations
                WHERE name = %s
            """, (ORG_NAME,))

            if cur.fetchone():
                raise RuntimeError(
                    "Demo organisation already exists. "
                    "Stopping to avoid duplicate seeding."
                )

            cur.execute("""
                SELECT COUNT(*)
                FROM candidate_recruitment.candidate_profiles
                WHERE email LIKE %s
            """, (EMAIL_PATTERN,))

            existing_profiles = cur.fetchone()[0]

            if existing_profiles:
                raise RuntimeError(
                    f"{existing_profiles} demo-tagged candidates already exist."
                )

            # -------------------------------------------------
            # 5. CREATE DEMO ORGANISATION
            # -------------------------------------------------

            cur.execute("""
                INSERT INTO public.organisations (
                    name,
                    org_type,
                    verification_status,
                    status,
                    created_at,
                    updated_at
                )
                VALUES (%s, 'employer', 'verified', 'active', %s, %s)
                RETURNING organisation_id
            """, (ORG_NAME, now, now))

            organisation_id = cur.fetchone()[0]

            print("Created demo organisation:", organisation_id)

            # -------------------------------------------------
            # 6. ADD RECRUITER MEMBERSHIP
            # -------------------------------------------------

            cur.execute("""
                INSERT INTO public.organisation_memberships (
                    user_id,
                    organisation_id,
                    role_id,
                    membership_status,
                    created_at,
                    updated_at
                )
                VALUES (%s, %s, %s, 'active', %s, %s)
            """, (
                RECRUITER_USER_ID,
                organisation_id,
                RECRUITER_ROLE_ID,
                now,
                now,
            ))

            # -------------------------------------------------
            # 7. CREATE 12 PUBLISHED JOBS
            # -------------------------------------------------

            job_ids = {}

            for job_title, application_count in JOBS:
                cur.execute("""
                    INSERT INTO candidate_recruitment.job_postings (
                        organisation_id,
                        job_title,
                        department,
                        job_description,
                        employment_type,
                        work_mode,
                        location,
                        minimum_salary,
                        maximum_salary,
                        openings,
                        job_status,
                        posted_at,
                        closing_date,
                        created_at,
                        updated_at,
                        currency_id
                    )
                    VALUES (
                        %s, %s, %s, %s, 'full_time',
                        %s, %s, %s, %s, %s, 'published',
                        %s, %s, %s, %s, %s
                    )
                    RETURNING job_id
                """, (
                    organisation_id,
                    job_title,
                    "Technology",
                    f"Recruitment opportunity for {job_title}. "
                    f"Candidates will be evaluated based on relevant "
                    f"skills, experience and role requirements.",
                    rng.choice(["remote", "hybrid", "onsite"]),
                    "India",
                    400000,
                    1200000,
                    rng.randint(3, 10),
                    now,
                    now.date() + timedelta(days=90),
                    now,
                    now,
                    INR_CURRENCY_ID,
                ))

                job_ids[job_title] = cur.fetchone()[0]

            print("Created jobs:", len(job_ids))

            # -------------------------------------------------
            # 8. GENERATE 30,000 CANDIDATES
            # -------------------------------------------------

            print("Generating 30000 candidates...")

            candidate_records = [
                generate_candidate(i, city_ids, now)
                for i in range(1, EXPECTED_TOTAL + 1)
            ]

            candidate_insert_sql = """
                INSERT INTO candidate_recruitment.candidate_profiles (
                    first_name,
                    last_name,
                    email,
                    phone,
                    date_of_birth,
                    city_id,
                    professional_summary,
                    linkedin_url,
                    github_url,
                    created_at,
                    updated_at,
                    user_id
                )
                VALUES (
                    %s, %s, %s, %s, %s, %s,
                    %s, %s, %s, %s, %s, NULL
                )
            """

            for batch in chunks(candidate_records):
                cur.executemany(candidate_insert_sql, batch)

            cur.execute("""
                SELECT candidate_id, email
                FROM candidate_recruitment.candidate_profiles
                WHERE email LIKE %s
                ORDER BY email
            """, (EMAIL_PATTERN,))

            candidates = cur.fetchall()

            if len(candidates) != EXPECTED_TOTAL:
                raise RuntimeError(
                    f"Expected 30000 candidates, found {len(candidates)}"
                )

            print("Inserted candidates:", len(candidates))

            # -------------------------------------------------
            # 9. BUILD APPLICATIONS WITH EXACT JOB DISTRIBUTION
            # -------------------------------------------------

            print("Preparing 30000 applications...")

            application_records = []
            candidate_index = 0

            for job_title, required_count in JOBS:
                job_id = job_ids[job_title]

                for _ in range(required_count):
                    candidate_id = candidates[candidate_index][0]
                    candidate_index += 1

                    applied_at = random_applied_at(now)

                    application_records.append((
                        candidate_id,
                        job_id,
                        APPLIED_STAGE_ID,
                        "submitted",
                        applied_at,
                        applied_at,
                        applied_at,
                    ))

            if len(application_records) != EXPECTED_TOTAL:
                raise RuntimeError("Application preparation count mismatch.")

            application_insert_sql = """
                INSERT INTO candidate_recruitment.job_applications (
                    candidate_id,
                    job_id,
                    stage_id,
                    application_status,
                    applied_at,
                    updated_at,
                    created_at
                )
                VALUES (%s, %s, %s, %s, %s, %s, %s)
            """

            for batch in chunks(application_records):
                cur.executemany(application_insert_sql, batch)

            print("Inserted applications:", len(application_records))

            # -------------------------------------------------
            # 10. INSERT INITIAL APPLICATION STATUS HISTORY
            # -------------------------------------------------

            cur.execute("""
                INSERT INTO candidate_recruitment.application_status_history (
                    application_id,
                    previous_status,
                    new_status,
                    changed_at,
                    remarks,
                    created_at,
                    updated_at
                )
                SELECT
                    ja.application_id,
                    NULL,
                    'submitted',
                    ja.applied_at,
                    'Synthetic demo application created.',
                    ja.applied_at,
                    ja.applied_at
                FROM candidate_recruitment.job_applications ja
                JOIN candidate_recruitment.job_postings jp
                    ON jp.job_id = ja.job_id
                JOIN candidate_recruitment.candidate_profiles cp
                    ON cp.candidate_id = ja.candidate_id
                WHERE jp.organisation_id = %s
                  AND cp.email LIKE %s
            """, (organisation_id, EMAIL_PATTERN))

            history_count = cur.rowcount

            # -------------------------------------------------
            # 11. VERIFY TOTAL COUNTS
            # -------------------------------------------------

            cur.execute("""
                SELECT COUNT(*)
                FROM candidate_recruitment.job_postings
                WHERE organisation_id = %s
            """, (organisation_id,))
            job_count = cur.fetchone()[0]

            cur.execute("""
                SELECT COUNT(*)
                FROM candidate_recruitment.job_applications ja
                JOIN candidate_recruitment.job_postings jp
                    ON jp.job_id = ja.job_id
                WHERE jp.organisation_id = %s
            """, (organisation_id,))
            application_count = cur.fetchone()[0]

            cur.execute("""
                SELECT COUNT(*)
                FROM candidate_recruitment.candidate_profiles
                WHERE email LIKE %s
            """, (EMAIL_PATTERN,))
            candidate_count = cur.fetchone()[0]

            cur.execute("""
                SELECT COUNT(*)
                FROM candidate_recruitment.application_status_history h
                JOIN candidate_recruitment.job_applications ja
                    ON ja.application_id = h.application_id
                JOIN candidate_recruitment.job_postings jp
                    ON jp.job_id = ja.job_id
                WHERE jp.organisation_id = %s
            """, (organisation_id,))
            verified_history_count = cur.fetchone()[0]

            if (
                job_count != 12
                or application_count != 30000
                or candidate_count != 30000
                or history_count != 30000
                or verified_history_count != 30000
            ):
                raise RuntimeError(
                    "Final total-count validation failed. "
                    f"Jobs={job_count}, Candidates={candidate_count}, "
                    f"Applications={application_count}, "
                    f"Inserted history={history_count}, "
                    f"Verified history={verified_history_count}"
                )

            # -------------------------------------------------
            # 12. VERIFY PER-JOB APPLICATION DISTRIBUTION
            # -------------------------------------------------

            cur.execute("""
                SELECT
                    jp.job_title,
                    COUNT(ja.application_id)
                FROM candidate_recruitment.job_postings jp
                LEFT JOIN candidate_recruitment.job_applications ja
                    ON ja.job_id = jp.job_id
                WHERE jp.organisation_id = %s
                GROUP BY jp.job_id, jp.job_title
                ORDER BY jp.job_title
            """, (organisation_id,))

            actual_distribution = {
                title: count for title, count in cur.fetchall()
            }

            expected_distribution = dict(JOBS)

            if actual_distribution != expected_distribution:
                raise RuntimeError(
                    "Per-job application distribution mismatch.\n"
                    f"Expected: {expected_distribution}\n"
                    f"Actual: {actual_distribution}"
                )

            # -------------------------------------------------
            # 13. VERIFY ORGANISATION 5 WAS NOT CHANGED
            # -------------------------------------------------

            cur.execute("""
                SELECT
                    COUNT(DISTINCT jp.job_id),
                    COUNT(DISTINCT ja.application_id),
                    COUNT(DISTINCT cp.candidate_id)
                FROM candidate_recruitment.job_postings jp
                LEFT JOIN candidate_recruitment.job_applications ja
                    ON ja.job_id = jp.job_id
                LEFT JOIN candidate_recruitment.candidate_profiles cp
                    ON cp.candidate_id = ja.candidate_id
                WHERE jp.organisation_id = 5
            """)

            org5_after = cur.fetchone()

            if org5_before != org5_after:
                raise RuntimeError(
                    "Organisation 5 counts changed. Rolling back."
                )

            # -------------------------------------------------
            # 14. PRINT SUCCESS SUMMARY
            # -------------------------------------------------

            print("\nDEMO SEED VALIDATION PASSED")
            print("-----------------------------------")
            print("Organisation ID:", organisation_id)
            print("Organisation:", ORG_NAME)
            print("Jobs:", job_count)
            print("Candidates:", candidate_count)
            print("Applications:", application_count)
            print("Status history:", verified_history_count)
            print("Organisation 5 unchanged:", org5_before == org5_after)
            print("\nPer-job application counts:")

            for title, expected in JOBS:
                print(f"{title}: {actual_distribution[title]}")

        # The connection context commits only if all checks pass.
        # Any exception rolls back the complete transaction.

    print("\nSUCCESS: Demo recruitment data committed to Supabase.")


if __name__ == "__main__":
    main()
