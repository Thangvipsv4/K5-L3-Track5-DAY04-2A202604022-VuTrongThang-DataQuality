# Quy tắc chất lượng cho CDE · VuTrongThang (cá nhân)

> **Cuối buổi (phần capstone 2:25–2:45):** dùng skill `caseco-dq-rule` nháp ít nhất hai quy tắc cho mỗi CDE
> `chuyen_di.gia_cuoc_vnd`, `chuyen_di.trang_thai`, `chuyen_di.tai_xe_id`. Nhóm quyết ngưỡng và owner.
> Dòng **Nguồn:** ghi `Nhóm` nếu nhóm tự viết. Nếu dùng AI, ghi tên công cụ thực tế và phần nhóm chỉnh, ví dụ `Codex, nhóm sửa cách đo`. Đây là thói quen minh bạch về đóng góp của AI, dùng lại ở Ngày 13.
>
> **Trước buổi Ngày 5:** thêm thẻ tới ít nhất 12 quy tắc (DQ-R07 trở đi), phủ đủ sáu chiều, có `chuyen_di.kenh`
> và `thanh_toan.so_tien`/`thanh_toan.don_vi`, ít nhất một quy tắc đối chiếu hai bảng. Mỗi thẻ có
> **Hành động khi trượt:** `chặn`, `cảnh báo` hoặc `cách ly`, và một câu SQL cùng mã trong `dq_rules.sql`.
>
> Owner phải trùng `capstone/skills/caseco-dq-rule/references/owners.md`. Ngưỡng là con số.
> "Khi trượt" ghi "Mở sự cố mức 1/2/3, báo <ai>". Cách viết theo `capstone/skills/caseco-dq-rule/assets/the-quy-tac.md`.

### DQ-R01 · Thiếu giá cước

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · Chuyến hoàn thành thiếu giá cước. Tính theo ngày kết thúc. |
| Ngưỡng | Đề xuất 0 dòng vi phạm/ngày |
| Đo bằng | Đếm số dòng vi phạm hằng ngày. Giờ chạy chờ xác nhận. |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2. SLA khoanh vùng 8 giờ. Báo Trưởng khối Vận hành và Giám đốc Tài chính. |
| Phục vụ quyết định | Kiểm soát giá cước |

**Nguồn:** Codex hỗ trợ; học viên chọn chiều, phạm vi, ngưỡng đề xuất và mức sự cố.
**Hành động khi trượt:** cảnh báo

### DQ-R02 · Giá cước âm

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · Chuyến hoàn thành có giá cước âm. |
| Ngưỡng | Đề xuất 0 dòng vi phạm/ngày |
| Đo bằng | Đếm số dòng vi phạm hằng ngày. Giờ chạy chờ xác nhận. |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2. SLA khoanh vùng 8 giờ. Báo Trưởng khối Vận hành và Giám đốc Tài chính. |
| Phục vụ quyết định | Kiểm soát giá cước |

**Nguồn:** Codex hỗ trợ; học viên chọn chiều, phạm vi, ngưỡng đề xuất và mức sự cố.
**Hành động khi trượt:** cách ly

### DQ-R03 · Trạng thái ngoài danh mục

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.trang_thai` · Toàn bộ chuyến. Danh mục đề xuất: `hoan_thanh`, `huy`. Chờ xác nhận danh mục đầy đủ. |
| Ngưỡng | Đề xuất 0 dòng vi phạm/ngày |
| Đo bằng | Đếm số dòng vi phạm hằng ngày. Giờ chạy chờ xác nhận. |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2. SLA khoanh vùng 8 giờ. Báo Steward dữ liệu chuyến đi và Trưởng Data Engineering. |
| Phục vụ quyết định | Thống kê chuyến đi |

**Nguồn:** Codex hỗ trợ; học viên chọn chiều, phạm vi, ngưỡng đề xuất và mức sự cố.
**Hành động khi trượt:** cách ly

### DQ-R04 · Thứ tự thời gian chuyến

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `chuyen_di.trang_thai` · Chuyến hoàn thành có thời gian kết thúc trước thời gian đặt |
| Ngưỡng | Đề xuất 0 dòng vi phạm/ngày |
| Đo bằng | Đếm số dòng vi phạm hằng ngày. Giờ chạy chờ xác nhận. |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2. SLA khoanh vùng 8 giờ. Báo Steward dữ liệu chuyến đi và Trưởng Data Engineering. |
| Phục vụ quyết định | Thống kê chuyến đi |

**Nguồn:** Codex hỗ trợ; học viên chọn chiều, phạm vi, ngưỡng đề xuất và mức sự cố.
**Hành động khi trượt:** cách ly

### DQ-R05 · Thiếu mã tài xế

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.tai_xe_id` · Chuyến hoàn thành thiếu mã tài xế. Tính theo ngày kết thúc. |
| Ngưỡng | Đề xuất 0 dòng vi phạm/ngày |
| Đo bằng | Đếm số dòng vi phạm hằng ngày. Giờ chạy chờ xác nhận. |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 1. SLA khoanh vùng 2 giờ. Báo Steward dữ liệu chuyến đi và nhóm Data Science. |
| Phục vụ quyết định | Tổng hợp và đánh giá tài xế |

**Nguồn:** Codex hỗ trợ; học viên chọn chiều, phạm vi, ngưỡng đề xuất và mức sự cố.
**Hành động khi trượt:** cảnh báo

### DQ-R06 · Sai định dạng mã tài xế

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.tai_xe_id` · Chuyến hoàn thành có mã tài xế khác NULL, không rỗng và không khớp mẫu đề xuất TX + 4 chữ số. Đặc tả chính thức chờ xác nhận. |
| Ngưỡng | Đề xuất 0 dòng vi phạm/ngày |
| Đo bằng | Đếm số dòng vi phạm hằng ngày. Giờ chạy chờ xác nhận. |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2. SLA khoanh vùng 8 giờ. Báo Steward dữ liệu chuyến đi và nhóm Data Science. |
| Phục vụ quyết định | Tổng hợp và đánh giá tài xế |

**Nguồn:** Codex hỗ trợ; học viên chọn chiều, phạm vi, ngưỡng đề xuất và mức sự cố.
**Hành động khi trượt:** cảnh báo

### DQ-R07 · Giá cước lệch thanh toán sau quy đổi

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · Dùng INNER JOIN theo `chuyen_id` để đối chiếu chuyến với thanh toán `thanh_cong` có đơn vị `VND` hoặc `nghin_VND`. Cộng thanh toán sau khi nhân 1000 với đơn vị `nghin_VND`. Chênh lệch khác 0 là vi phạm theo đề xuất. Đối chiếu tính nhất quán giữa hai bảng. Nguồn chuẩn cho giá cước chưa được xác lập. |
| Ngưỡng | Đề xuất 0 dòng vi phạm/ngày |
| Đo bằng | Đếm số dòng vi phạm hằng ngày. Giờ chạy chờ xác nhận. |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2. SLA khoanh vùng 8 giờ. Báo Trưởng khối Vận hành và Giám đốc Tài chính. |
| Phục vụ quyết định | Chờ xác nhận |

**Nguồn:** Học viên đề xuất, Codex hỗ trợ rà soát và ghi thẻ.
**Hành động khi trượt:** cách ly

### DQ-R08 · Ghi nhận chậm quá 2 giờ

| Trường | Giá trị |
|---|---|
| Chiều | Kịp thời |
| CDE và phạm vi | `chuyen_di.ghi_nhan_luc` · Chuyến hoàn thành có đủ `ket_thuc_luc` và `ghi_nhan_luc`. Vi phạm đề xuất khi trễ quá 2 giờ giữa hai mốc. |
| Ngưỡng | Đề xuất 0 dòng vi phạm/ngày |
| Đo bằng | Đếm số dòng vi phạm hằng ngày. Giờ chạy chờ xác nhận. |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2. SLA khoanh vùng 8 giờ. Báo Steward dữ liệu chuyến đi và Trưởng Data Engineering. |
| Phục vụ quyết định | Chờ xác nhận |

**Nguồn:** Học viên đề xuất, Codex hỗ trợ rà soát và ghi thẻ.
**Hành động khi trượt:** cảnh báo

### DQ-R09 · Trùng mã chuyến

| Trường | Giá trị |
|---|---|
| Chiều | Duy nhất |
| CDE và phạm vi | `chuyen_di.chuyen_id` · Đếm số bản ghi dư theo `chuyen_id` trên toàn bộ tập dữ liệu. |
| Ngưỡng | Đề xuất 0 bản ghi dư trên toàn bộ tập dữ liệu |
| Đo bằng | Tổng số bản ghi vượt quá bản ghi đầu tiên của mỗi mã trên toàn bộ tập, tính ở mỗi lượt chạy hằng ngày. Giờ chạy chờ xác nhận. |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2. SLA khoanh vùng 8 giờ. Báo Steward dữ liệu chuyến đi và Trưởng Data Engineering. |
| Phục vụ quyết định | Chờ xác nhận |

**Nguồn:** Học viên đề xuất, Codex hỗ trợ rà soát và ghi thẻ.
**Hành động khi trượt:** cách ly

### DQ-R10 · Kênh ngoài danh mục

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.kenh` · Danh mục kênh đề xuất: `ung_dung`, `doi_tac`, `doanh_nghiep`. Danh mục chính thức và phạm vi chờ xác nhận. |
| Ngưỡng | Đề xuất 0 dòng vi phạm/ngày |
| Đo bằng | Đếm số dòng vi phạm hằng ngày. Giờ chạy chờ xác nhận. |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2. SLA khoanh vùng 8 giờ. Báo Steward dữ liệu chuyến đi và bộ phận Marketing. |
| Phục vụ quyết định | Chờ xác nhận |

**Nguồn:** Học viên đề xuất, Codex hỗ trợ rà soát và ghi thẻ.
**Hành động khi trượt:** cảnh báo

### DQ-R11 · Số tiền thanh toán âm

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `thanh_toan.so_tien` · Bản kiểm thử đề xuất đếm mọi số tiền âm trong giao dịch `thanh_cong`. Ngoại lệ hoàn tiền hợp lệ chờ căn cứ nhận diện. |
| Ngưỡng | Đề xuất 0 dòng vi phạm/ngày |
| Đo bằng | Đếm số dòng vi phạm hằng ngày. Giờ chạy chờ xác nhận. |
| Owner | Giám đốc Tài chính |
| Khi trượt | Mở sự cố mức 2. SLA khoanh vùng 8 giờ. Báo Chuyên viên đối soát thanh toán và Giám đốc Tài chính. |
| Phục vụ quyết định | Chờ xác nhận |

**Nguồn:** Học viên đề xuất, Codex hỗ trợ rà soát và ghi thẻ.
**Hành động khi trượt:** cách ly

### DQ-R12 · Đơn vị thanh toán ngoài danh mục

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `thanh_toan.don_vi` · Danh mục đơn vị đề xuất: `VND`, `nghin_VND`. Danh mục chính thức và phạm vi chờ xác nhận. |
| Ngưỡng | Đề xuất 0 dòng vi phạm/ngày |
| Đo bằng | Đếm số dòng vi phạm hằng ngày. Giờ chạy chờ xác nhận. |
| Owner | Giám đốc Tài chính |
| Khi trượt | Mở sự cố mức 2. SLA khoanh vùng 8 giờ. Báo Chuyên viên đối soát thanh toán và Giám đốc Tài chính. |
| Phục vụ quyết định | Chờ xác nhận |

**Nguồn:** Học viên đề xuất, Codex hỗ trợ rà soát và ghi thẻ.
**Hành động khi trượt:** cách ly
