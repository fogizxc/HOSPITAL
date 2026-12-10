# Patient Identity, Duplicate Handling and Consent

## Identity model
Each organization owns its patient record and issues a unique tenant-scoped patient ID. There is no automatic cross-organization patient identity resolution or record sharing.

## Search and registration
Search within current tenant using patient ID, name, verified contact and approved demographic matching. Phone number is mutable and may be shared by family members or reassigned. Never use it as the database primary key and never merge solely on phone.

## Duplicate handling
When potential duplicates appear:
1. Show likely matches and which fields match.
2. Let authorized staff review.
3. Require explicit confirmation and permission for any merge.
4. Preserve old identifiers and references with an auditable merge record.
5. Prevent merging across organizations.
6. Provide safe rollback/correction path where technically possible.

## Family/guardian
Where a child or dependent requires a guardian, represent patient and guardian as separate person records/relationship rather than one shared patient identity. Record relationship and authority evidence according to policy. A shared phone is not proof of legal guardianship.

## Contact and consent
Store phone/email with verification status and effective history where needed. Keep communication preferences/consents separate by channel and purpose. A contact update must not silently authorize sending sensitive records to a new number. For family/shared numbers, confirm recipient identity and permission before delivery.

## Access and privacy
Patient identity/demographics and clinical record access are separate permissions. Front Desk can perform required registration without unrestricted access to clinical notes. Every access and export follows tenant/role rules.

## Retention and correction
Patient deactivation does not delete retained clinical records. Demographic correction is audited. Data access/export/correction/retention policies require India-specific legal review.
