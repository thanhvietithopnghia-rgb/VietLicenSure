# VietLicenSure v5.0 — Official Self-Signed

- **EXE:** VietLicenSure-v5.0.exe · 993,984 bytes
- **Build:** 5.0-production-20261211-r2
- **Build date / Ngày build:** 2026-12-11 (not a publication date / không phải ngày công bố)
- **EXE SHA-256:** 2E21914837C56D799E302027BE9B90FE4AD1AF0734A854EF7AD4AD7EC2CB0C55
- **Official ZIP SHA-256:** 7369D8234A460169E545C05748F51A673A830E36B588AFB7C4025604411DA0E4

[Release / Bản phát hành](https://github.com/thanhvietithopnghia-rgb/VietLicenSure/releases/tag/v5.0) · [Quick Start / Bắt đầu nhanh](QUICK-START-v5.0.md) · [English documentation](https://thanhvietithopnghia-rgb.github.io/VietLicenSure/documentation-en.html) · [Tài liệu tiếng Việt](https://thanhvietithopnghia-rgb.github.io/VietLicenSure/tai-lieu.html)

## Scope / Phạm vi

**EN:** ALL21 Partial; independent security review: NotReviewed. The exact executable was verified for Offline startup and normal close in VI/EN (Windows 11 25H2). Central Dashboard rendering was checked in host Edge with synthetic data only. No full runtime, product-restore, guest-browser, live LAN or Online UI pass. The Vietnamese Office tile still displays “Not detected”. The reconciliation update distinguishes unknown values from zero and flags overlapping device groups without assigning them. No fleet accuracy or licensing entitlement claim. Availability, public download, CI and Pages verification are separate from build and QA evidence.

**VI:** ALL21 Partial; đánh giá bảo mật độc lập: NotReviewed. Đã kiểm tra mở Offline và đóng bình thường trên đúng EXE ở hai ngôn ngữ Việt–Anh (Windows 11 25H2). Central Dashboard chỉ được kiểm tra hiển thị bằng Edge trên máy chủ thử nghiệm với dữ liệu mô phỏng. Chưa nghiệm thu toàn bộ chức năng, thử khôi phục bằng sản phẩm, trình duyệt trong máy ảo, LAN thực hay giao diện Online. Ô Office tiếng Việt còn chữ “Not detected”. Bản này phân biệt chưa xác định với số 0 và đánh dấu nhóm thiết bị chồng lấn mà không tự phân bổ. Không kết luận độ chính xác trên nhiều máy hay quyền sử dụng phần mềm. Việc công bố, tải công khai, CI và Pages được xác minh riêng.

## Verification and privacy / Xác minh và quyền riêng tư

**EN:** Extract the official ZIP into an empty folder; run the command below there and require ‘PACKAGING: PASS’ with exit code 0. See the [verification guide](https://thanhvietithopnghia-rgb.github.io/VietLicenSure/guide-en.html#verify-package) for the standalone EXE check. Official Self-Signed is not public-CA, EV or Store signing; SmartScreen may warn. Do not bypass security policy.

Local masked reports are not anonymous: reports can still be linked to the same device and may contain sensitive information. Keep reports on the device. The minimized support ZIP contains a structured summary and optional warning/error counts, not original reports or raw logs. That does not make it safe to share externally. Check every file and send only if necessary through an approved restricted support channel. Do not post reports or the ZIP in public Issues or Discussions.

**VI:** Giải nén ZIP chính thức vào thư mục trống; chạy lệnh dưới đây trong thư mục đó và yêu cầu ‘PACKAGING: PASS’ với mã thoát 0. Xem [hướng dẫn xác minh](https://thanhvietithopnghia-rgb.github.io/VietLicenSure/huong-dan.html#verify-package) để kiểm tra EXE tải riêng. Official Self-Signed là chữ ký tự ký, không phải CA công khai, EV hoặc Store; SmartScreen có thể cảnh báo. Không bỏ qua chính sách bảo mật.

Báo cáo cục bộ đã che bớt thông tin không phải là báo cáo ẩn danh: vẫn có thể liên hệ các báo cáo với cùng một thiết bị và vẫn có thể chứa thông tin nhạy cảm. Giữ báo cáo trên thiết bị. Tệp ZIP hỗ trợ tối giản gồm bản tóm tắt có cấu trúc và số lượng cảnh báo/lỗi nếu có, không gồm báo cáo gốc hay nhật ký thô. Điều này không bảo đảm an toàn khi chia sẻ ra ngoài. Kiểm tra từng tệp và chỉ gửi khi cần qua kênh hỗ trợ hạn chế truy cập đã được phê duyệt. Không đăng báo cáo hoặc ZIP lên Issues hay Discussions công khai.

    powershell.exe -NoProfile -File .\VERIFY-PACKAGING.ps1

## Online knowledge and selected source / Tri thức Online và mã nguồn chọn lọc

The separate Online Assistant knowledge feed (1.37.0) is reference-only and not evidence of Online UI acceptance for this executable. Updates require explicit user action. The [selected-source kit](partial-source/README.md) consists of 16 selected files and its README; it is proprietary source-available, not open source. The selected kit and dated ZIPs retain their original artifact bindings; they are not the P0 build source.

Bộ tri thức riêng của Trợ lý Online (1.37.0) chỉ để tham khảo và không phải bằng chứng nghiệm thu giao diện Online cho EXE này. Cập nhật cần thao tác chủ động của người dùng. [Bộ mã nguồn chọn lọc](partial-source/README.md) gồm 16 tệp chọn lọc và README; đây là mã nguồn sở hữu riêng được phép xem theo điều khoản, không phải mã nguồn mở. Bộ tệp chọn lọc và các ZIP mang ngày giữ định danh bản dựng gốc; không phải mã nguồn dựng bản P0.
