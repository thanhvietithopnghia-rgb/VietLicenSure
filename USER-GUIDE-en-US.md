# User guide for VietLicenSure - System License Inspection and Management Software

Developed by Thanh Viet

## Overview

VietLicenSure is a Windows application for reviewing computer configuration, Windows and Microsoft Office licensing state, installed software, and intervention indicators that may require attention. It presents technical evidence by scope so users can distinguish normal findings, insufficient evidence, and items that need action.

The workflow has four steps: select an inspection scope, review results and evidence, preview a remediation plan when needed, then confirm and perform post-verification. Inspection and reporting are read-only by default; system-changing actions always provide a preview, backup, confirmation, and an appropriate privilege request.

VietLicenSure is Offline by default and does not automatically upload inventory or reports. Only after the user explicitly enables Online for the current session does VietLicenSure download/validate the signed catalog and then check application-version availability; it never downloads or installs that version automatically, starts no scan/report/privacy prompt, and the next launch returns to Offline. This guide focuses on operation, result interpretation, and safe use; version, release date, signature, and SHA-256 details are available under **Version and updates** in VietLicenSure or on the official release page. The current acceptance state is maintained only in `RELEASE-STATUS-v5.0.md`.

## Author information

Thanh Viet — Author & Developer of VietLicenSure

Thanh Viet is the author and lead developer of VietLicenSure, directly responsible for designing, developing, testing, and refining the project's releases.

VietLicenSure is built around safety, transparency, privacy protection, and verifiability. It helps users check Windows and Office/Microsoft 365 licensing status, review installed software and system information, and identify indicators related to activation configuration.

The project aims to provide a reliable, clear, and cautious technical inspection tool that helps users easily understand the licensing and software status of their devices.

## Scope and operating principles

- The tool inventories the computer, checks Windows and Office, reviews installed software, looks for KMS/activator/crack indicators, creates backups, restores safe data, and performs controlled remediation.
- Scan and report functions are read-only by default.
- A function that can change the computer shows the intended action, requires confirmation, creates a backup, and requests Administrator rights.
- The tool does not provide product keys, perform unauthorized activation, use public KMS servers, or remove software merely because its name looks suspicious.
- Full product keys, passwords, and sign-in data are not written to reports.
- Results are technical evidence for administration. Valid usage rights must still be confirmed against an account, invoice, contract, or vendor licensing record.

## Before you run the tool

1. If the tool arrived in a ZIP file, extract it first. Do not run it from inside the archive.
2. Place the VietLicenSure executable in a normal folder on a local drive.
3. Close Word, Excel, Outlook, and any application that may be remediated.
4. Prepare a valid account or product key if you expect to change licensing.
5. Ensure the system drive and Desktop have enough free space for backups and report packages.
6. Keep Offline enabled by default. Explicitly enabling Online refreshes the signed catalog first and then checks application-version availability without downloading/installing it; scans/reports remain user-started, and enterprise LAN access still uses its separate permission switch.

The `Official Self-Signed` single-file EXE uses the technical `OfficialSelfSigned` trust mode and carries a signature plus provenance manifest for tamper detection. It is an official release signed with a pinned self-issued certificate; it is not public-CA, EV, or Microsoft Store signed. Verification does not remove every SmartScreen warning and cannot absolutely prevent copying or reverse engineering. Download it directly from <https://github.com/thanhvietithopnghia-rgb/VietLicenSure/releases/download/v5.0/VietLicenSure-v5.0.exe>, compare SHA-256, Build ID, signature, and provenance data, inspect the certificate with `Get-AuthenticodeSignature`, and scan with Microsoft Defender.

### Handle a SmartScreen warning safely

Do not disable Defender or SmartScreen, add an exclusion, lower device policy, or install the certificate into Trusted Root merely to suppress a warning. Confirm the official download channel, SHA-256, signer, timestamp, and—when the full package is available—extract the official ZIP to an empty folder and require PACKAGING: PASS with exit code 0 from powershell.exe -NoProfile -File .\VERIFY-PACKAGING.ps1 there. Stop if the hash differs, Authenticode reports `HashMismatch` or `NotSigned`, the signer differs, the timestamp is missing, or CMS validation fails.

When all checks pass, a self-signed OfficialSelfSigned certificate can still produce a warning on a new personal computer. Choosing **More info → Run anyway** is then an informed user decision. On a managed device, when that option is unavailable, or when AppLocker/WDAC blocks the file, stop and contact the administrator. See `RELEASE-VERIFICATION-v5.0.md` and `FIRST-RUN-FAQ-v5.0.md`.

## How to run VietLicenSure

1. Double-click the VietLicenSure executable in the release folder.
2. The dashboard opens with the current user's rights and does not request UAC merely to view or scan. If you choose remediation, update, or enterprise administration, verify the named operation and approve UAC only when appropriate.
3. Wait for Control Center to appear. The first launch can take slightly longer while the protected per-user runtime is prepared.
4. Select English or Vietnamese and Light or Dark mode in Settings if needed.
5. Keep the network switch set to Offline for local-only checks.
6. For the first review, select Check everything.
7. Reports redact serial numbers, UUID, Processor ID, and Asset Tag by default. Select the full internal report only when necessary and restrict who receives it.
8. Wait until the status says the task is complete. Do not close the tool while Activity shows a running task.
9. The summary HTML opens in the default browser. Review the main results, then select **Open detailed PDF** inside the HTML for the complete report. Use Open report folder to locate the package later.

You do not need source access, configuration files, or technical documentation to use the executable.

## What v5.0 changes

- OfficialSelfSigned uses a distinct state and enables approved system actions only when Authenticode, timestamp, provenance, and administrator trust all validate on the machine.
- Official Self-Signed requires the exact pinned self-issued signer, RFC3161 timestamp, valid CMS provenance, a clean source commit, and fully passing verifier/artifact-bound QA. A future public-CA/EV/Store channel requires a new release chain.
- Catalog freshness is explicit, and third-party plugins accept only signed declarative metadata from pinned publisher fingerprints.
- Quick, Standard, and Deep scans, system-aware dark/light themes, PerMonitorV2 DPI, and safe fleet exports support larger deployments.
- Startup requires one of three roles: Personal, Technical Support, or Business Inventory. All three use the same Windows interface and current data: Personal sees only read-only checks/reports; Technical Support gets support actions and Windows/Office License management; Business Inventory gets inventory, reporting, and the Server/Workstation workspace. A role changes visible scope only and never grants operating-system permissions.
- Remediation contains five separate entries: Windows, Microsoft Office, other software, OEM key recovery, and License management. The first three open their scope-specific screen directly and keep that scope locked through scan, backup, confirmation, and post-check.

- The launcher and provenance manifest verify the signature, pinned certificate, metadata, and Build ID. A modified or unverifiable build is warned about and fails closed for updates and system-changing actions.
- The online catalog is signed, accepts only allowlisted declarative rules, maintains a persistent version floor to prevent downgrades, and retains a previous-cache fallback.
- Insufficient evidence remains **Unverified**; it is not automatically classified as a crack and is not eligible for automatic cleanup.
- Remediation reports **VerifiedClean** only after a new scan satisfies the rule's post-check. Retryable failures, organization policy, and repair/reinstall requirements are reported separately.
- No tool can identify or clean 100% of every product and variation. Preserve the system and review vendor evidence whenever results remain conflicting or incomplete.

## Main screen

- The left navigation contains Overview, Scan, Remediation, Reports, and Settings.
- Four cards show Windows, Office, run mode, and tool integrity.
- Ten task tiles provide the main functions and can be filtered by category.
- Recent activity records the current step, warnings, and a quick result. For Windows, Office, and Software, the HTML report opens only after selecting View details; Full inspection and Hardware configuration still open their result immediately when complete.
- Copy all log copies diagnostics for support.
- Open report folder opens the latest report location.
- Stop should be used only when a task is taking abnormally long. If remediation is interrupted, preserve the backup and rescan before continuing.
- Offline/Online controls network permission for the current session only. Switching Online does not upload data or automatically start a scan; restarting always returns to Offline.
- **Assistant** sits left of **About**. Enter a question and click **Send** or press **Enter**; use `Shift+Enter` for a new line. Input and Send are temporarily locked while an answer is processed. **Connect Online** grants network access only for the current session and automatically checks signed VietLicenSure knowledge; **Sync knowledge** can check again manually; **Other versions** opens the official GitHub Releases page for earlier downloads.

## Assistant

VietLicenSure Assistant understands and answers every product-related question supported by available data; it is not limited to a fixed sample-question list. This includes product information and every recorded milestone from v1.0.0 through the current v5.0 release; the purpose, use, output, and safety notes of all ten main functions, remediation/backup choices, License management for Technical Support, Server/Workstation inventory for Business Inventory, and all eight Reports & Assurance actions; Windows/Office/software status; evidence, errors, catalogs, and updates. The complete bundled Vietnamese/English user guides and version histories are indexed section by section—not only a few sample passages or OEM recovery.

### Send and Enter

1. Select **Assistant**.
2. Enter a question in the clearly outlined composer; select **Send** or press `Enter`. Use `Shift+Enter` for a new line.
3. Read questions and answers in separate colored message frames. New content scrolls into view and the answer appears in the current submission turn.
4. For a specific error or result, include the related error code, status, or evidence line. Follow-ups such as “how do I use it?”, “what about OEM key recovery?”, or “explain further” retain the immediately preceding VietLicenSure topic.

The Assistant combines structured knowledge, bundled documentation, and available report context. Routing prioritizes exact feature names, error codes, and specific phrases before general keywords. Ask about one recorded version to read its complete change entry, or name two versions for a direct section-by-section comparison. If the history has no entry for a requested version — for example v2.0 — the Assistant states that no entry is recorded and does not invent changes. It also handles natural wording, accent-free text, abbreviations, typing errors, and multi-part questions. A related question with insufficient data is identified as such; only genuinely unrelated content is marked out of scope, using wording adapted to the context instead of one repeated canned reply.

### Sync knowledge

The Assistant remains available Offline on every device through bundled baseline knowledge and that device's own local report context. After explicit Online consent, VietLicenSure downloads only `tool-assistant-knowledge-v1.1.json` and its detached CMS signature from two pinned GitHub paths. It verifies the publisher signature, SHA-256, schema, VietLicenSure-only scope, size, compatibility range, and downgrade protection before replacing a backed-up cache. Questions, reports, inventory, paths, keys, and tokens are never uploaded. Growing knowledge is stored under `%LOCALAPPDATA%\ThanhViet-VietLicenSure\assistant`, outside the EXE; only this bounded 2 MiB local cache can grow.

## Recommended workflow

1. Run Check everything to create a baseline.
2. Review Windows, Office, Software, scan-source warnings, and coverage information.
3. If a paid application is Unverified, run Software and modification indicators or an advanced scan. Do not assume it is genuine or cracked.
4. Use the Online catalog update only when newer recognition rules are needed, then scan again.
5. Open Remediation only when the report provides evidence and a clear action plan.
6. Select the correct scope, review each item, create a backup, and check only verified items.
7. Reinstall, sign in, or activate from an official source after remediation.
8. Run Check everything again to retain a post-change report.

## Complete audit

Use this function for a new computer, a handover or upgrade review, or whenever one combined report is preferred.

1. Select Check everything.
2. Choose the report privacy level.
3. Wait while hardware, Windows, Office, software, and related indicators are collected.
4. Review the overview cards, then open each detailed section.
5. Read Scan source warnings and Incomplete coverage before making a decision.

The report includes hardware and operating-system data, Windows and Office licensing state, software inventory, KMS/activator indicators, services/tasks, and an overall technical assessment. Completed means the scan finished; it does not mean every license was verified.

## Hardware configuration

Use this function for asset inventory, upgrade planning, or checking TPM, Secure Boot, BIOS/UEFI, and security capabilities.

1. Select Hardware configuration.
2. Choose whether identifying data should be redacted.
3. Wait for CPU, memory, board, firmware, disks, graphics, displays, audio, network, USB, and printers to be read.
4. Review Compatibility in the HTML report if a source was unavailable.

Memory and disk capacity may differ from label values because of unit conversion. TPM, Secure Boot, and BitLocker can show Unsupported or Unavailable depending on Windows and firmware.

## Windows licensing

Use this function to check activation, edition, OEM/Retail/MAK/KMS channel, and KMS configuration.

1. Select Windows licensing.
2. Wait for the Windows licensing services to be queried.
3. Review activation state, channel, last five key characters, and KMS host if present.
4. Compare the result with the Microsoft account, invoice, or organization agreement.

- Licensed means Windows reported an active license at scan time.
- Notification or Unlicensed does not by itself prove a crack.
- OEM_DM may indicate a firmware key, but the installed edition must match.
- Retail or MAK still requires confirmation of the key source and usage rights.
- Volume_KMS is legitimate only for a device covered by an approved organization KMS environment.
- **Activated — entitlement not verified** means the technical activation state is active, but the tool has no account, invoice, or agreement evidence proving usage rights.
- **Unapproved KMS** means direct KMS configuration was found and the server is absent from the organization-provided approved list.
- **Unable to verify licensing** means a licensing source failed, evidence conflicts, or data is insufficient. It is neither genuine approval nor an automatic crack conclusion.

## Microsoft Office licensing

Use this function for Office 2021/2024, LTSC, Microsoft 365 Apps, and other detected Office SKUs.

1. Close all Office applications.
2. Select Microsoft Office licensing.
3. Wait for supported Office components and each SKU to be checked.
4. Review activation state, the last five key characters, channel, and KMS override.
5. For Microsoft 365, also verify the signed-in account inside an Office application.

A computer can contain multiple Office SKUs. Read every row rather than relying on one summary state. Full Office keys are not stored.

## Software & tampering indicators

This function uses the universal deep scan for all detected software.

1. Close the applications being reviewed.
2. Select Software and modification indicators.
3. Choose the report privacy level.
4. Wait for inventory and deep scanning to finish.
5. Find the application and read Status, Confidence, Evidence, Representative path, and Deep-scan coverage together.
6. Review correlated system traces such as hosts, firewall, service, task, autorun, IFEO, or artifacts.
7. Compare the technical result with the vendor account, invoice, and installation source.

VietLicenSure can inspect multiple important EXE/DLL files, Authenticode and HashMismatch results, known bad hashes, services, scheduled tasks, autoruns, hosts/firewall indicators, and bounded system locations.

Important interpretation rules:

- One unsigned file, unusual filename, or isolated keyword is not enough to conclude a crack.
- No crack evidence does not mean a genuine license was verified.
- Unverified is a neutral result, not an error or approval.
- Software & tampering indicators is read-only and does not remove or repair software.

## Windows, Microsoft Office, and other-software remediation

This group can change the system. Use it only after reviewing evidence, closing affected applications, and preparing an official installer or valid license.

Under **Remediation**, five entries are available: **Remediate Windows**, **Remediate Microsoft Office**, **Remediate other software**, **Restore OEM key**, and **License management**. The first three open their dedicated scope-specific screen directly instead of the shared remediation chooser. The combined tile on **Overview** remains unchanged and still provides manual scope selection plus backup, restore, and automatic-safe tools.

### Remediate Windows

Inspects and remediates only Windows KMS/Activator evidence, keys/Activation IDs, and licensing configuration. It does not widen into Office or other applications.

### Remediate Microsoft Office

Inspects and remediates only the selected Office SKU/Activation ID, preserves coexisting valid SKUs, and does not change Windows or other software.

### Remediate other software

Acts only on a strongly verified artifact or blocked hosts entry. It never uninstalls the application, resets a vendor licensing store, or widens into Windows/Office.

1. Backup before changes.
2. Inspect and return Windows, Office, or software to an original/unactivated state.
3. Restore automatically from backup.
4. Automatic safe cleanup, ready for legitimate activation.

### Choice 1 – Backup

1. Select Backup before changes.
2. Choose All, Windows, Office, or Other software.
3. Approve Administrator rights.
4. Wait for backup creation and integrity verification.
5. Record the backup path shown in Activity and the report.

The backup does not store complete keys or tokens and cannot be used to restore removed cracks or activators. Do not edit, rename, or move individual backup files.

### Choice 2 – Manual inspection and remediation

Each dedicated remediation screen offers only the actions applicable to its locked scope and never widens into another group; only the combined Overview tile opens the Windows, Office, and Other software checkboxes:

#### Online in Remediation

After explicit consent, VietLicenSure downloads the allowed comparison catalog and scans only the selected scopes; it does not upload the software inventory or machine data.

#### Dry Run — no system changes

Choose the scope and individual items normally, then review the exact file/Registry/service/task targets, intended actions, reasons, backup plan, and restorability. It scans and writes a report only; it does not create a restore point or backup, stop a process/service, delete a file, or edit system state.

#### Inspect and return to original state

This action follows the real workflow below. Choosing **Execute for real** after a Dry Run always reopens item selection and requires confirmation again; a simulated plan is never executed automatically.

#### Execute for real after Dry Run

VietLicenSure always reopens the scanned-item list, requires the user to select the intended items again, and asks for a second confirmation before UAC. A Dry Run plan is preview-only and never becomes a real action automatically.

1. Select Inspect and return to original state.
2. Confirm the locked scope, or from the combined Overview tile select one or more scopes—Windows, Office, and Other software—then choose Continue.
3. Wait for the read-only scan to complete; no change occurs yet.
4. If WMI/CIM, licensing services, or Task Scheduler are incomplete, use Quick repair scan sources and scan again.
5. Review application name, item type, evidence, confidence, and action plan.
6. Every checkbox starts clear. Select only verified items; Select all includes only actionable rows.
7. Review any warning about a shared vendor scope.
8. Confirm the final list and approve UAC.
9. The tool creates and verifies a backup before processing only the checked rows.
10. Wait for post-check and use the next actions in Action Center.

#### Quick repair scan sources

Use this only when VietLicenSure reports incomplete WMI/CIM, licensing-service, or Task Scheduler sources. VietLicenSure repairs the required scan sources within the selected scope and asks you to scan again; it does not replace evidence review or automatically remediate detected items.

“Ready for activation” means that no crack or unapproved-KMS evidence remains in the scanned scope; it does not mean licensed. After key entry, Windows returns `ActivationConfirmed = TRUE` only when the post-check reports `LicenseStatus=1` for that key, and Office only when the matching SKU/key reports `LICENSED`. Otherwise the result remains FALSE and VietLicenSure opens the official Activation or sign-in/redeem path. For other software, use the vendor-source button; modified binaries may require an official Repair/reinstall first. VietLicenSure preserves a currently valid genuine license and never simulates the “Activate Windows” watermark.

On an unfamiliar computer or when impact is uncertain, run Dry Run first, retain its report, and review it before authorizing real execution.

Depending on evidence, a third-party plan can quarantine an exact confirmed artifact or restore an exact blocked hosts entry. It never resets vendor licensing stores, runs MSI Repair, uninstalls an application, or automatically changes Firewall rules, processes, services, tasks, folders, or Registry entries. All other findings are preserved for manual review and may direct the user to an official repair or reinstall.

After post-verification or Recheck, the remediation list shows only current activator/tampering evidence. An application that is merely Unverified remains in the inventory report for manual review but is not treated as failed cleanup. A standalone activator file in Downloads, Desktop, or TEMP is quarantined only after its exact row is selected and confirmed; protected backup/quarantine paths are excluded from rescans.

The Action Center provides these follow-up actions:

#### Handle remaining items

Reopen the post-check list so the user can review evidence and select only remaining eligible items.

#### Confirm internal KMS

Use this only after an administrator verifies the organization's legitimate KMS host; it must not be used to approve an unknown KMS host or activator.

#### Recheck

Scan the current state and evidence again without changing the computer.

#### Activate legitimately

Move to License management after the system is ready; the user still needs a legitimate key, entitled account, or authorized activation right.

#### Restore backup from Action Center

Restore safe data from a suitable backup after VietLicenSure verifies its integrity and machine binding.

#### Open report from Action Center

Open the report to review complete evidence, the plan, and actions already performed.

### Choice 3 – Restore from backup

1. Select Restore automatically from backup.
2. Choose All, Windows, Office, or Other software.
3. Select the correct backup created on this computer.
4. Wait for verification and review the restorable-item preview.
5. Confirm, approve UAC, and scan again after restoration.

A backup from another computer, an edited backup, or incomplete data is rejected. Removed cracks, activators, invalid tokens, and uninstalled applications are not recreated.

### Choice 4 – Automatic safe cleanup

1. Select Automatic safe cleanup.
2. The tool scans everything and proposes only items with sufficient evidence and a tightly scoped safe plan.
3. Review and confirm the proposal.
4. The tool creates a backup, performs eligible actions, and runs a post-check.
5. Unverified items remain in the inventory report, while valid keys, event history, and software requiring uninstall/reinstall remain available for manual review; they are not re-added as active cleanup residue without current evidence.

No automatic-safe item is not an error. It means the remaining findings require review or do not have enough evidence for an automatic change.

## Restore the OEM key

1. Select Restore OEM key.
2. Wait for firmware, current edition, and activation state to be checked.
3. The full key is not displayed; only a masked value and last five characters are reported.
4. Select No for inspection only.
5. Select Yes only when the firmware key belongs to this computer and the edition is compatible.
6. Review the report and recheck Windows activation.

Do not use an OEM key from another computer or force an unsupported edition change.

## License management

The selected role filters one native Windows interface while retaining one engine and current-data workflow. **Personal** sees only read-only checks and reports. **Technical Support** opens Windows/Office management, edition upgrades, license changes, and local evidence storage. **Business Inventory** opens Server/Workstation inventory, Agent jobs, and fleet reports. Choosing a role grants no administrative permissions. VietLicenSure does not generate keys, replace entitlement records, or upload data to a public cloud service.

**Evidence, entitlements, and License Advisor**

On the Server tab, select **Evidence and entitlements** to create locally stored entitlement records, copy bounded evidence files into the managed local store, and assign seats to an endpoint or user. Stored evidence receives an internal random name and SHA-256; it is not uploaded to a cloud service or returned through the web dashboard. VietLicenSure reconciles Purchased, Assigned, Installed, and Available quantities and flags over-allocation or expiry. License Advisor assigns a stable Rule ID, evidence sources, confidence, and correlation to each finding while keeping technical activation, tampering assessment, entitlement, and the overall verdict separate. In the read-only Central Dashboard, open **Explain this finding** to review the evidence, recommendation, and limitation. The Dashboard accepts loopback connections on the server only; non-loopback Dashboard requests over HTTP are denied, and remote administration requires a managed HTTPS tunnel or reverse proxy. Its short-lived token is kept in page memory rather than browser storage. KMS or a single indicator doesn't independently prove cracking or unlawful entitlement. The dashboard exposes no evidence paths, full keys, full ClientIds, or secrets. These records support administration/SAM review and are not legal certification of ownership or invoice authenticity.

### Technical Support: Windows, Office, and evidence

1. Select the Technical Support workspace and open License management.
2. Select Windows or Office.
3. Select the required Windows or Office operation.
4. Enter only a key issued by Microsoft, the manufacturer, or an authorized organization.
5. Read the confirmation before installing a key, changing edition, or activating.
6. For Microsoft 365, prefer signing in with an entitled account in Office.
7. Use **Store evidence document** to import supported JPG, PNG, Word, Excel, PDF, JSON, text, or email files. The file is copied into the local compliance store under a random name with SHA-256 and Attached status; it is never uploaded automatically and is never treated as verified merely because it was imported.

### Business Inventory: Server and Workstation

Network access starts disabled. Enable Local LAN only for authorized LAN/VPN use. Agent/Server traffic has no HTTP fallback: it requires HTTPS mutual TLS/TLS 1.2 and retains the existing encrypted/authenticated application envelope as defense in depth.

1. The PKI administrator provisions a server/service certificate in `LocalMachine\My` with an accessible private key, current validity, both Server Authentication and Client Authentication EKUs, organizational trust, and SAN `localhost` for the local Dashboard. Use the names/SANs required by organizational policy.
2. Each workstation receives its own non-shared certificate in `LocalMachine\My` with an accessible private key and Client Authentication EKU. The server must trust its issuing CA.
3. On Server, enter the server/service certificate thumbprint, create the configuration, and copy the displayed SHA-256 pin to workstations. Select **HTTPS + URL ACL + Firewall** to create the HTTP.sys binding that negotiates client certificates, then start Server.
4. On Workstation, enter the server address/name, workstation certificate thumbprint, exact server-certificate SHA-256 pin, and pairing code. Test the connection and enroll. The server pins the workstation certificate SHA-256 during enrollment.
5. Plain HTTP, a missing/wrong/expired/untrusted certificate, a wrong EKU, or a pin mismatch fails closed. Delete and recreate legacy HTTP server configurations. Certificate or pin rotation invalidates the old enrollment; rotate deliberately and enroll affected workstations again.

After the administrator successfully starts Server, VietLicenSure installs a Windows startup task; Stop server or disabling Local LAN also disables that task. When enabled, the Workstation agent runs after startup, logon, resume, and every hour; encrypted queued reports retry after connectivity returns. Remote license changes remain disabled until the workstation explicitly allows them. Only an authorized administrator should configure certificates, server, firewall, CIDR/IP, or remote license actions.

## Advanced inspection

Two read-only Administrator modes are available.

### Seven-group deep scan

Reviews Windows licensing, KMS, activators, keys, folders, tasks, and Registry/hosts.

### Twelve-group forensics and scoring

Also reviews signatures, licensing logs, Office, Defender/Firewall, Secure Boot, TPM, BitLocker, and change comparison.

### How to run advanced inspection

1. Select Advanced scan.
2. Choose the required mode.
3. Choose a redacted report if it will be shared.
4. Approve UAC and wait for completion.
5. Read Conclusion, Evidence, Risk score, and Next actions.

The 0–100 score prioritizes review. It is not a legal certification and does not replace the universal scan in Software & tampering indicators.

## Reports & assurance center

The center contains eight actions:

1. Audit Windows/Office digital certificates.
2. Evaluate plugins and extension rules.
3. Verify and export the licensing-change timeline.
4. Install a read-only JSON plugin from a file.
5. Open the protected plugin folder.
6. Open the user guide as HTML/PDF.
7. Open Version and updates.
8. Create a minimized support ZIP.

A valid file signature does not by itself prove a valid license. Official builds install a read-only JSON plugin only when it has a CMS signature and an administrator has independently verified and pinned the publisher certificate SHA-256 in `trusted-plugin-publishers-v1.json`. A missing-policy notice is the intended security gate, not an application failure. Never copy a fingerprint from the plugin package itself to grant trust. The `v4.6` path segment is the compatible data-storage generation, not the running VietLicenSure version.

The timeline covers records created by this tool on this computer; it is not a replacement for purchase records or a SIEM. Local masked reports are not anonymous: reports can still be linked to the same device and may contain sensitive information. The minimized support ZIP contains a structured summary and optional warning/error counts, not original reports or raw logs. That does not make it safe to share externally. Check every file and send only if necessary through an approved restricted support channel. Do not post reports or the ZIP in public Issues or Discussions.

## Software status meanings

- Free or validly bundled: identified as free, open-source, driver, runtime, or system software. This does not verify paid features in a freemium product.
- Verified genuine: a trusted licensing source confirmed entitlement. A valid digital signature alone is insufficient.
- Unactivated: a supported installed product has no active activation state.
- Non-genuine or modified: conclusive evidence or multiple independent strong evidence groups exist.
- Suspicious: notable evidence exists but is not enough for a stronger conclusion.
- Trial or not verified: the product may be a trial, or its licensing state could not be read.
- Unverified: there is insufficient evidence in either direction; it must not be treated as genuine by default.

HashMismatch, a known activator hash, or a replaced licensing module can be strong evidence. One unsigned file, unusual filename, hosts entry, or stopped service usually requires correlation with other evidence.

If Incomplete coverage is reported, check for missing Administrator rights, scan timeout, locked files, or failed WMI/Task Scheduler sources before evaluating the application.

## Enable Online for catalog refresh and version availability

Every VietLicenSure launch begins Offline. When the user explicitly switches the dashboard network control to **Online** and confirms, the application downloads/validates the signed recognition catalog first and then checks whether a newer application version is available. It never downloads or installs that version automatically, starts no machine scan/report/privacy prompt, has no background update service, and the next launch defaults to Offline again.

The manual catalog action remains available under **Remediate other software** or the combined Overview remediation tile, on the Inspect and return to original state screen:

1. Open Remediate other software or the combined Overview remediation tile.
2. Select Inspect and return to original state.
3. Select Online connection.
4. Read the privacy notice and consent if you want to continue.
5. Wait for completion. Start a scan or report separately only when you choose that task.

This Online task issues GET requests only to fixed catalog HTTPS sources and does not upload software inventory, paths, product keys, tokens, or reports. A catalog is accepted only after allowlist, signature, schema, and anti-downgrade checks. If refresh fails, VietLicenSure keeps the trusted bundled/cached catalog and remains fully usable Offline.

## Reports and saved files

- The only output directory is `Desktop\BaoCao-VietLicenSure`; exports do not create per-scan subfolders.
- Related HTML, PDF, JSON/XML, and SHA-256 files share one base name with a millisecond timestamp and sit next to each other.
- The summary HTML, detailed PDF, JSON/XML, and SHA-256 files stay together in that shared folder.
- Only the summary HTML opens after completion. Select **Open detailed PDF** in the HTML to review all tables and evidence; PDF/JSON/XML do not open automatically.
- JSON, XML, and CSV are intended for integration, audit, and structured analysis.
- Use a redacted report for external sharing; keep a full report inside the administration team.
- A full report can contain computer name, user name, IP addresses, paths, and a KMS host, but not a complete product key.
- If the report is not visible, select Open report folder or read the path in Recent activity.

### Report privacy

Use a redacted report for external sharing. Keep a full report internal because it can contain the computer name, user name, IP addresses, paths, and a KMS host; VietLicenSure does not write a complete product key into reports.

## Long-running tasks and Stop

Software inventory, signature checks, Office queries, WMI, and PDF generation can take time. Recent activity shows whether work is continuing. A slow-task warning does not itself indicate failure.

### Stop task

Use Stop only when necessary. If remediation was already running, some actions may have completed. Preserve the backup, reopen VietLicenSure, and run a read-only scan before continuing.

## First-run FAQ

**What should I choose first?** Keep Offline enabled, run as a standard user, and select **Check everything**. Review the summary before opening detailed evidence.

**Does a warning mean an application is cracked?** No. VietLicenSure correlates multiple sources and evidence rules; `Unverified`, `Suspicious`, and `Confirmed crack` are different states.

**Why might a portable application be missing?** Portable software may have no Registry install record or may be outside the configured scan roots. Confirm its actual path and shortcut.

**Is every KMS finding unauthorized?** No. An authorized internal KMS must be confirmed against the organization's administrator and licensing records; never approve an unfamiliar server from its name alone.

**Should I approve UAC immediately?** Only when the displayed operation matches the action you just selected. Routine inspection does not require running the entire application as Administrator.

See `FIRST-RUN-FAQ-v5.0.md` for the complete English FAQ, including SmartScreen, PowerShell/permission failures, and safe support reporting. The Vietnamese counterpart is `FAQ-NGUOI-DUNG-MOI-v5.0.md`.

## Common problems

The EXE does not start:

- Extract it from the ZIP and run it from a local drive.
- Download again from the direct EXE link at the start of this guide, verify SHA-256, and scan it with Defender. Do not add an exclusion or disable protection merely to force execution.
- Contact the administrator if a managed-device policy blocks it.

An application is missing:

- Run again as Administrator.
- Confirm that the application has an install record, shortcut, or is in a common portable location.
- Start the application once, close it, and scan again if its path was not registered.

Adobe, Camtasia, Premiere, or another paid product is Unverified:

- This is neither genuine approval nor a crack conclusion.
- Review deep-scan coverage, evidence, and scan-source warnings.
- Update the catalog if needed, scan again, and compare with the vendor account or invoice.

Scan sources are incomplete:

- Use Quick repair scan sources in Windows, Office & software KMS/Activator remediation and scan again.
- Changes remain blocked while an important source is unavailable.

Backup is rejected:

- Select a backup created on the current computer.
- Do not edit, rename, or move individual backup contents.
- Run as Administrator.

Online update fails:

- Continue Offline.
- Check Internet access, DNS, proxy, firewall, and system time before retrying.

PDF is not created:

- Use the HTML report; the scan result remains available.
- Check Microsoft Edge or Google Chrome and use Open report folder.

The task appears stuck:

- Read Recent activity to identify the current step.
- Allow more time for signature or Office scanning on a large computer.
- If it no longer responds, use Stop, preserve any backup, reopen the tool, and scan again.

## Final safety rules

- Inspect first, remediate second.
- Do not act on a filename or keyword alone; read evidence and path information.
- Do not select every item mechanically on a production computer.
- Do not remove a key before a valid replacement is available.
- Do not manually edit backups or evidence reports.
- After a change, always run a post-check and reinstall or activate through an official source.
- If the result remains Unverified, leave it unchanged and confirm with the vendor instead of forcing a conclusion.

## Source and use policy from v4.9

The official executable remains free of charge for the community under its accompanying terms. The project welcomes bug reports, proposals, documentation, translations, testing, and technical contributions. Starting with v4.9, source code is no longer published publicly, is not released under an open-source licence, and is managed by the author through controlled access. The policy changed after the author discovered that VietLicenSure or a predecessor release had been copied, modified, renamed/rebranded or repackaged, then published as a different application without the author's permission or authorization. The purpose is to protect development work, intellectual property, product origin, release integrity, and users from confusing a modified build with an official release.

Controlled material includes implementation source, UI and business logic, detection/remediation rules, build/package/release components, tests, and internal technical documentation. Anyone wishing to review, study, research, security-test, or contribute to the source must request access through `thanhvietit.hopnghia@gmail.com` and receive the author's written approval. Viewing does not itself permit copying, disclosure, modification, repackaging, commercialization, training-data use, rebranding, or removal of attribution. The v5.0 policy publishes a four-stage indicative roadmap through and after July 2027; dates are not firm commitments and may change when security, legal, sensitive-data, or misuse risks require it. See `SOURCE-POLICY-v5.0.md` and `LICENSE-NOTICE.txt` in the official repository.

## Support

- Bug reports: https://github.com/thanhvietithopnghia-rgb/VietLicenSure/issues/new/choose
- Questions and proposals: https://github.com/thanhvietithopnghia-rgb/VietLicenSure/discussions
- Private security reports: https://github.com/thanhvietithopnghia-rgb/VietLicenSure/security/advisories/new
- Zalo: 0978 005 017
- Email and controlled-source access requests: thanhvietit.hopnghia@gmail.com

© 2026 Thanh Viet.
