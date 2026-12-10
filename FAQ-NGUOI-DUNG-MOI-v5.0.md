# Câu hỏi thường gặp cho người dùng lần đầu — VietLicenSure v5.0

Tài liệu này dành cho người lần đầu tải và chạy VietLicenSure. Trạng thái phát hành hiện hành được duy trì tại `RELEASE-STATUS-v5.0.md`; hướng dẫn xác minh chi tiết nằm trong `RELEASE-VERIFICATION-v5.0.md`.

## SmartScreen hiện cảnh báo thì làm gì?

Không tắt SmartScreen, Microsoft Defender hoặc thêm ngoại lệ chỉ để ép chạy tệp.

1. Kiểm tra tệp được tải từ trang Releases chính thức: <https://github.com/thanhvietithopnghia-rgb/VietLicenSure/releases/tag/v5.0>.
2. So sánh SHA-256 của EXE với `RELEASE-STATUS-v5.0.md` và checksum trong chính gói:

   ```powershell
   Get-FileHash .\VietLicenSure-v5.0.exe -Algorithm SHA256
   ```

3. Kiểm tra Authenticode, signer và timestamp:

   ```powershell
   Get-AuthenticodeSignature .\VietLicenSure-v5.0.exe |
     Format-List Status,StatusMessage,SignerCertificate,TimeStamperCertificate
   ```

4. Nếu có gói đầy đủ, chạy `VERIFY-RELEASE.cmd`; yêu cầu kết quả `0 lỗi`. Quét tệp bằng Microsoft Defender.
5. **Dừng lại và tải lại/báo lỗi** nếu hash sai, `HashMismatch`, `NotSigned`, signer không khớp, thiếu timestamp hoặc CMS lỗi.

Bản v5.0 là `Official Self-Signed`, dùng trust mode kỹ thuật `OfficialSelfSigned` và chứng thư tự ký được launcher ghim. Vì vậy máy mới vẫn có thể hiện `Unknown publisher` hoặc SmartScreen dù tệp không bị sửa. Chỉ sau khi mọi bước xác minh đều đạt, trên máy cá nhân không bị quản trị, việc chọn **More info → Run anyway** là quyết định có chủ đích của người dùng. Nếu không có tùy chọn đó hoặc máy thuộc cơ quan/doanh nghiệp, hãy dừng và liên hệ quản trị viên; không thay đổi policy hay cài chứng thư vào Trusted Root chỉ để bỏ cảnh báo.

## Lần đầu nên chọn chức năng nào?

Giữ **Offline**, mở bằng tài khoản thường và chọn **Kiểm tra toàn bộ**. Đọc thẻ tổng quan trước, sau đó mở bằng chứng chi tiết. Chỉ bật Online khi chủ động cập nhật catalog rồi kiểm tra phiên bản, cập nhật tri thức hoặc dùng chức năng LAN đã được tổ chức cho phép; phần mềm không tự tải/cài bản mới.

## Vì sao ứng dụng hỏi UAC?

Kiểm tra thông thường không cần quyền Administrator. UAC chỉ nên xuất hiện khi bạn vừa chọn tác vụ cần đọc toàn máy, khắc phục, cập nhật hoặc quản trị. Hủy UAC nếu tên tác vụ không khớp thao tác vừa chọn; không chạy toàn bộ ứng dụng bằng Administrator theo thói quen.

## Một cảnh báo có nghĩa phần mềm là crack không?

Không. VietLicenSure dùng thuật toán đối chiếu nhiều nguồn và quy tắc bằng chứng. `Chưa xác minh`, `Nghi vấn` và `Crack đã xác nhận` là các mức khác nhau. Dấu vết còn sót, phần mềm portable, dữ liệu Registry thiếu, KMS nội bộ hoặc nguồn quét bị giới hạn có thể cần kiểm tra thủ công; không gỡ phần mềm chỉ vì một tên tệp hay một cảnh báo đơn lẻ.

## Vì sao UniKey hoặc ứng dụng portable không xuất hiện?

Ứng dụng portable thường không có bản ghi cài đặt trong Registry và có thể nằm ngoài vùng quét. Hãy kiểm tra đường dẫn thực tế, shortcut và chọn vùng quét phù hợp. Việc không xuất hiện không chứng minh ứng dụng đã bị gỡ hoặc không tồn tại.

## Cảnh báo KMS có luôn là vi phạm không?

Không. KMS nội bộ được tổ chức ủy quyền có thể hợp lệ. Không xác nhận một máy chủ KMS chỉ dựa trên tên hoặc địa chỉ; hãy đối chiếu với quản trị viên, hợp đồng cấp phép và danh sách máy chủ được tổ chức phê duyệt. KMS công cộng/không rõ nguồn gốc cần được giữ ở trạng thái cần xem xét.

## Lỗi PowerShell hoặc thiếu quyền nên xử lý thế nào?

Đọc tên nguồn dữ liệu bị lỗi và thử lại bằng quyền phù hợp. Execution Policy, AppLocker/WDAC, dịch vụ Windows, file lock hoặc policy doanh nghiệp có thể làm kết quả chưa đầy đủ. Không hạ chính sách bảo mật toàn máy; trên máy được quản trị, liên hệ quản trị viên qua kênh hỗ trợ đã được phê duyệt.

## Có nên bấm Khắc phục ngay không?

Không nên. Hãy đọc bằng chứng, chạy **Preview/Dry Run**, tạo và kiểm tra backup, xác nhận đúng mục tiêu rồi mới thực hiện. Chỉ coi hoàn tất khi hậu kiểm đạt. `VerifiedClean` là kết quả kỹ thuật trong phạm vi đã quét, không phải chứng nhận quyền sở hữu giấy phép.

## Cần gửi gì khi báo lỗi?

Dùng mẫu báo lỗi, ghi phiên bản, bước tái hiện và thông tin không nhạy cảm. Kiểm tra ảnh chụp trước khi chia sẻ. Không đính kèm báo cáo, nhật ký hoặc ZIP hỗ trợ lên Issues công khai. Tệp ZIP hỗ trợ tối giản gồm bản tóm tắt có cấu trúc và số lượng cảnh báo/lỗi nếu có, không gồm báo cáo gốc hay nhật ký thô. Điều này không bảo đảm an toàn khi chia sẻ ra ngoài. Kiểm tra từng tệp và chỉ gửi khi cần qua kênh hỗ trợ hạn chế truy cập đã được phê duyệt. Không đăng báo cáo hoặc ZIP lên Issues hay Discussions công khai. Dùng [GitHub Issues](https://github.com/thanhvietithopnghia-rgb/VietLicenSure/issues/new/choose) cho lỗi thông thường và [Private Security Advisory](https://github.com/thanhvietithopnghia-rgb/VietLicenSure/security/advisories/new) cho vấn đề bảo mật.
