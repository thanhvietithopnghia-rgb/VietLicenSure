# Signed Online Assistant knowledge

Contract 1.1 uses product/source-scoped keywords, avoiding duplicate bare error
codes shared by Windows client and Server articles. The owner publisher checks
every keyword with the unchanged production normalizer before upload. The exact
old 1.34.0 payload is accepted as a historical predecessor only; new maintenance
uses contract 1.1. This data correction does not itself fix an executable UI bug.

The bundled application and v5.0 release ZIPs remain unchanged. Online mode can
download a newer independently signed knowledge JSON through its existing fixed
endpoint. Offline remains the default at each new process/session.

`ONLINE-KNOWLEDGE-CONTEXT.json` (when present) is a detached-CMS-signed,
`SignedOnlineKnowledgeReferenceOverlay`, bound to the unchanged packaged EXE.
The original 1.33.0 knowledge/signature are retained under `online-knowledge/`
and must match the original signed packaging context exactly. The current JSON,
signature and overlay must pass the pinned CMS and bounded reference contract.
Catalog and application-update pairs still match the signed package exactly.

Automatic maintenance monitors four explicitly allowlisted Microsoft articles:
Windows client activation, Windows Server volume activation, Office volume
activation, and Microsoft 365/Office activation. Only reference identifiers,
scope, source links and verification dates enter fixed bilingual templates.
Existing curated entries are preserved exactly. A code already covered by a
curated entry does not get a competing automatically generated answer.

These references are **not diagnoses, newly verified repair instructions, legal
license assessments, or an exhaustive/latest-everywhere error database**.
New sources, advisory changes and system-changing instructions require review.
No user question, report, product key or inventory is uploaded by the Assistant.
No downloaded instruction is executed. The source publication date is not
invented; `CheckedAtUtc` records the owner pipeline's source-check time.

The publisher runs on the owner's Windows maintenance host, with the existing
non-exported certificate in that user's certificate store. It does not run on
client PCs, export the key to CI, require a paid AI API or an always-on client
service. The maintenance host must be powered on, logged in, network-connected,
and retain its signing certificate/GitHub authentication for scheduled refresh.
If it is unavailable, users keep the previous verified knowledge. Switching to
Online in the Assistant triggers the existing refresh; it is not a new periodic
client-side background service.

Official Self-Signed is not public-CA/EV/Store trust. Independent product review
remains NotReviewed; AtomicRestore remains false. This maintenance does not
extend the scope of the original executable's runtime QA.
