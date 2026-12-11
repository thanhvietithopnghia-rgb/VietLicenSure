# VietLicenSure v5.0 — Quick Start / Bắt đầu nhanh

- **EXE:** VietLicenSure-v5.0.exe · 993,984 bytes
- **Build:** 5.0-production-20261211-r2
- **Build date / Ngày build:** 2026-12-11 (not a publication date / không phải ngày công bố)
- **SHA-256:** 2E21914837C56D799E302027BE9B90FE4AD1AF0734A854EF7AD4AD7EC2CB0C55
- **Channel / Kênh:** Official Self-Signed (not public-CA, EV or Store / không phải CA công khai, EV hay Store)

[Release / Bản phát hành](https://github.com/thanhvietithopnghia-rgb/VietLicenSure/releases/tag/v5.0) · [Packaging / Đóng gói](README-PACKAGING-v5.0.md) · [Status / Trạng thái](RELEASE-STATUS-v5.0.md)

## 1. Verify before running / Xác minh trước khi chạy

Extract the official ZIP into an empty folder; run the command in that folder. Require ‘PACKAGING: PASS’ and exit code 0; stop on mismatch. The repository checkout is not the distribution.

Giải nén ZIP chính thức vào thư mục trống rồi chạy lệnh trong thư mục đó. Yêu cầu ‘PACKAGING: PASS’ và mã thoát 0; dừng nếu không khớp. Không dùng cây repository thay cho gói phân phối.

    powershell.exe -NoProfile -File .\VERIFY-PACKAGING.ps1

For a standalone EXE, compare the exact SHA-256 above and check the Authenticode signer and timestamp. Consult the [English guide](https://thanhvietithopnghia-rgb.github.io/VietLicenSure/guide-en.html#verify-package) or [hướng dẫn tiếng Việt](https://thanhvietithopnghia-rgb.github.io/VietLicenSure/huong-dan.html#verify-package). SmartScreen may warn; do not disable protections, install a root certificate to suppress warnings, or bypass organizational policy.

Nếu chỉ tải EXE, đối chiếu SHA-256 ở trên, kiểm tra người ký Authenticode và dấu thời gian theo hướng dẫn. SmartScreen có thể cảnh báo; không tắt bảo vệ, cài chứng thư gốc để bỏ cảnh báo hoặc bỏ qua chính sách của tổ chức.

## 2. Start Offline / Bắt đầu Offline

Use the Offline defaults. Choose Quick, Standard or Deep for the evidence you need. Preview and use Dry Run before any change; only accept an expected UAC prompt. Online requires your action for the session: signed catalog first, then a version check; no automatic installation. Assistant knowledge is a separate reference-only feed. LAN is separate.

Giữ mặc định Offline. Chọn Quick, Standard hoặc Deep tùy bằng chứng cần thu thập. Xem trước và dùng Dry Run trước khi thay đổi; chỉ chấp nhận yêu cầu UAC đúng tác vụ. Online cần bật chủ động trong phiên: xác minh danh mục đã ký trước, rồi kiểm tra phiên bản; không tự cài. Tri thức Trợ lý là nguồn tham khảo riêng. LAN dùng công tắc riêng.

## 3. Check scope and keep reports local / Xem phạm vi và giữ báo cáo cục bộ

ALL21 Partial; independent security review: NotReviewed. The exact executable was verified for Offline startup and normal close in VI/EN (Windows 11 25H2). Central Dashboard rendering was checked in host Edge with synthetic data only. No full runtime, product-restore, guest-browser, live LAN or Online UI pass. The Vietnamese Office tile still displays “Not detected”. Local masked reports are not anonymous: reports can still be linked to the same device and may contain sensitive information. Use the issue template with the version, steps to reproduce, and non-sensitive details. Check screenshots before sharing. Do not attach reports, logs, or support ZIPs to public issues.

ALL21 Partial; đánh giá bảo mật độc lập: NotReviewed. Đã kiểm tra mở Offline và đóng bình thường trên đúng EXE ở hai ngôn ngữ Việt–Anh (Windows 11 25H2). Central Dashboard chỉ được kiểm tra hiển thị bằng Edge trên máy chủ thử nghiệm với dữ liệu mô phỏng. Chưa nghiệm thu toàn bộ chức năng, thử khôi phục bằng sản phẩm, trình duyệt trong máy ảo, LAN thực hay giao diện Online. Ô Office tiếng Việt còn chữ “Not detected”. Báo cáo cục bộ đã che bớt thông tin không phải là báo cáo ẩn danh: vẫn có thể liên hệ các báo cáo với cùng một thiết bị và vẫn có thể chứa thông tin nhạy cảm. Dùng mẫu báo lỗi, ghi phiên bản, bước tái hiện và thông tin không nhạy cảm. Kiểm tra ảnh chụp trước khi chia sẻ. Không đính kèm báo cáo, nhật ký hoặc ZIP hỗ trợ lên Issues công khai.

## Archived predecessor documentation

The original text below is historical, including its download guidance; it does not describe this build or supersede the Quick Start above.

Phần dưới là tài liệu lưu trữ, kể cả hướng dẫn tải; không mô tả build này và không thay cho hướng dẫn ở trên.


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

# Bắt đầu nhanh với VietLicenSure v5.0

**Tên đầy đủ:** VietLicenSure — Phần mềm Kiểm tra và Quản lý Bản quyền Hệ thống
**Phiên bản:** `v5.0`
**Ngày phát hành lần đầu:** `08/09/2026`
**Nội dung và gói hiện hành cập nhật đến:** `17/11/2026`
**Kênh:** `Official Self-Signed` — phát hành chính thức; trust mode kỹ thuật `OfficialSelfSigned`
**Trạng thái hiện hành:** `RELEASE-STATUS-v5.0.md`

## 1. Xác minh trước khi chạy

Chỉ tải trực tiếp từ <https://github.com/thanhvietithopnghia-rgb/VietLicenSure/releases/download/v5.0/VietLicenSure-v5.0.exe>. Với gói đầy đủ, giữ nguyên toàn bộ tệp rồi nhấp đúp:

```bat
VERIFY-RELEASE.cmd
```

Kết quả phải là `0 lỗi`. Script tự định vị thư mục phát hành và kiểm tra tập tệp đóng, mọi checksum, JSON, bốn chữ ký CMS exact-byte, chứng thư công bố, phiên bản, Build ID, Authenticode, update manifest và SBOM.

Nếu chỉ có EXE, đối chiếu thủ công với `RELEASE-SHA256SUMS.txt`:

```powershell
Get-FileHash .\VietLicenSure-v5.0.exe -Algorithm SHA256
Get-AuthenticodeSignature .\VietLicenSure-v5.0.exe |
  Format-List Status,StatusMessage,SignerCertificate,TimeStamperCertificate
```

Chứng thư hiện tại là chứng thư tự ký được launcher ghim và được công bố dưới tên `CONTENT-SIGNING-CERTIFICATE.cer`. Fingerprint SHA-1 là `ABE70696679B1D8987A2D5B1F6C1C6909D364CEA`; fingerprint SHA-256 là `A42B00D863D4770B47F21FFF756545249D58DD59691AD9E05C02048C104F9FC9`. `Status = Valid` và timestamp không đồng nghĩa Windows sẽ hiển thị nhà phát hành công khai; SmartScreen vẫn có thể cảnh báo.

Không mở/lưu lại hoặc đổi CRLF/LF của bốn tệp JSON trước khi kiểm tra `.p7s`: CMS ký byte thực của tệp. Xem `RELEASE-VERIFICATION-v5.0.md` để có lệnh PowerShell/OpenSSL chính xác.

## 2. Nếu SmartScreen cảnh báo

Không tắt SmartScreen, Microsoft Defender, không thêm ngoại lệ và không hạ policy của máy.

1. Xác nhận tệp đến từ trang Releases chính thức.
2. Yêu cầu SHA-256, signer, timestamp và verifier của gói cùng đạt theo bước 1.
3. Nếu hash sai, `HashMismatch`, `NotSigned`, signer không khớp, thiếu timestamp hoặc CMS lỗi: **dừng sử dụng**, xóa bản tải lỗi và tải lại từ nguồn chính thức.
4. Nếu mọi kiểm tra đều đạt nhưng SmartScreen vẫn cảnh báo do chứng thư OfficialSelfSigned tự ký, trên máy cá nhân bạn có thể chủ động chọn **More info → Run anyway**. Trên máy cơ quan/doanh nghiệp hoặc khi không có tùy chọn này, hãy dừng và liên hệ quản trị viên.

Không cài chứng thư vào Trusted Root chỉ để làm mất cảnh báo. Xem thêm `FAQ-NGUOI-DUNG-MOI-v5.0.md`.

## 3. Chọn đúng thao tác

1. Mở `VietLicenSure-v5.0.exe`; phần mềm khởi động ở chế độ Offline.
2. Chọn **Kiểm tra toàn bộ** nếu cần bức tranh tổng quan, hoặc mở trực tiếp một trong mười chức năng chính.
3. Dùng Quick cho kiểm tra nhanh, Standard cho kiểm tra thông thường và Deep khi cần bằng chứng sâu hơn.
4. Đọc thẻ tổng quan trước, sau đó mở HTML/PDF hoặc JSON chi tiết nếu cần đối chiếu.
5. Chỉ bật Online khi chủ động cho phép kết nối trong phiên hiện tại. Sau xác nhận, VietLicenSure cập nhật catalog ký số trước rồi kiểm tra phiên bản ứng dụng; không tự tải/cài, chạy kiểm tra/báo cáo hay hỏi mức riêng tư và lần mở sau vẫn Offline. LAN doanh nghiệp dùng công tắc riêng.

## 4. Trước mọi thao tác khắc phục

- Luôn xem trước và chạy **Dry Run** trước.
- Chọn đúng đối tượng; không xử lý toàn máy khi chỉ có một mục cần xem xét.
- Tạo backup và kiểm tra khả năng khôi phục.
- Chỉ chấp nhận UAC khi tên tác vụ đúng với thao tác vừa chọn.
- Đợi hậu kiểm hoàn tất; `VerifiedClean` không phải chứng nhận pháp lý về quyền sử dụng.

## 5. Báo cáo và hỗ trợ

Báo cáo được lưu cục bộ trong `Desktop\BaoCao-VietLicenSure`. Bản chia sẻ mặc định che định danh; vẫn cần đọc lại trước khi gửi ra ngoài. Trợ lý tích hợp tra cứu Offline toàn bộ hướng dẫn, lịch sử từ v1.0.0 đến v5.0 và cách dùng mọi chức năng đã được tài liệu hóa.

- Báo lỗi: <https://github.com/thanhvietithopnghia-rgb/VietLicenSure/issues/new/choose>
- Hỏi đáp và đề xuất: <https://github.com/thanhvietithopnghia-rgb/VietLicenSure/discussions>
- Báo cáo bảo mật riêng tư: <https://github.com/thanhvietithopnghia-rgb/VietLicenSure/security/advisories/new>
- Email và yêu cầu truy cập mã nguồn: `thanhvietit.hopnghia@gmail.com`

Đọc thêm: `FAQ-NGUOI-DUNG-MOI-v5.0.md`, `HUONG-DAN.txt`, `KNOWN-LIMITATIONS-v5.0.md`, `RELEASE-NOTES-v5.0.md`, `RELEASE-VERIFICATION-v5.0.md`, `DOCUMENTATION-MAP-v5.0.md` và `LICH-SU-PHIEN-BAN.txt`. Trạng thái nghiệm thu mới nhất chỉ được duy trì tại `RELEASE-STATUS-v5.0.md`.

Nguồn điều phối trạng thái phát hành chính thức: CURRENT-RELEASE.json / RELEASE-STATUS-v5.0.md; bản công khai 09/12/2026.
