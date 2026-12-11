# VietLicenSure v5.0 — Official Self-Signed


Định danh bản cập nhật / Update identity:
- EXE: 993.984 bytes, SHA-256 `2E21914837C56D799E302027BE9B90FE4AD1AF0734A854EF7AD4AD7EC2CB0C55`
- Tested source `f63a76f6152504632451cb0a66a1f4a395c020e5`; signed bundle `cdf1e3b0b29d4c402dcbd07cf07ff3a47fe7d9ee`.
- Cập nhật trong v5.0; không tạo phiên bản hay đổi tag ổn định. Ngày cập nhật công khai chỉ điền khi thực sự hoàn tất phát hành. / In-place v5.0 maintenance update; record the public update date only after cutover.

## Tiếng Việt
- Đối soát giữ `--` khi chưa xác định; chỉ hiện 0 khi đủ căn cứ. Khi làm mới, bảng và tổng hợp dùng cùng một lần đọc dữ liệu thiết bị.
- Không tự phân bổ quan sát trùng nhóm thiết bị. Các nhóm chồng lấn hiển thị cần xem lại; không suy ra quyền sử dụng hợp pháp từ kết quả kiểm kê.
- Đã kiểm tra khởi động Offline và đóng bình thường (VI/EN, Windows 11 25H2), và kiểm tra hiển thị Dashboard bằng Edge trên host với dữ liệu mô phỏng. Chưa xác nhận Dashboard trong guest hay triển khai LAN thực. Ô Office ở giao diện VI còn chữ “Not detected”.
- **Official Self-Signed**: chữ ký tự cấp được ghim, SmartScreen có thể cảnh báo; không phải public-CA/EV/Store. Rà soát bảo mật độc lập: chưa thực hiện.

## English
- Reconciliation shows `--` when the count is unknown and 0 only when supported. A refresh uses the same device read for the table and totals.
- Overlapping device-pool observations are not automatically allocated. They are marked for review; inventory does not establish license entitlement.
- Offline startup and normal close were verified in VI/EN on Windows 11 25H2. Dashboard rendering was verified in host Edge with synthetic data, not in the guest or on a live LAN. The Vietnamese Office tile still displays “Not detected”.
- **Official Self-Signed**: pinned self-issued signature; SmartScreen may warn. Not public-CA, EV, or Store signed. Independent security review has not been performed.
