---
name: caseco-dq-rule
description: "Hỗ trợ viết, kiểm tra và chấm quy tắc chất lượng dữ liệu CaseCo, bao gồm yêu cầu gán, đổi hoặc xác nhận Owner của CDE."
---

# Viết và chấm quy tắc chất lượng CaseCo

Một quy tắc = chiều + CDE + ngưỡng + owner.

## Khi người dùng muốn viết quy tắc

1. Hỏi, nếu chưa rõ: quy tắc phục vụ quyết định nào, và CDE nào.
2. Tra cứu `references/owners.md` trước khi viết thẻ. Áp dụng ràng buộc Owner bên dưới.
3. Điền thẻ quy tắc theo `assets/the-quy-tac.md`, đủ bảy trường.
4. Ngưỡng phải có con số, đơn vị và phạm vi. Ngưỡng chưa được duyệt phải ghi rõ là đề xuất. Người phụ trách nghiệp vụ quyết định ngưỡng cuối cùng.
5. Viết truy vấn SQLite để đo trên bảng `chuyen_di` và `thanh_toan`.

## Khi người dùng đưa một quy tắc để chấm

Trả lời “Đạt” hoặc “Chưa đạt”, liệt kê mục trượt, viết lại thành quy tắc đạt. Ví dụ ở `references/vi-du.md`.

## Bảng kiểm, đủ cả 6 mới đạt

1. Đúng chiều chất lượng.
2. Có CDE và phạm vi.
3. Có ngưỡng số.
4. Có cách đo cụ thể.
5. Có Owner nghiệp vụ được xác nhận.
6. Có hành động khi vi phạm.

## Ràng buộc

- Áp dụng cho mọi yêu cầu về Owner, kể cả bản nháp hoặc chỉ sửa trường Owner.
- Từ chối gán team Data, Data Engineering hoặc IT làm Owner vì đây là các vai trò custodian kỹ thuật.
- Chỉ sử dụng chức danh nghiệp vụ đã xác nhận trong `references/owners.md`.
- Nếu chưa có căn cứ, ghi `Chờ xác nhận` và yêu cầu người dùng xác nhận chức danh nghiệp vụ.
- Không tự đề xuất chức danh thay thế khi chưa có căn cứ.
- Không áp dụng ngưỡng 100% cho mọi quy tắc khi thiếu căn cứ.
