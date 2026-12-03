# Phiếu săn lỗi · 10 dòng · Chu trình 1 · VuTrongThang (cá nhân)

> File: `du-lieu/chuyen_di_10_dong.csv`. Làm theo cặp trong 8 phút, rồi đổi phiếu với cặp bên cạnh để chấm chéo.
> Mỗi dòng ghi đúng một trong ba chữ: **Lỗi** (chắc chắn sai theo một quy tắc đã biết), **Nghi vấn** (bất thường, cần nghiệp vụ xác nhận), **Sạch**.
> Dòng Lỗi hoặc Nghi vấn ghi một trong sáu chiều: Chính xác, Đầy đủ, Nhất quán, Kịp thời, Duy nhất, Hợp lệ. Bằng chứng là cột và giá trị cụ thể, không viết "trông lạ".
> Cột "Phe thấy đau nhất" ghi Marketing, Tài chính hoặc Data Science: lỗi này làm hỏng quyết định của ai.

| Dòng | Chuyến | Lỗi hay nghi vấn | Chiều | Bằng chứng | Phe thấy đau nhất |
|---|---|---|---|---|---|
| 1 | CX1001 | Sạch | — | Mã xuất hiện một lần; đặt 08:02, kết thúc 08:31, ghi nhận 08:32 cùng ngày. | — |
| 2 | CX1002 | Lỗi | Đầy đủ | trang_thai=hoan_thanh nhưng gia_cuoc_vnd trống. | Tài chính |
| 3 | CX1003 | Lỗi | Nhất quán | kenh=Doi tac; dòng 2 và 7 dùng doi_tac. | Marketing |
| 4 | CX1004 | Lỗi | Nhất quán | ket_thuc_luc 08:05 sớm hơn dat_luc 08:20 cùng ngày 15 phút. | Data Science |
| 5 | CX1005 | Nghi vấn | Kịp thời | Kết thúc 22/11 lúc 09:01, ghi nhận 25/11 lúc 10:15, trễ 73 giờ 14 phút. | Tài chính |
| 6 | CX1005 | Lỗi | Duy nhất | chuyen_id=CX1005 trùng dòng 5, cùng tài xế và giờ đặt; giờ ghi nhận khác. | Tài chính |
| 7 | CX1007 | Nghi vấn | Chính xác | gia_cuoc_vnd=47 cho chuyến hoàn thành từ 08:30 đến 08:52; cần đối soát số tiền. | Tài chính |
| 8 | CX1008 | Nghi vấn | Hợp lệ | tai_xe_id=TX0023-B có hậu tố -B; các mã khác trong mẫu có dạng TX và bốn chữ số. | Data Science |
| 9 | CX1009 | Lỗi | Nhất quán | trang_thai=hoan_thanh và ghi nhận ngày 22/11, nhưng ket_thuc_luc là 22/12/2026. | Data Science |
| 10 | CX1010 | Lỗi | Hợp lệ | gia_cuoc_vnd=-45000 trên chuyến hoan_thanh. | Tài chính |

**Cặp chấm chéo là:** Chờ giảng viên xác nhận
**Một dòng hai cặp ghi khác nhau, và nhóm chốt thế nào:** …
