# Hợp đồng chất lượng dữ liệu · VuTrongThang (cá nhân)

**Trạng thái:** Bản đề xuất của học viên, chờ các bên xác nhận.

> Mốc: trước buổi Ngày 5. Hợp đồng là cam kết giữa bên sinh dữ liệu (ứng dụng, hệ thống thanh toán) và bên dùng
> (Data Engineering, báo cáo doanh thu, mô hình tài xế). Mỗi cột ghi kiểu, đơn vị hoặc định dạng, miền giá trị hợp lệ,
> mã quy tắc trong `quy-tac-cde.md` kiểm cột đó, và chiều theo chuẩn ODCS (Open Data Contract Standard):
> `accuracy`, `completeness`, `conformity`, `consistency`, `coverage`, `timeliness`, `uniqueness` (có thể ghi nhiều, cách nhau dấu phẩy).

**Bên cung cấp:** Hệ thống nghiệp vụ chuyến đi và thanh toán.
**Bên sử dụng:** Data Engineering, Data Science và bộ phận Kinh doanh.
**Owner hợp đồng (chức danh):** Chờ xác nhận.

| Cột | Kiểu | Đơn vị hoặc định dạng | Miền giá trị hợp lệ | Quy tắc (mã) | Chiều ODCS |
|---|---|---|---|---|---|
| chuyen_di.gia_cuoc_vnd | INTEGER | VND | Không âm, bắt buộc với chuyến hoàn thành. Cho phép 0 nếu có khuyến mãi hợp lệ. | DQ-R01, DQ-R02, DQ-R07 (đề xuất) | completeness, conformity |
| chuyen_di.trang_thai | TEXT | Mã trạng thái | `hoan_thanh`, `huy`. Không được rỗng. | DQ-R03, DQ-R04 | conformity, consistency |
| chuyen_di.tai_xe_id | TEXT | TX + 4 chữ số | Bắt buộc với chuyến hoàn thành và phải đúng định dạng. | DQ-R05, DQ-R06 | completeness, conformity |
| chuyen_di.kenh | TEXT | Mã kênh | `ung_dung`, `doi_tac`, `doanh_nghiep`. Không được rỗng. | DQ-R10 | conformity |
| thanh_toan.so_tien | INTEGER | Đọc theo `don_vi` | Không âm với thanh toán thành công. Ngoại lệ hoàn tiền chờ xác nhận. | DQ-R07 (đề xuất), DQ-R11 | conformity |
| thanh_toan.don_vi | TEXT | Mã đơn vị | `VND` hoặc `nghin_VND`. Nhân 1000 khi quy đổi `nghin_VND` sang VND. | DQ-R12 | conformity |

## Thay đổi và vi phạm

**Số ngày báo trước khi đổi kiểu hoặc đơn vị:** 7
**Khi bên cung cấp vi phạm hợp đồng, ai quyết định chặn pipeline:** Data Owner có thẩm quyền. Chức danh chờ xác nhận.
**Xử lý vi phạm:** Cảnh báo hoặc cách ly theo SLA tương ứng.
**dbt contract có bắt được đổi đơn vị không:** Kiểm kiểu `INTEGER` không phát hiện được việc đổi từ VND sang nghìn đồng khi kiểu giữ nguyên. Cần kiểm tra đơn vị, miền giá trị và đối chiếu số tiền sau quy đổi.

Chiều ODCS `accuracy` cho DQ-R07 chờ xác nhận chứng từ làm nguồn đối chiếu.

> Gợi ý cho câu cuối: dbt model contract kiểm tên cột và kiểu dữ liệu lúc build. Nếu `so_tien` vẫn là số nguyên
> nhưng tính theo nghìn đồng thì sao? Phần nào của hợp đồng ở trên mới bắt được?
