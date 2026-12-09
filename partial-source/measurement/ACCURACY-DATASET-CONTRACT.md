# Accuracy measurement contract / Hợp đồng đo lường

`Measure-LicenseAccuracy.ps1 -DatasetPath <json>` only reads the supplied JSON and prints a report. It does not collect customer data, confirm lawful entitlement, assess label quality or establish fleet accuracy. No field dataset has been accepted for this candidate. Không công bố 95%/99% hay độ chính xác thực địa từ fixture tổng hợp.

Schema `1.0` requires `DatasetId`, `DatasetKind` (`Synthetic` or `HeldOut`), `TrainingCaseIds` (array) and `Rows` (array, at most 100000; file at most 16 MiB). Each row requires:

- `CaseId`: nonempty case identity; the `(Dimension, CaseId)` pair must be unique and the ID must not occur in `TrainingCaseIds`.
- `Dimension`: `Activation`, `Tampering`, or `Entitlement`. Do not combine these independent axes into a legal-certainty label.
- `Partition`: exactly `Evaluation`.
- `GroundTruth`, `Prediction`: JSON Boolean or null, not strings/numbers. Known ground truth requires a nonempty `GroundTruthReference` to a lawfully held, reviewable source. Do not store license keys/personal documents in this file; keep references private.

Unknown ground truth is excluded from confusion matrices and counted separately. A null prediction is an abstention, separated by positive/negative ground truth. Reports include conditional precision/recall/accuracy and decision coverage; positive recall including abstention prevents hiding missed positive cases as unknown. Zero denominators remain null, not 100% or zero.

The output binds the exact input SHA-256 but cannot verify training-set completeness, label provenance, representativeness, consent, independence or security review. `FieldAccuracyEstablished=false` and `LabelQualityIndependentlyVerified=false` remain explicit, even for an input labelled `HeldOut`. Synthetic control results are tests of the measurement code only.
