# Nhật ký sự cố chất lượng dữ liệu · VuTrongThang (cá nhân)

> Mỗi sự cố một mục, đánh mã theo thứ tự (DQ-1, DQ-2, v.v.). Lab 4 cần ít nhất một mục cho lỗi nặng nhất của tuần 48.
> Skill 3 nháp, nhóm duyệt. Mỗi lần "vì sao" dẫn một dữ kiện trong danh sách, ví dụ "(D2)". Thiếu dữ kiện thì dừng và ghi **Cần hỏi thêm:**, không bịa.
> Nhánh xương cá chọn một trong: con người, quy trình, hệ thống, dữ liệu đầu vào, đo lường, môi trường.
> Owner là chức danh nghiệp vụ trong `references/owners.md`, không phải Data Engineering hay IT.

### DQ-1 · Chênh lệch giá cước và số tiền thanh toán

| Trường | Giá trị |
|---|---|
| Quy tắc trượt | DQ-R07 |
| Phát hiện lúc, bởi | Chưa xác định thời điểm; script profile.py, phiên 01a239f1-096b-75d2-86ac-119d78643ab3 |
| Mức độ | 2 |
| Owner | Trưởng khối Vận hành |
| SLA | Khoanh vùng trong 8 giờ |
| Ảnh hưởng | Nguy cơ sai lệch đối soát doanh thu và báo cáo tài chính |
| Trạng thái | Đang mở, chờ xác minh |

**Dữ kiện:** Ba mã chuyến được ghi nhận có chênh lệch giữa giá cước và số tiền thanh toán.

- D1: Chuyến CX48038 có giá cước 84.000, số tiền thanh toán 103.000, chênh lệch 19.000. Nguồn: lab4-cp4b-1.jsonl, dòng 14, dữ liệu TT:34.

- D2: Chuyến CX48096 có giá cước 115.000, số tiền thanh toán 98.000, chênh lệch 17.000. Nguồn: lab4-cp4b-1.jsonl, dòng 14, dữ liệu TT:84.

- D3: Chuyến CX48312 có giá cước 142.000, số tiền thanh toán 132.000, chênh lệch 10.000. Nguồn: lab4-cp4b-1.jsonl, dòng 14, dữ liệu TT:277.

- D4: Hai lượt chạy profile.py đều có mã thoát 0 và cùng SHA-256 đầu ra. Kết quả phát hiện lặp lại trên cùng bộ dữ liệu.

- Số mã chuyến được ghi nhận có chênh lệch: 3.

- Tổng chênh lệch tuyệt đối theo số liệu log: 46.000. Chưa xác nhận đơn vị và thiệt hại tài chính thực tế.

**Nguồn bằng chứng:**

- lab4-cp4b-1.jsonl, dòng 14.
- lab4-cp4b-2.jsonl, dòng 11.
- Phiên 1: 01a239f1-096b-75d2-86ac-119d78643ab3.
- Phiên 2: 01a239f1-095b-7000-a0f6-5ccaeec7000f.

### Phân tích 5 Whys

1. Vì sao phát sinh cảnh báo đối soát? Vì giá cước và số tiền thanh toán không khớp theo kết quả kiểm tra (D1) (D2) (D3).
2. Vì sao giá cước và số tiền thanh toán không khớp? Chưa đủ dữ kiện để kết luận.

**Cần hỏi thêm:** Chuyên viên đối soát thanh toán cần cung cấp chứng từ gốc, đơn vị tiền tệ, trạng thái giao dịch và thông tin các khoản điều chỉnh của ba chuyến.

Dừng phân tích tại bước 2 vì chưa đủ bằng chứng.

**Nguyên nhân gốc:** Chưa xác minh. Các dữ kiện hiện tại chỉ chứng minh cảnh báo chênh lệch có tính lặp lại, chưa chứng minh nguyên nhân gốc.

**Nhánh xương cá:** dữ liệu đầu vào (giả thuyết cần kiểm chứng).

**Sửa ở nguồn:** Đề xuất đối chiếu chứng từ gốc và xác định nguồn phát sinh chênh lệch. Sau khi xác minh nguyên nhân, Owner phê duyệt phương án xử lý, Steward phối hợp với Custodian thực hiện và kiểm tra lại. Không tự ý sửa dữ liệu gốc.

**Quy tắc mới:** Chưa đề xuất quy tắc mới do nguyên nhân gốc chưa được xác minh. Tiếp tục sử dụng quy tắc DQ-R07 hiện có để kiểm soát chênh lệch giữa giá cước và tổng thanh toán sau khi chuẩn hóa đơn vị tiền tệ.

### Biện pháp xử lý theo SLA

- Mức độ: 2.
- Hành động theo SLA: cách ly.
- Thời hạn: khoanh vùng trong 8 giờ.
- Owner: Trưởng khối Vận hành.
- Người nhận thông báo: Trưởng khối Vận hành và Giám đốc Tài chính.
- Đối chiếu chứng từ thanh toán và giá cước gốc.
- Kiểm tra đơn vị tiền tệ, trạng thái thanh toán và khoản điều chỉnh.
- Chưa xác nhận việc cách ly và thông báo đã được thực hiện.

### Biện pháp phòng ngừa

- Vận hành quy tắc DQ-R07.
- Theo dõi kết quả kiểm tra theo SLA.
- Thông báo cho các vai trò chịu trách nhiệm khi vượt ngưỡng.
- Lưu bằng chứng và kiểm tra lại sau khi xử lý.

### Kết luận

Đã ghi nhận ba mã chuyến có chênh lệch theo log tuần 48. Sự cố DQ-1 đang mở, cần xác minh chứng từ gốc và nguyên nhân trước khi đóng sự cố.