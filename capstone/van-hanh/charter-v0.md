# Charter quản trị dữ liệu CaseCo · v0 · Nhóm …

> Charter này lớn dần qua 13 ngày. Ngày 4 bắt buộc mục "Lineage và chất lượng dữ liệu" (mốc trước buổi Ngày 5). Mục "Glossary & catalog" chép từ repo Ngày 3. Các mục khác để nguyên dòng "Điền ở Ngày …".

## Phạm vi và mục tiêu

Điền ở Ngày 12.

## Vai trò

Chép bảng RACI nhóm làm ở Ngày 2 vào đây ở Ngày 12.

## Glossary & catalog

Trạng thái kế thừa: học viên chưa thực hiện Day 03. Các mục bên dưới chưa có kết quả hoặc bằng chứng từ Day 03.

- Ai sở hữu chương trình catalog (chức danh): …
- Baseline độ phủ "đủ cả ba" (owner, mô tả đã duyệt, dữ liệu cá nhân) trên các dòng catalog, ngày đo (lấy từ `python3 -m labkit`): …
- Mục tiêu sau 90 ngày (số, hạn và một chỉ số chất lượng đi kèm): …
- Quy tắc mô tả do AI viết: …
- Luồng duyệt thuật ngữ (ai đề xuất, ai duyệt, trạng thái nào): …
- Nhịp rà lại catalog và glossary: …
- Chỉ số này có thể bị "làm đẹp" thế nào, và nhóm chặn bằng cách nào: …

## Lineage và chất lượng dữ liệu

Phân công CDE do học viên xác nhận cho CaseCo. Với giá cước, trạng thái, mã tài xế, kênh, thời điểm ghi nhận và mã chuyến, Owner là Trưởng khối Vận hành, Steward là Steward dữ liệu chuyến đi, Custodian là Trưởng Data Engineering. Với số tiền và đơn vị thanh toán, học viên đề xuất Giám đốc Tài chính làm Owner, Chuyên viên đối soát thanh toán làm Steward và Trưởng Data Engineering làm Custodian.

- Owner chương trình chất lượng dữ liệu: Giám đốc Dữ liệu (CDO), theo phương án học viên đề xuất cho CaseCo.
- CDE trọng yếu và số quy tắc đề xuất: giá cước 3, trạng thái 2, mã tài xế 2, kênh 1, số tiền 1, đơn vị thanh toán 1. Hai thẻ còn lại kiểm thời điểm ghi nhận và mã chuyến, mỗi cột 1 thẻ. Xem [12 thẻ quy tắc](../chat-luong/quy-tac-cde.md).
- SLA khoanh vùng: mức 1 là 2 giờ, mức 2 là 8 giờ, mức 3 là 24 giờ.
- Cách ly dữ liệu sai nghiêm trọng trước khi đưa vào báo cáo hoặc mô hình. Cảnh báo các trường hợp cần xác minh. Chưa đề xuất chặn toàn pipeline. Xem [SLA theo mã](../chat-luong/sla.csv).
- Lineage có 12 cạnh. Thay đổi đơn vị giá cước có nguy cơ làm sai đặc trưng `gia_tb_vnd`. Xem [lineage cột và phân tích tác động](../chat-luong/lineage-cot.md).
- Hợp đồng đề xuất gồm sáu cột, báo trước 7 ngày khi thay đổi kiểu hoặc đơn vị. Xem [hợp đồng chất lượng](../chat-luong/hop-dong-chat-luong.md).
- Ví dụ 1-10-100: giả định kiểm tra đơn vị tại nguồn tốn 100.000 đồng, sửa dữ liệu sau khi nhập tốn 1 triệu đồng, xử lý hậu quả khi báo cáo sai tốn 10 triệu đồng. Đây là chi phí minh họa.
- Khi duyệt đầu ra của `caseco-dq-rule` và `caseco-dq-incident`, kiểm tra nguồn, bằng chứng, ngưỡng, Owner, tính khả thi của quy tắc và nguyên nhân gốc trước khi sử dụng.
- Rà soát quy tắc và ngưỡng hằng tháng và khi thay đổi nguồn, schema hoặc phát sinh sự cố. Người chịu trách nhiệm chờ xác nhận.

## Bảo vệ dữ liệu cá nhân

Điền ở Ngày 6.

## Vòng đời và lưu giữ

Điền ở Ngày 8.
