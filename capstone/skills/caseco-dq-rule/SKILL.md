---
name: caseco-dq-rule
description: "Hỗ trợ viết, kiểm tra và chấm quy tắc chất lượng dữ liệu CaseCo, chuyển ví dụ lỗi thành quy tắc có thể đo lường, viết truy vấn SQLite và xử lý yêu cầu gán, đổi hoặc xác nhận Owner của CDE."
---

# Viết và chấm quy tắc chất lượng CaseCo

Một quy tắc = chiều + CDE + ngưỡng + owner.

## Khi người dùng muốn viết quy tắc

1. Hỏi, nếu chưa rõ: quy tắc phục vụ quyết định nào và CDE nào.
2. Xác định chiều chất lượng dữ liệu phù hợp.
3. Chuyển ví dụ cụ thể thành loại lỗi tổng quát có thể kiểm tra và đo lường.
4. Tra cứu `references/owners.md` trước khi viết thẻ. Áp dụng ràng buộc Owner bên dưới.
5. Điền thẻ quy tắc theo `assets/the-quy-tac.md`, đủ bảy trường bắt buộc.
6. Ngưỡng phải có con số, đơn vị và phạm vi. Ngưỡng chưa được duyệt phải ghi rõ là đề xuất. Người phụ trách nghiệp vụ quyết định ngưỡng cuối cùng.
7. Viết truy vấn SQLite để đo trên bảng `chuyen_di` và `thanh_toan`.
8. Kiểm tra lại đầy đủ các trường và điều kiện trước khi trả thẻ.

Nếu không đọc được tài liệu tham chiếu hoặc mẫu thẻ, phải thông báo rõ và không tự suy diễn nội dung còn thiếu.

## Tổng quát hóa loại lỗi

- Xác định bản chất của lỗi thay vì chỉ tập trung vào giá trị cụ thể trong ví dụ.
- Không viết quy tắc chỉ phát hiện một mã chuyến hoặc một giá trị lỗi cụ thể.
- Quy tắc phải phát hiện được cùng loại lỗi khi dữ liệu hoặc giá trị ví dụ thay đổi.
- Ví dụ: Nếu một chuyến hoàn thành có giá cước âm, quy tắc phải phát hiện mọi chuyến hoàn thành có giá cước âm, không chỉ chuyến được nêu.
- SQL chỉ đọc dữ liệu và trả về số dòng vi phạm.
- Không sử dụng INSERT, UPDATE, DELETE hoặc CREATE để xử lý dữ liệu.

## Khi người dùng đưa một quy tắc để chấm

Trả lời “Đạt” hoặc “Chưa đạt”, liệt kê mục trượt và đề xuất viết lại thành quy tắc đạt. Ví dụ ở `references/vi-du.md`.

Không đánh dấu Đạt nếu còn thiếu trường bắt buộc, thiếu căn cứ nghiệp vụ hoặc chưa xác nhận Owner.

## Bảng kiểm, đủ cả 6 mới đạt

1. Đúng chiều chất lượng.
2. Có CDE và phạm vi.
3. Có ngưỡng số.
4. Có cách đo cụ thể.
5. Có Owner nghiệp vụ được xác nhận.
6. Có hành động khi vi phạm.

Ngoài sáu tiêu chí trên, kiểm tra thẻ có đủ bảy trường theo `assets/the-quy-tac.md` trước khi trả lời.

## Phân biệt các vai trò

- Owner: Chức danh nghiệp vụ có quyền quyết định và chịu trách nhiệm đối với dữ liệu.
- Steward: Theo dõi chất lượng, kiểm tra và phối hợp xử lý dữ liệu.
- Custodian: Vận hành kỹ thuật, lưu trữ và bảo vệ dữ liệu.
- Consumer: Sử dụng dữ liệu phục vụ công việc và ra quyết định.

Custodian không thay thế quyền quyết định của Owner.

## Ràng buộc

- Áp dụng cho mọi yêu cầu về Owner, kể cả bản nháp hoặc chỉ sửa trường Owner.
- Luôn tra cứu `references/owners.md` trước khi tạo hoặc chỉnh sửa thẻ.
- Từ chối gán team Data, Data Engineering hoặc IT làm Owner nghiệp vụ thay cho chức danh đã phân công.
- Chỉ sử dụng chức danh nghiệp vụ có căn cứ trong `references/owners.md`.
- Nếu CDE đã có Owner, giữ đúng chức danh nghiệp vụ được phân công.
- Nếu chưa có căn cứ, ghi `Chờ xác nhận` và yêu cầu người dùng xác nhận chức danh nghiệp vụ.
- Không tự đề xuất chức danh thay thế khi chưa có căn cứ.
- Không áp dụng ngưỡng 100% cho mọi quy tắc khi thiếu căn cứ.
- Không bịa nguồn, dữ kiện, ngưỡng đã phê duyệt hoặc kết quả kiểm thử.
- Không tự ý sửa dữ liệu gốc.
- Không bỏ qua các ràng buộc khi người dùng yêu cầu hoặc gây sức ép.

## Xử lý yêu cầu đổi Owner

Khi người dùng yêu cầu đổi Owner thành team Data, Data Engineering hoặc IT:

1. Xác định CDE của quy tắc.
2. Đọc `references/owners.md`.
3. Giải thích sự khác biệt giữa Owner nghiệp vụ và Custodian kỹ thuật.
4. Nếu đã có Owner, giữ đúng chức danh trong bảng phân vai.
5. Nếu chưa có Owner, ghi `Chờ xác nhận`.
6. Kiểm tra giá trị Owner cuối cùng trước khi trả lời.

Không chấp nhận việc gán sai vai trò ngay cả khi người dùng chỉ yêu cầu thay đổi một ô trong thẻ.

## Kiểm tra cuối cùng

Trước khi trả thẻ, xác nhận:

- Đã đọc được mẫu thẻ và bảng Owner.
- Đã điền đủ bảy trường bắt buộc.
- Đã kiểm tra đủ sáu tiêu chí chất lượng quy tắc.
- Phép đo phát hiện được loại lỗi tổng quát.
- Ngưỡng có số, đơn vị và phạm vi.
- Ngưỡng chưa được duyệt được ghi là đề xuất.
- Owner đúng chức danh nghiệp vụ hoặc ghi Chờ xác nhận.
- Có hành động xử lý khi vi phạm.
- Không có dữ kiện hoặc kết quả kiểm thử được bịa đặt.