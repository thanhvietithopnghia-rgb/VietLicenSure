# VietLicenSure — Phần mềm Kiểm tra và Quản lý Bản quyền Hệ thống · v5.0

Published predecessor: 08/12/2026 (2026-12-08); first v5.0 release: 08/09/2026.
Published artifact SHA256: 0C0D5D4C790DD4F4D4296C39040DC9647E77D53F8714D0A35A0A1630102FB4B7.
CURRENT-RELEASE.json / QA-EVIDENCE.json bind that predecessor only.
This development branch has no new executable acceptance. ALL21 Partial;
IndependentSecurityReview=NotReviewed; AtomicRestore=false; FullRuntimePass=false.
Official Self-Signed / ManagedSigned is not public-CA/EV/Store trust.

Release page: https://thanhvietithopnghia-rgb.github.io/VietLicenSure/
Download: https://github.com/thanhvietithopnghia-rgb/VietLicenSure/releases/download/v5.0/VietLicenSure-v5.0.exe
Bugs: https://github.com/thanhvietithopnghia-rgb/VietLicenSure/issues/new/choose
Discussions: https://github.com/thanhvietithopnghia-rgb/VietLicenSure/discussions
Private security reports: https://github.com/thanhvietithopnghia-rgb/VietLicenSure/security/advisories/new

## Archived predecessor documentation

Dates and acceptance statements below describe historical artifacts, not this branch.

# VietLicenSure — Phần mềm Kiểm tra và Quản lý Bản quyền Hệ thống · v5.0

Published baseline: 01/12/2026 (2026-12-01); first v5.0 release: 08/09/2026.
Current published artifact: AA661561A8E907B50435734EFA9A21D384A240A716FDF0C12B621FC947A16D24, 998080 bytes.
CURRENT-RELEASE.json and QA-EVIDENCE.json bind only that artifact; RELEASE-STATUS-v5.0.md defines its scoped acceptance.
Official Self-Signed / ManagedSigned; self-issued signer, SmartScreen may warn, not public-CA/EV/Store signed.
Source reliability changes being prepared have no new executable acceptance. ALL21 Partial; independent security review NotReviewed.

Published release page: https://thanhvietithopnghia-rgb.github.io/VietLicenSure/
Direct executable: https://github.com/thanhvietithopnghia-rgb/VietLicenSure/releases/download/v5.0/VietLicenSure-v5.0.exe
Bug reports: https://github.com/thanhvietithopnghia-rgb/VietLicenSure/issues/new/choose
Discussions: https://github.com/thanhvietithopnghia-rgb/VietLicenSure/discussions
Private security reports: https://github.com/thanhvietithopnghia-rgb/VietLicenSure/security/advisories/new

## Historical records — not current acceptance

The inherited document below is preserved byte-for-byte. Earlier dates, preparation notices and packaging-only claims describe their original historical scope, not acceptance of the source now being prepared. Current functional instructions remain applicable unless superseded by RELEASE-STATUS-v5.0.md.

## Published predecessor and packaging dates

First v5.0 release date: 08/09/2026. Packaging metadata correction: 29/11/2026. The metadata correction retained the D0FE897F executable; it did not establish acceptance for a new build. The Assistant UI fix in this source tree still requires its own signed candidate and artifact-bound QA.

> Published metadata baseline: 21/11/2026. Source build preparation on 23/11/2026 has no new artifact acceptance.

# Vệ sinh phát hành và tài liệu — VietLicenSure v5.0

## Danh tính chuẩn

- Tên ngắn: `VietLicenSure`.
- Tên đầy đủ: `VietLicenSure — Phần mềm Kiểm tra và Quản lý Bản quyền Hệ thống`.
- Phiên bản sản phẩm và phát hành: `v5.0`; phát hành lần đầu: `08/09/2026`; nội dung/gói hiện hành cập nhật đến: `17/11/2026`.
- Tệp chạy: `VietLicenSure-v5.0.exe`.
- Kho phát hành: <https://github.com/thanhvietithopnghia-rgb/VietLicenSure>.

Ngày 06/09/2026, v5.0 chính thức đổi tên từ **Tool Kiểm Tra Máy Tính — Công cụ kiểm tra cấu hình máy và bản quyền phần mềm** thành **VietLicenSure — Phần mềm Kiểm tra và Quản lý Bản quyền Hệ thống**. `Viet` thể hiện phần mềm do người Việt phát triển, `Licen` rút gọn từ `License`, còn `Sure` thể hiện mục tiêu kết quả rõ ràng và có kiểm chứng trong phạm vi bằng chứng kỹ thuật.

## Việc đã làm trong gói vệ sinh

- Đồng bộ tên sản phẩm trong launcher, giao diện, báo cáo, tài liệu Việt/Anh, website, manifest cập nhật, provenance, SBOM và script đóng gói.
- Đổi tên các artifact mang thương hiệu hiện hành: EXE, launcher source/manifest, icon, CMD và script đóng gói MSIX.
- Bổ sung Bắt đầu nhanh, Giới hạn đã biết và verifier chống version/date/name drift.
- Giữ riêng gói người dùng với mã nguồn/maintainer; mọi tệp phát hành phải nằm trong `RELEASE-SHA256SUMS.txt`.
- Nhãn phát hành là `Official Self-Signed`, trust mode kỹ thuật `OfficialSelfSigned`; mọi bề mặt phải ghi rõ self-signed và không được mô tả là public-CA/EV/Store-signed.

## Ngoại lệ legacy bắt buộc

Một số chuỗi tên cũ được giữ có chủ đích và chỉ được phép ở phạm vi sau:

- Đoạn lịch sử mô tả lần đổi tên và tên artifact cũ trong các mốc trước v5.0.
- Đường dẫn dữ liệu, entropy và mutex legacy dùng để đọc/migrate dữ liệu cũ mà không làm mất backup, timeline hoặc cấu hình.
- `PackageIdentityName`, package family và reserved name do Microsoft Partner Center đã cấp. MSIX hiển thị `VietLicenSure`, còn các giá trị identity legacy chỉ phục vụ tương thích Store.
- `docs/archive/v4.x/RELEASE-NOTES-v4.9.md` là hồ sơ lịch sử nguyên bản, không phải tên sản phẩm hiện hành.

Không được mở rộng ngoại lệ này sang tiêu đề giao diện, báo cáo mới, URL tải, tên EXE hoặc mô tả phát hành hiện tại.

## Tài liệu mang hậu tố cũ

Các tệp `*-v4.8.md`, `RELEASE-NOTES-v4.9.md` và `SOURCE-POLICY-v4.9.md` được lưu trong `docs/archive/v4.x/` để truy vết lịch sử. Chúng không phải baseline hiện hành và không được dùng riêng để tuyên bố trạng thái QA v5.0. Tài liệu hiện hành gồm `CURRENT-SECURITY-BASELINE-v5.0.md`, `README.md`, `QUICK-START-v5.0.md`, `KNOWN-LIMITATIONS-v5.0.md`, `RELEASE-NOTES-v5.0.md` và hai tệp lịch sử phiên bản.

## Cổng kiểm tra

Chạy trước mọi build và đóng gói:

```powershell
powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File .\VERIFY-RELEASE-HYGIENE.ps1
```

Verifier phải dừng phát hành nếu tên, URL, phiên bản, ngày, file chính, tài liệu bắt buộc hoặc phạm vi ngoại lệ legacy bị lệch.

Current publication 09/12/2026. CURRENT-RELEASE.json defines exact artifact authority, not historical branch prose.
