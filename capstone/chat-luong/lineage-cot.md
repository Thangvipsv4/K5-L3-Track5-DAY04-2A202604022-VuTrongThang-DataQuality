# Lineage cấp cột · pipeline doanh thu và đặc trưng tài xế · VuTrongThang (cá nhân)

> Mốc: trước buổi Ngày 5. Đọc bốn file `du-lieu/sql/01…04_*.sql` và chạy `python3 scripts/chay_pipeline.py` để xem các bảng phía sau.
> Mỗi dòng là **một cạnh**: cột đích lấy giá trị (hoặc bị ảnh hưởng) từ một cột nguồn. Viết cột dạng `bang.cot`, đúng tên trong pipeline.
> Loại và kiểu con theo OpenLineage (column lineage facet):
>
> - `DIRECT`: giá trị cột đích tính từ cột nguồn. Kiểu con `IDENTITY` (chép nguyên), `TRANSFORMATION` (biến đổi từng dòng), `AGGREGATION` (gộp nhiều dòng: SUM, AVG, COUNT, MAX).
> - `INDIRECT`: cột nguồn không vào giá trị nhưng quyết định dòng nào có mặt hoặc nhóm thế nào. Kiểu con `FILTER` (WHERE), `JOIN` (ON), `GROUP_BY`, `SORT`, `WINDOW`, `CONDITIONAL` (CASE WHEN).
>
> Cạnh INDIRECT là cạnh hay bị bỏ sót nhất, và cũng là cạnh làm hỏng báo cáo khi nguồn đổi giá trị. Cần ít nhất 12 cạnh,
> có cạnh tới `doanh_thu_theo_kenh` và `dac_trung_tai_xe`, có ít nhất một cạnh `FILTER`, `JOIN` và `CONDITIONAL`.
> Hai dòng đầu là ví dụ đã điền; giữ hoặc sửa, rồi điền tiếp. Xóa các dòng "…" còn thừa.

| Cột đích | Cột nguồn | Loại | Kiểu con | Bước SQL |
|---|---|---|---|---|
| stg_chuyen_di.gia_cuoc_vnd | chuyen_di.gia_cuoc_vnd | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.gia_cuoc_vnd | chuyen_di.trang_thai | INDIRECT | FILTER | 01_stg_chuyen_di.sql |
| stg_thanh_toan.so_tien | thanh_toan.so_tien | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| stg_thanh_toan.so_tien | thanh_toan.trang_thai | INDIRECT | FILTER | 02_stg_thanh_toan.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_thanh_toan.so_tien | DIRECT | AGGREGATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_chuyen_di.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_thanh_toan.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| dac_trung_tai_xe.gia_tb_vnd | chuyen_di.gia_cuoc_vnd | DIRECT | AGGREGATION | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.gia_tb_vnd | chuyen_di.trang_thai | INDIRECT | CONDITIONAL | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.ty_le_huy | chuyen_di.trang_thai | INDIRECT | CONDITIONAL | 04_dac_trung_tai_xe.sql |
| doanh_thu_theo_kenh.ngay | stg_chuyen_di.ket_thuc_luc | DIRECT | TRANSFORMATION | 03_doanh_thu_theo_kenh.sql |
| dac_trung_tai_xe.chuyen_cuoi_luc | chuyen_di.ket_thuc_luc | DIRECT | AGGREGATION | 04_dac_trung_tai_xe.sql |

## Phân tích tác động

> Chọn một thay đổi có thật ở nguồn (ví dụ hệ thống thanh toán bắt đầu ghi một phần `so_tien` theo nghìn đồng,
> hoặc ứng dụng thêm giá trị mới cho `trang_thai`). Lần theo bảng lineage ở trên tới các cột cuối cùng.

**Thay đổi:** Tình huống học viên đề xuất phân tích: giá cước của đối tác HK02 được ghi theo nghìn đồng thay vì VND. Chờ xác minh với chứng từ.
**Cột hạ nguồn bị ảnh hưởng:** `chuyen_di.gia_cuoc_vnd` → `dac_trung_tai_xe.gia_tb_vnd`.
**Báo cho:** Đề xuất báo Data Engineering và Data Science. Owner nghiệp vụ của giá cước là Trưởng khối Vận hành. Khi R07 trượt, báo Trưởng khối Vận hành và Giám đốc Tài chính.
**Chặn, cảnh báo hay cách ly:** Đề xuất cách ly bản ghi vi phạm và đối chiếu chứng từ trước khi tính đặc trưng.
**Vì sao:** Nếu giá cước ghi theo nghìn đồng được tính như VND, giá cước trung bình của tài xế có thể thấp hơn thực tế.

## Chất lượng cho mô hình

> Bước 4 do nhóm Khoa học dữ liệu chạy mỗi thứ Hai để chấm điểm tài xế (xếp chuyến ưu tiên, thưởng tuần).

**Đặc trưng nào bị lỗi tuần 48 làm sai, và sai theo hướng nào:** Theo tình huống đề xuất, `gia_tb_vnd` có thể thấp hơn thực tế. Kết luận về dữ liệu tuần 48 chờ đối chiếu chứng từ.
**Lệch giữa lúc huấn luyện và lúc chạy:** Có thể xảy ra nếu dữ liệu huấn luyện và dữ liệu phục vụ mô hình dùng cách quy đổi đơn vị khác nhau.
**Quy tắc nào của nhóm nên chạy trước bước 4:** Đề xuất DQ-R07. SQL đã chạy được và kiểm tra tính nhất quán giữa hai bảng. Việc tích hợp trước bước 4 vẫn là đề xuất.
