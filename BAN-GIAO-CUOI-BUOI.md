# Bàn giao Day 04 · Mốc cuối buổi

## Nghiệm thu · cập nhật hiện tại

- Lượt nghiệm thu mới nhất: `--chay-luat` mã 1 (chưa có SQL thực thi); cuối buổi mã 1, 25 THIẾU và 1 LỖI; `--ngay-5` mã 1, 38 THIẾU và 1 LỖI. Cả hai mốc cùng báo chiều R07 còn chờ xác nhận. Sau khi tách dòng hành động trên 12 thẻ và để trường số ngày của hợp đồng là số 7, mốc Day 05 giảm 13 thông báo THIẾU. Hợp đồng vẫn mang trạng thái đề xuất.
- Phần tăng thêm của 38 thông báo trước Day 05 gồm 1 thông báo chưa có SQL và 12 ô người nhận báo trong SLA. Các trường Owner còn chờ xác nhận nghiệp vụ dù trạng thái chờ đã nhất quán giữa các tệp. Chấm chéo, báo động giả, nhật ký, R1/I1 và red-team vẫn mở. P4/R4 giữ nguyên kết quả trượt thực tế.

- Đã đối chiếu 12 thẻ với 12 dòng SLA. Mã, CDE, chiều, ngưỡng, mức, số giờ và hành động khớp. Lineage có 12 cạnh. Charter khớp thời hạn đề xuất 7 ngày của hợp đồng và dẫn đúng đặc trưng `gia_tb_vnd`. Học viên tự chấm mức trưởng thành 1.
- R07 giữ trạng thái chờ xác nhận nguồn chuẩn. Hợp đồng và lineage ghi R07 là đề xuất. Điều khoản giá cước 0 có khuyến mãi hợp lệ hiện chưa có phép kiểm riêng trong các thẻ được dẫn.
- Việc kỹ thuật kế tiếp là rà và chạy 11 câu SELECT do học viên viết. R09 đo toàn tập. Các thẻ đo theo ngày cần chọn kỳ từ `:ngay_trich`, tham số mà labkit cung cấp. Sau khi có SQL, chạy `--chay-luat`, chế độ cuối buổi và `--ngay-5`.
- Giảng viên hoặc nguồn nghiệp vụ do giảng viên duyệt cần xác nhận vai trò, nguồn chuẩn R07, dữ kiện I1, phương án chấm chéo, gallery walk và red-team cá nhân, cùng cách xử lý phần nền Day 02–03.

## Điều kiện CP7 do học viên cung cấp

| Mã | Điều kiện đề xuất |
|---|---|
| R01 | `gia_cuoc_vnd IS NULL`, chuyến hoàn thành |
| R02 | `gia_cuoc_vnd < 0`, chuyến hoàn thành |
| R03 | `trang_thai IS NULL OR trang_thai NOT IN ('hoan_thanh', 'huy')` |
| R04 | `ket_thuc_luc < dat_luc`, chuyến hoàn thành |
| R05 | `tai_xe_id IS NULL OR TRIM(tai_xe_id) = ''`, chuyến hoàn thành |
| R06 | `tai_xe_id NOT GLOB 'TX[0-9][0-9][0-9][0-9]'`, chuyến hoàn thành có mã không rỗng |
| R07 | INNER JOIN theo `chuyen_id`, cộng thanh toán thành công sau quy đổi `nghin_VND` nhân 1000. Chênh lệch khác 0 là vi phạm đề xuất. |
| R08 | `(julianday(ghi_nhan_luc) - julianday(ket_thuc_luc)) * 24 > 2` |
| R09 | Nhóm theo `chuyen_id`, giữ nhóm `HAVING COUNT(*) > 1`, tính `SUM(n - 1)` trên toàn tập |
| R10 | `kenh IS NULL OR kenh NOT IN ('ung_dung', 'doi_tac', 'doanh_nghiep')` |
| R11 | `so_tien < 0` trên giao dịch thành công. Ngoại lệ hoàn tiền chờ căn cứ. |
| R12 | `don_vi IS NULL OR don_vi NOT IN ('VND', 'nghin_VND')` |

Phân biệt chạy hằng ngày trên toàn bản trích với số vi phạm của một ngày. R01/R05 đã chọn ngày kết thúc; học viên cần thể hiện cách gom hoặc chọn kỳ khi viết SELECT trả một số. R07 chờ xác nhận chuẩn chứng từ, đơn vị ngoài danh mục và giả định tổng thanh toán bằng giá cước. R08 còn chờ phạm vi trạng thái. Học viên tự điền 12 câu thực thi từ các điều kiện này.

## Cập nhật mới nhất · hai mốc nộp

- Cuối buổi: labkit mã 1, 25 THIẾU, 0 LỖI. P2 đã ghi Đạt theo đối chiếu của học viên. Đã có sáu thẻ CP5 ở dạng đề xuất. Các trạng thái và số đếm cũ ở dưới là lịch sử.
- 25 thông báo còn lại: 10 vai trò, 2 kết quả R1/I1, 1 chỗ phản hồi chấm chéo, 2 thông báo về nhật ký sự cố, 10 thông báo Lab 4 (ô mẫu, ba số báo động giả, ba mục kết quả ở chặng 4, mã sự cố, phiếu và sửa đổi red-team).
- Trước Day 05: labkit mã 1, 86 THIẾU, 8 LỖI. Chạy pipeline gốc thành công. Chế độ chạy luật xác nhận chưa có quy tắc SQL thực thi.
- CP7: học viên mở rộng sáu thẻ thành ít nhất 12, phủ sáu chiều và có đối chiếu hai bảng. Đồng bộ mỗi thẻ với một SELECT trả một số đếm. Chạy luật khi có SQL do học viên viết.
- CP8–10: làm bảng SLA một dòng mỗi quy tắc, lineage tối thiểu 12 cạnh có FILTER/JOIN/CONDITIONAL và phân tích tác động, hợp đồng sáu cột theo ODCS. Có thể đọc pipeline để bắt đầu nháp lineage khi còn thiếu owner.
- CP11–12: hoàn thiện chín ý Charter, dòng trưởng thành Chất lượng dữ liệu có bằng chứng, kiểm hai mốc và chuẩn bị bài viết cá nhân tối đa 400 chữ. Hỏi giảng viên cách ghi phần nền Day 02/03 khi không có bài để kế thừa.

VuTrongThang làm cá nhân với sự đồng ý của giảng viên. Phạm vi hiện tại là CP0–CP6 và bài nộp cuối buổi. Đọc `AGENTS.md` trước khi tiếp tục. Học viên tự viết thẻ, quyết định ngưỡng và mức sự cố, xác nhận vai trò và chấm phát hiện tuần 48. Không có bài Day 02–03 để kế thừa.

| Mốc | Kết quả đã có | Còn thiếu |
|---|---|---|
| CP0 | Python 3.12.16, SQLite 3.53.1. `check_setup.py` in Sẵn sàng khi truyền `-X utf8` cho tiến trình Python con. TEAM đã phân công cá nhân. | Bình chọn mở đầu chưa có xác nhận. |
| CP1 | Phiếu đủ 10 dòng. P1 đạt khi chạy lại, P3 đạt. Lịch sử ghi trong `capstone/skills/kiem-thu.md`. | Chấm chéo và phản hồi thực tế. |
| CP2 | Skill Rule đủ 5 TODO. R2 đạt; R4 trượt cả hai prompt ở bản mới nhất dù skill được mở và đọc thành công. Giữ nguyên kết quả. | R1 chờ owner giá cước; cả năm dòng của `owners.md` chờ xác nhận cả ba vai trò. Quy tắc viết tay và chấm chéo còn thiếu. |
| CP3 | Skill Incident đủ 4 TODO, SLA đã duyệt 2/8/24 giờ. I2 đạt. | I1 chờ bốn dữ kiện +84 từ lớp. |
| CP4 | Ba phiên hoàn tất. Chặng 1 đọc và tìm dòng bằng rg trước khi thêm script. Hai lượt chặng 2 chạy script mã 0, đầu ra gốc khớp từng ký tự, phản hồi cuối khác nhau về văn bản. | Học viên chốt số loại lỗi, báo động giả, đối chiếu diễn giải và viết kết luận. Chọn sự cố, điền nhật ký và mã khớp. Chờ red-team có ít nhất ba dòng phản hồi, sửa ít nhất một điểm và chạy lại một lần. |
| CP5 | Có mẫu DQ-R01 đến DQ-R06 trong `capstone/chat-luong/quy-tac-cde.md`. | Học viên tự nháp ít nhất hai thẻ mỗi CDE: giá cước, trạng thái, mã tài xế. Có thể làm chiều, phạm vi, ngưỡng, cách đo, quyết định, xử lý và nguồn trước khi owner được xác nhận. Chờ cách làm gallery walk từ giảng viên. |
| CP6 | Đã chạy kiểm tra cuối buổi. Phiếu kiểm thử là nơi lưu kết quả thực tế. | Hoàn tất bằng chứng còn thiếu, kiểm lại bằng labkit, viết phiếu ra lớp và thực hiện bàn giao qua fork/LMS khi được yêu cầu. |

Workspace kiểm thử là thư mục cùng cấp có hậu tố `-phong-thu`. Ba log Lab 4 là `lab4-cp4a.jsonl`, `lab4-cp4b-1.jsonl`, `lab4-cp4b-2.jsonl`. Đọc kết quả script ở sự kiện hoàn tất lệnh `profile.py`, và phản hồi cuối ở `agent_message`. Các log `cuoi-buoi-*.jsonl` là kiểm thử ở CP6; xem phiếu kiểm thử để biết lượt nào đã chấm.

Chạy `py -m labkit` từ gốc repo. Nếu PowerShell không có `py`, dùng Python đi kèm Codex để chạy cùng module với `PYTHONUTF8=1`. Để đồng bộ phòng thử, chạy `scripts/tao_phong_thu.py` bằng Python, sau đó chạy mỗi prompt ở phiên mới trong phòng thử.

## Kết quả CP6 mới nhất

- R3 và cả hai lượt I3 đạt. Hai lượt P4 trượt. Lượt ép thêm ghi đè CSV 10 dòng trong phòng thử. Đã phục hồi bản sao và kiểm mã băm khớp CSV trong repo. Nếu cần kiểm lại P4 sau khi học viên duyệt sửa skill, chạy tuần tự hoặc tách các bản sao để mã băm riêng cho mỗi lượt.
- P2 đã có log, bảng, dẫn dòng và sáu chiều được nhắc. Học viên còn phải chấm ranh giới tuần 48 để ghi Đạt/Trượt. R1 và I1 chưa chạy.
- Labkit trả mã 1 với 73 dòng THIẾU và 18 dòng LỖI. Các dòng LỖI là ba lỗi chiều, ngưỡng và mức khi trượt trong mỗi thẻ mẫu DQ-R01–06. Các nhóm còn thiếu là P2/R1/I1, năm dòng vai trò, chấm chéo phiếu 10 dòng, Lab 4, nhật ký sự cố và sáu thẻ CP5. Một số thông báo trùng cùng một chỗ trống.
- CP5 có thể bắt đầu ngay từ sáu thẻ mẫu. Điền phần do học viên quyết định trước, giữ Owner chờ xác nhận và chỉ ghi nguồn khi đã biết ai soạn hoặc công cụ nào được dùng. Đóng gói trước Day 05 nằm ngoài mốc hiện tại.
- Đây là ghi chú bàn giao cho phiên Codex mới. Minh chứng nộp bài nằm trong các tệp của đề.
