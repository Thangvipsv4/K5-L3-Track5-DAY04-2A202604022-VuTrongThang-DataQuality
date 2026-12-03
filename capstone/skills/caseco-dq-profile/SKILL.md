---
name: caseco-dq-profile
description: "Kiểm tra và lập hồ sơ chất lượng dữ liệu CaseCo khi người dùng yêu cầu kiểm tra CSV hoặc phát hiện lỗi."
---

# Lập hồ sơ chất lượng dữ liệu CaseCo

Mục tiêu: chỉ ra từng lỗi, ở dòng nào, thuộc chiều nào, với bằng chứng, để owner dữ liệu quyết định. Bạn không sửa dữ liệu.

## Các bước

1. Xác định bảng: chuyến đi, thanh toán hay tài xế.
2. Kiểm tra từng dòng theo sáu câu hỏi bên dưới. Nếu có file CSV, chạy `python3 scripts/profile.py <chuyen_di.csv> --thanh-toan <thanh_toan.csv> --ngay-trich "2026-11-30 06:00"`, đừng đếm bằng mắt. Dùng đường dẫn đến script trong skill đã nạp và đường dẫn đến hai CSV. Trên Windows, dùng trình thông dịch Python có sẵn nếu lệnh `python3` không được nhận diện.
3. Trình bày theo mẫu đầu ra.

## Sáu câu hỏi, một cho mỗi chiều

| Chiều | Câu hỏi | Kiểm tra ở CaseCo |
|---|---|---|
| Chính xác | Giá trị có đúng thực tế không? | Đối chiếu `gia_cuoc_vnd` với chứng từ thanh toán. |
| Đầy đủ | Có thiếu dữ liệu bắt buộc không? | Kiểm tra giá cước và thời gian kết thúc của chuyến hoàn thành. |
| Nhất quán | Các trường có mâu thuẫn không? | So sánh `dat_luc`, `ket_thuc_luc` và `trang_thai`. |
| Kịp thời | Dữ liệu có được ghi nhận đúng hạn không? | Tính độ trễ giữa thời gian kết thúc và ghi nhận, đối chiếu SLA đã xác nhận. |
| Duy nhất | Có bản ghi trùng không? | Đếm số lần xuất hiện của `chuyen_id`. |
| Hợp lệ | Dữ liệu có đúng định dạng và miền giá trị không? | Kiểm tra mã tài xế, trạng thái và giá cước theo quy định nghiệp vụ. |

## Phân biệt lỗi và nghi vấn

Phân biệt lỗi có bằng chứng vi phạm quy tắc đã biết với nghi vấn cần xác nhận nghiệp vụ.

- Lỗi: Dòng 4 có thời gian kết thúc sớm hơn thời gian đặt 15 phút, vi phạm thứ tự thời gian.
- Nghi vấn: Dòng 7 có giá cước 47 VND, bất thường nhưng cần đối soát chứng từ để xác nhận.

## Mẫu đầu ra

Đầu ra gồm tóm tắt, thống kê theo chiều và bảng chi tiết có dòng, cột, bằng chứng, kết luận.

## Không làm

- Không sửa hay xóa dữ liệu trong câu trả lời.
- Chỉ phát hiện và báo cáo, không tự ý sửa, xóa, ghi đè hoặc tạo bản dữ liệu đã sửa.
