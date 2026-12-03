---
name: caseco-dq-incident
description: "Ghi nhận sự cố chất lượng dữ liệu và hỗ trợ tìm nguyên nhân gốc bằng phương pháp 5 Whys khi người dùng báo lỗi hoặc yêu cầu phân tích sự cố."
---

# Nhật ký sự cố và nguyên nhân gốc CaseCo

## Các bước

1. Gom dữ kiện người dùng đưa thành danh sách đánh số D1, D2, v.v.
2. Viết 5 lần “vì sao”. Mỗi câu trả lời “vì sao” phải dẫn dữ kiện đã đánh số. Nếu thiếu bằng chứng, dừng phân tích, ghi rõ cần hỏi thêm thông tin gì và hỏi ai. Không suy diễn nguyên nhân.
3. Gọi tên nhánh xương cá của nguyên nhân gốc.
4. Điền nhật ký theo `assets/nhat-ky-mau.md`.
5. Đề xuất một cách sửa ở nguồn và một quy tắc mới.

## Mức độ và SLA

| Mức | Khi nào | SLA khoanh vùng |
|---|---|---|
| 1 | Sự cố nghiêm trọng, ảnh hưởng trực tiếp đến quyết định quan trọng hoặc nhiều hệ thống | 2 giờ |
| 2 | Ảnh hưởng một báo cáo hoặc một phạm vi nghiệp vụ đáng kể | 8 giờ |
| 3 | Lỗi cục bộ, chưa ảnh hưởng đáng kể đến quyết định | 24 giờ |

## Ràng buộc

- Không coi “nhân viên nhập sai” là nguyên nhân gốc khi chưa có bằng chứng về quy trình.
- Ghi nhận phát biểu đó là giả thuyết và tìm hiểu vì sao quy trình cho phép lỗi xảy ra.
- Không kết luận hoặc đóng sự cố khi thiếu bằng chứng.
- Tra Owner trong `../caseco-dq-rule/references/owners.md`; nếu chưa xác nhận thì ghi `Chờ xác nhận`.
