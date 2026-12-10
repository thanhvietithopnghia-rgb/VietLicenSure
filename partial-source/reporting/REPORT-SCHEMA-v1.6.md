# Report Schema 1.6 — VietLicenSure v5.0

`Tool-ReportSchema.ps1` là nguồn chuẩn. JSON và XML dùng chung một envelope; mọi báo cáo phải qua `Test-ToolReportEnvelope`.

## Trường chung

- `SchemaVersion`: `1.6`
- `ReportSchemaVersion`: `1.6`
- `ReportKind`: một trong chín loại bên dưới
- `ToolVersion`: phiên bản VietLicenSure tạo báo cáo, hiện tại `5.0`
- `ToolName`
- `CreatedAt`: ISO 8601
- `ComputerName`: tên máy hoặc giá trị thay thế theo ngôn ngữ/module (ví dụ `AN_DANH` hoặc `REDACTED`) khi bật chế độ che; giá trị thay thế không có nghĩa báo cáo đã được ẩn danh
- `ModuleResult`: module result schema 1.0
- `Export`: format, privacy mode và output path

VietLicenSure có thể bổ sung các object `Capabilities`, `Compatibility`, `Localization` và `Offline`; consumer phải bỏ qua extension field không biết nhưng vẫn từ chối sai trường bắt buộc/schema.

## Phạm vi che định danh của báo cáo cục bộ

Với `InventoryAndLicense`, `Redacted=true` cho biết báo cáo cục bộ đã áp dụng chế độ che một số trường định danh; không phải xác nhận đã ẩn danh, đã quét hết bí mật hoặc có thể chia sẻ. Chế độ này lược trường lệnh của tác vụ theo lịch, dịch vụ và autorun, cũng như các trường hậu tố khóa Windows/Office đã biết. Báo cáo vẫn có thể chứa dữ liệu kiểm kê kỹ thuật và dữ liệu nhạy cảm từ nguồn khác. Nhãn thay thế của phát hiện chỉ có ý nghĩa trong một báo cáo, không dùng làm danh tính ổn định để so sánh từng phát hiện qua các lần quét. `MachineBinding` là tham chiếu ổn định có thể xuất hiện trong JSON/XML để kiểm tra các lần quét trên cùng máy và phục vụ lịch sử/kiểm kê gia tăng; nó cho phép liên kết báo cáo và không phải thông tin xác thực. `FullInternal` giữ chi tiết để sử dụng cục bộ. Không gửi nguyên báo cáo ở cả hai chế độ.

ZIP hỗ trợ là artifact riêng, không phải report envelope: bản tóm tắt lấy số liệu tổng hợp và trường kỹ thuật trong danh sách cho phép, thay vì đóng gói nguyên JSON/XML/HTML/PDF của báo cáo cục bộ. Kiểm tra từng tệp trong ZIP trước khi gửi, chỉ dùng kênh hỗ trợ hạn chế truy cập được phê duyệt và không đính kèm ZIP, báo cáo, log hoặc bằng chứng gốc lên Issues/Discussions. Các cờ và quy tắc dành riêng cho Fleet export không áp dụng cho báo cáo cục bộ hoặc ZIP hỗ trợ.

## Chín ReportKind

| ReportKind | Trường nghiệp vụ tối thiểu |
| --- | --- |
| `InventoryAndLicense` | `ToolName`, `CreatedAt`, `Mode` |
| `CleanupCompliance` | `ReadyForOfficialActivation`, `ScanWarningCount`, `HandlingGuidance` |
| `LicenseForensics` | `Overall`, `RiskScore`, `HighCount`, `ReviewCount` |
| `DeepScanDecision` | `AccessDenied`, `Overall`, `HighCount`, `ReviewCount`, `ReportPath` |
| `ScanSourceRepair` | `RepairAttempted`, `RecheckPassed`, `StartupTypeChanged`, `RollbackApplied`, before/after state |
| `CertificateAudit` | `CreatedAt`, `Overall`, signature counts, `Targets` |
| `PluginEvaluation` | `CreatedAt`, plugin/rule/finding counts |
| `LicenseTimeline` | `CreatedAt`, `ChainValid`, event/change counts |
| `EnterpriseInventory` | `CreatedAt`, client/device/network/license/privacy fields |

## JSON

### Report publication and product identity (review correction, 2026-11-03)

`Export-ToolReportPackage` and `Export-ToolTextReportPresentation` publish a new immutable
`<base>-report-<GUID>` directory on every successful export. Use the returned paths and
`ExportDirectory`; do not reconstruct paths as `<BasePath>.html`. HTML/PDF links remain
relative within the generation. JSON/XML `Export` paths name the final directory, not
temporary staging. A failed export leaves previous generations and legacy flat files
unchanged. Incomplete `.report-<GUID>.staging` directories are not published reports;
normal failure cleans them, while a process/power interruption can leave an orphan for
manual cleanup. Old generations are intentionally retained. An unavailable optional PDF
is omitted from the new generation, never borrowed from a prior report.

Fleet Windows identity is derived from structured `OperatingSystem.Edition` and
`BuildNumber`, not the display name, product key or activation identifier. Supported
Windows 10 builds are 10240, 10586, 14393, 15063, 16299, 17134, 17763, 18362, 18363,
19041–19045; Windows 11 builds are 22000, 22621, 22631, 26100, 26200. Catalog IDs include
`windows-11-pro`, `windows-11-home`, `windows-10-pro`; N, Single Language, Education,
Enterprise and Pro Education/Workstations editions remain distinct. LTSC, Server,
unlisted editions/builds and missing identity fields remain unknown, not inferred.

Office Click-to-Run identity preserves each exact comma-separated `ProductReleaseIds`
entry, lowercased with prefix `office-c2r:` (for example
`office-c2r:home2024retail`, `office-c2r:proplus2024volume`). Retail/Volume, suite,
year and subscription IDs are not interchangeable; duplicate IDs count once. Missing
or malformed release evidence, including legacy/MSI-only reports, remains unknown.
Entitlement `CatalogProductId` must match this exact observed identity. Older manually
named IDs are not silently migrated. Inspect reconciliation `Observations` for the
reported IDs before recording an entitlement. Technical identity alone does not prove
legal entitlement: verified documents, assignments and metric evidence remain required.

- UTF-8.
- Giữ kiểu boolean/number/array/object.
- Không xuất trường chuyên biệt chứa khóa sản phẩm đầy đủ; quy tắc này không bảo đảm văn bản thu thập từ các nguồn khác không có dữ liệu nhạy cảm.
- Khi bật chế độ che, áp dụng các quy tắc che đã định trước khi serialize.
- Không chấp nhận `ReportKind` ngoài allowlist.

## XML

- UTF-8, root `ToolReport`.
- Không DTD/external entity.
- Thuộc tính `type`: `object`, `array`, `string`, `boolean`, `number`, `null`.
- Item trong mảng dùng element `Item`.

Strings containing characters forbidden by XML 1.0 (including NUL, invalid control
characters and unpaired UTF-16 surrogates) retain `type="string"` and add
`encoding="base64-utf16le"`. Decode the element text as Base64, then interpret each
two bytes as one little-endian UTF-16 code unit, preserving even unpaired units.
Do not display the Base64 text as the original value or silently discard controls.
Ordinary legal XML strings remain ordinary escaped text without this attribute.
JSON keeps the original value under its existing JSON escaping contract. XML text
line endings use character entities where needed to preserve CR/LF on parsing.

## HTML/PDF export schema 1.4

HTML là presentation, không phải nguồn dữ liệu machine-readable:

- CSP `default-src 'none'`;
- CSS nhúng, không JavaScript/iframe/remote asset;
- responsive screen + dark preview;
- A4 print CSS;
- offline safety validation trước package/PDF.

HTML là bản tổng quan không có bảng dài: chỉ giữ cấu hình chính, kết luận, cảnh báo, hướng xử lý và hướng dẫn mở PDF. PDF được tạo từ một presentation chi tiết riêng theo Edge→Chrome, giữ toàn bộ bảng và bằng chứng. Mỗi lượt trình duyệt đọc HTML và ghi PDF trung gian trong profile tạm đã khóa ACL; chỉ tiến trình VietLicenSure mới chép PDF hợp lệ về thư mục báo cáo. Cách này giữ đúng CSS khi VietLicenSure chạy nâng quyền hoặc đích thuộc hồ sơ người dùng khác, đồng thời cho phép Chrome tiếp quản nếu Edge lỗi. Word chỉ còn là fallback cho presentation cơ bản không mang theme PDF; báo cáo chi tiết `v4.8-classic-a4` sẽ fail closed để không tạo tài liệu sai bố cục. Không có engine phù hợp thì PDF có thể vắng mặt nhưng JSON/XML/HTML vẫn hợp lệ và HTML thông báo rõ trạng thái này.

Ở màn hình rộng, HTML cân năm thẻ kết quả nhanh trên một hàng; màn hình hẹp tự giảm số cột. Mỗi kết luận có hai ô con riêng cho Mức xác minh và Hướng xử lý. Chân presentation chi tiết dùng hai hàng cố định (tên công cụ, sau đó thông tin tác giả/hỗ trợ) để PDF không ép hoặc cắt chữ.

Schema 1.4 dùng ngắt trang A4 an toàn cho PDF và metadata `HtmlPresentation=Summary`, `PdfPresentation=Detailed`. Presentation PDF chi tiết mang chủ đề `v4.8-classic-a4`, khóa giao diện A4 sáng, khung xanh, năm thẻ trạng thái và mật độ bảng của v4.8 trong khi vẫn giữ toàn bộ dữ liệu v4.9. Các nhóm thẻ kết quả mang lớp đếm cột `cards-count-N`; vì vậy năm thẻ Windows, Office, dấu hiệu, rà soát và Online/Offline giữ trên cùng một hàng khi in PDF, còn màn hình hẹp vẫn tự co. Báo cáo legacy từ v4.8 có thể nằm trực tiếp trong `Desktop\BaoCao-VietLicenSure`. Package hiện hành tạo một thư mục generation riêng cho mỗi lần xuất; các tệp đã xác minh được công bố cùng nhau bằng directory rename. Không ghi đè bộ báo cáo trước; xem Report generation integrity bên dưới. Khi hoàn tất, VietLicenSure mở HTML tổng quan và người dùng chọn nút trong HTML để mở đúng PDF đầy đủ.

## Artifact quản trị v5 ngoài envelope ReportKind

Các artifact dưới đây có hợp đồng riêng và **không** được gắn giả một trong chín `ReportKind` của schema 1.6. Consumer phải chọn parser theo loại artifact, không dựa vào phần mở rộng hoặc parse HTML thay JSON.

### Fleet export schema 1.0

`Export-ToolEnterpriseFleetReport` tạo một thư mục staging rồi chỉ publish cả thư mục khi các output được yêu cầu đã thành công. JSON fleet có các trường chính:

- `SchemaVersion`, `ToolVersion`, `CreatedAtUtc`, `ClientCount`;
- `Selection`: số client nguồn/được chọn/bị loại, giới hạn tuổi và số ID lọc;
- `Freshness`: ngưỡng stale cùng số client current/stale; timestamp thiếu hoặc sai được tính là stale;
- `Privacy`: `RedactSensitive`, danh sách trường đã che, `FullProductKeysIncluded=false`, `InternalSourcePathsIncluded=false` và `CsvFormulaProtection=true`;
- `Formats` và `Clients`; mỗi client chỉ chứa định danh/địa chỉ đã áp chính sách privacy, thời gian/freshness, trạng thái/kênh Windows và Office, last-5 khi được phép, cùng cờ cho phép thay đổi license từ xa.

Các format hỗ trợ là JSON, CSV, HTML và PDF. Redaction là mặc định; xuất dữ liệu nhạy cảm cần lựa chọn quản trị rõ ràng nhưng vẫn không bao gồm product key đầy đủ. CSV trung hòa ô có thể bị spreadsheet hiểu là công thức. HTML phải qua kiểm tra offline-safe. Nếu PDF nằm trong danh sách format mà converter không tạo được tệp, toàn bộ yêu cầu phải báo lỗi thay vì trả thành công giả. Manifest `*-SHA256SUMS.txt` chỉ liệt kê artifact đã được publish thành công.

Trong quy trình Fleet riêng, chỉ xem xét gửi tệp fleet có `Privacy.RedactSensitive=true` tới người nhận được phép, sau khi quản trị viên kiểm tra nội dung và chọn kênh hạn chế truy cập được phê duyệt. Cờ này không xác nhận ẩn danh hay cho phép đăng công khai. Bản không redact là artifact nội bộ. Object kết quả của hàm/CLI có thể chứa đường dẫn cục bộ và không dùng thay tệp fleet đã kiểm tra.

### CLI headless

`Tool-EnterpriseCli.ps1` ghi đúng một object JSON nén ra stdout. Thành công dùng `Success=true`, `Action` và trường kết quả tương ứng; lỗi dùng `Success=false`, `Action`, `Error` và exit code khác 0. Action được phép là `FleetExport`, `ServerStatus`, `ClientSnapshot`. `FleetExport` mặc định redact và chỉ bỏ redact khi quản trị viên truyền lựa chọn sensitive; `ServerStatus` không trả dữ liệu nhạy cảm; `ClientSnapshot` ghi file cục bộ và khai báo `FullProductKeysIncluded=false`. CLI không biến output presentation thành nguồn dữ liệu chuẩn thay cho JSON.

Stdout CLI là control-plane output dành cho automation, không phải public report: nó có thể chứa output path hoặc thông báo lỗi môi trường. Khi cần gửi dữ liệu Fleet cho người nhận được phép, dùng tệp fleet đã che và đã kiểm tra theo quy trình Fleet ở trên; không gửi nguyên stdout.

### Intune/MDM deployment manifest schema 1.0

`Manage-ToolEnterpriseDeployment.ps1` quản lý một allowlist payload chương trình qua `Install`, `Detect`, `Repair`, `Uninstall`. Manifest cài đặt gồm `SchemaVersion`, `InstalledAtUtc`, danh sách `Files` với SHA-256, `ContainsSecrets=false`, `NetworkConfigurationManaged=false`, `SourceTrustMode` và `SourceManifestSha256`. Production Install/Repair phải ghim SHA-256 của source manifest tin cậy; Detect có thể so desired manifest hash để bản cũ không được báo compliant chỉ vì tự nhất quán. Đây là manifest triển khai, không phải report envelope và không chứa pairing code, secret, report hoặc network policy.

Deployment manifest và JSON trạng thái có thể chứa target path/source trust metadata; chúng dành cho MDM nội bộ, không được phân loại là public-safe artifact. Log đưa ra ngoài phải redact path và error chi tiết theo chính sách của tổ chức.

### VM public-safe summary schema 1.0

`New-ClientVmTestSummary.ps1` chỉ chấp nhận các platform và verifier trong allowlist, cùng commit 40 ký tự hex và danh tính OS khớp policy. JSON tổng hợp gồm `SchemaVersion`, `GeneratedAtUtc`, số platform/result Passed/Failed/Missing, `Status`, `SourceCommit` và `Results`. Mỗi row công khai chỉ giữ platform, trạng thái, caption/build/UBR/DisplayVersion Windows, giá trị expected, `OsIdentityVerified`, phiên bản PowerShell, commit, thời gian UTC và tên/exit code/trạng thái verifier.

Tóm tắt public-safe không mang `OutputTail`, raw stdout/stderr, đường dẫn runner hoặc trường tùy ý từ input. `Missing` và sai danh tính OS làm summary không đạt; kết quả từ các platform khác commit bị từ chối. Schema chỉ mô tả định dạng bằng chứng: trạng thái thực tế vẫn phải đọc từ [SECURITY-TEST-RESULTS.md](SECURITY-TEST-RESULTS.md), hiện chưa được suy diễn từ việc workflow tồn tại.

## Integrity package của report envelope 1.5

Với package thuộc một trong chín `ReportKind`, `*-SHA256SUMS.txt` liệt kê mọi artefact tạo thành công, trừ chính manifest. Fleet export dùng hợp đồng/manifest riêng đã mô tả ở trên. Consumer của report envelope 1.6:

1. xác minh SHA-256;
2. kiểm tra `SchemaVersion`, `ReportSchemaVersion`, `ReportKind`, `ToolVersion`;
3. kiểm tra dữ liệu bắt buộc theo kind;
4. không parse HTML thay JSON/XML;
5. xử lý Offline/compatibility status như metadata, không như chứng cứ pháp lý.

### Report generation integrity

New package Export.GenerationIntegrityVersion is 1.0. Required HTML/JSON/XML (and successful optional PDF) are rehashed and parsed before directory rename. Manifest membership is closed, flat, duplicate-free and confined to the generation; XML DTDs are prohibited. This detects corruption, not authenticated authorship or power-loss durability. Result Center exposes IntegrityStatus/IntegrityReason; Verified generations may be reused, UnverifiedLegacy remains viewable but stale, and Corrupt/Incomplete reports are excluded from findings/comparison with RejectedReports diagnostics. Files are never deleted as a result of validation. Retention is unchanged.
