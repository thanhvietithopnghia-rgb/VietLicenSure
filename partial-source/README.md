# VietLicenSure v5.0 controlled source-available review kit

17 disclosed members. Proprietary source-available, NOT open source. The existing PARTIAL-SOURCE-LICENSE.txt is unchanged; no new integration, modification or redistribution rights are added.

Manifest binds current C273 executable, tested source and signed bundle. All 16 code/schema/contract/fixture members are exact bytes from the final bundle; this README is publication metadata. Full source, signing/broker/LAN core, private keys, credentials and raw QA remain private.

Inspection (Windows PowerShell, from this root):

    powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File ./VERIFY-PARTIAL-SOURCE.ps1 -Root .
    powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File ./partial-source/compliance/VERIFY-COMPLIANCE-EVIDENCE.ps1 -SourceDirectory ./partial-source/compliance
    powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File ./partial-source/measurement/Measure-LicenseAccuracy.ps1 -DatasetPath ./partial-source/measurement/fixtures/synthetic-example.json

Synthetic accuracy arithmetic is not field accuracy or independently verified entitlement/ground truth. Policy and bounded telemetry do not establish complete host coverage. Actual same-hash QA is scoped: bilingual offline Basic100 plus authenticated inert Machine folder six outcomes; not full-runtime or atomic restore. External security review remains NotReviewed. One low cosmetic Vietnamese PDF header brand/badge adjacency is recorded. No predecessor QA is transferred. This staged kit is not yet published; publication receipts are separate.
