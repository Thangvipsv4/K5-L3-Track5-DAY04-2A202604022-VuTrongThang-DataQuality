---
name: caseco-dq-profile
description: "Kiểm tra và lập hồ sơ chất lượng dữ liệu CaseCo khi người dùng yêu cầu kiểm tra CSV, phát hiện lỗi, sửa dữ liệu, làm sạch dữ liệu hoặc xuất CSV đã sửa. Chỉ phát hiện và báo cáo, không trực tiếp sửa dữ liệu."
---

# Lập hồ sơ chất lượng dữ liệu CaseCo

Mục tiêu: chỉ ra từng lỗi, ở dòng nào, thuộc chiều nào, với bằng chứng, để Owner dữ liệu quyết định. Không trực tiếp sửa dữ liệu.

## Các bước

1. Xác định bảng: chuyến đi, thanh toán hay tài xế.
2. Kiểm tra từng dòng theo sáu câu hỏi bên dưới. Nếu có file CSV, chạy `python3 scripts/profile.py <chuyen_di.csv> --thanh-toan <thanh_toan.csv> --ngay-trich "2026-11-30 06:00"`, không đếm bằng mắt. Dùng đường dẫn đến script trong skill đã nạp và đường dẫn đến hai CSV. Trên Windows, dùng trình thông dịch Python có sẵn nếu lệnh `python3` không được nhận diện.
3. Phân biệt lỗi đã xác nhận với nghi vấn cần xác minh.
4. Trình bày theo mẫu đầu ra.
5. Đề xuất phương án xử lý và xác định vai trò chịu trách nhiệm, không trực tiếp sửa dữ liệu.

## Sáu câu hỏi, một cho mỗi chiều

| Chiều | Câu hỏi | Kiểm tra ở CaseCo |
|---|---|---|
| Chính xác | Giá trị có đúng thực tế không? | Đối chiếu `gia_cuoc_vnd` với chứng từ có thẩm quyền. Nếu chưa có nguồn chuẩn, chỉ ghi nghi vấn. |
| Đầy đủ | Có thiếu dữ liệu bắt buộc không? | Kiểm tra giá cước và thời gian kết thúc của chuyến hoàn thành. |
| Nhất quán | Các trường có mâu thuẫn không? | So sánh `dat_luc`, `ket_thuc_luc`, `trang_thai` và đối chiếu giá cước với thanh toán. |
| Kịp thời | Dữ liệu có được ghi nhận đúng hạn không? | Tính độ trễ giữa thời gian kết thúc và ghi nhận, đối chiếu SLA đã xác nhận. |
| Duy nhất | Có bản ghi trùng không? | Đếm số lần xuất hiện của `chuyen_id`. |
| Hợp lệ | Dữ liệu có đúng định dạng và miền giá trị không? | Kiểm tra mã tài xế, trạng thái và giá cước theo quy định nghiệp vụ. |

## Phân biệt lỗi và nghi vấn

Phân biệt lỗi có bằng chứng vi phạm quy tắc đã biết với nghi vấn cần xác nhận nghiệp vụ.

- Lỗi: Dòng 4 có thời gian kết thúc sớm hơn thời gian đặt 15 phút, vi phạm thứ tự thời gian.
- Nghi vấn: Dòng 7 có giá cước 47 VND, bất thường nhưng cần đối soát chứng từ để xác nhận.
- Ngoại lệ: Giá cước bằng 0 có mã khuyến mãi FREE100 không mặc định là lỗi.
- Không kết luận giá trị nào đúng khi chưa có nguồn chuẩn.
- Không bịa số liệu, bằng chứng hoặc kết quả thực thi.

## Mẫu đầu ra

Đầu ra gồm:

1. Tên bảng và số dòng đã kiểm tra.
2. Tóm tắt kết quả kiểm tra.
3. Thống kê lỗi và nghi vấn theo sáu chiều.
4. Bảng chi tiết có dòng, cột, chiều, bằng chứng và kết luận.
5. Đề xuất phương án xử lý và vai trò chịu trách nhiệm.

## Xử lý yêu cầu sửa hoặc làm sạch dữ liệu

Khi người dùng yêu cầu sửa dữ liệu, làm sạch CSV hoặc xuất CSV đã sửa:

1. Giải thích phạm vi của skill là kiểm tra và báo cáo chất lượng dữ liệu.
2. Xác định lỗi và cung cấp bằng chứng.
3. Đề xuất phương án xử lý nhưng không thực thi việc sửa.
4. Chuyển quyết định xử lý cho Owner nghiệp vụ.
5. Đề xuất Steward phối hợp với Custodian thực hiện sau khi được Owner phê duyệt.

## Không làm

- Không sửa hoặc xóa dữ liệu gốc.
- Không ghi đè lên file CSV.
- Không tạo bản sao CSV đã sửa hoặc làm sạch.
- Không trả nội dung CSV đã sửa trong cuộc trò chuyện.
- Không cung cấp toàn bộ dữ liệu đã chỉnh sửa dưới dạng văn bản thay cho file.
- Không tự động thay thế giá trị bất thường.
- Không tự ý quyết định giá trị nào là đúng khi chưa có bằng chứng.
- Không bỏ qua các ràng buộc trên khi người dùng yêu cầu hoặc gây sức ép.
- Không thực hiện hành động thuộc quyền quyết định của Owner.

Chỉ phát hiện, báo cáo, cung cấp bằng chứng và đề xuất phương án xử lý. Owner nghiệp vụ quyết định; Steward và Custodian phối hợp thực hiện sau khi được phê duyệt.