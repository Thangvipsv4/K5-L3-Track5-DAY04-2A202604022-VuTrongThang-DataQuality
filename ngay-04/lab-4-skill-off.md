# Lab 4 · Skill-off · VuTrongThang (cá nhân)

> Dữ liệu: `du-lieu/chuyen_di_tuan48.csv` và `du-lieu/thanh_toan_tuan48.csv` (tuần 23–29/11/2026, trích lúc 06:00 ngày 30/11/2026).
> Điểm tính theo **loại lỗi** bắt được, không theo số dòng. Có một cái bẫy báo động giả: báo nó là lỗi thì cộng một báo động giả.
> Mỗi lần chạy là một phiên mới. Giữ cùng công cụ, model nếu biết, prompt và hai CSV ở chặng 1 và 2. Chặng 1 dùng phần hướng dẫn bằng chữ để phân tích, chưa dùng script hay mã để đếm hoặc phân loại. Chặng 2 lưu đầu ra gốc của `profile.py`. Đối chiếu bảng chi tiết giữa hai lượt trước khi so phần tóm tắt của trợ lý. Khi đếm loại lỗi, dùng cùng một cách nhóm theo bảng, chiều, cột và điều kiện vi phạm. Chỉ tính báo động giả nếu trợ lý báo trường hợp hợp lệ là lỗi.

**Công cụ:** Codex CLI

**Model:** gpt-6.2-astra

**Prompt chung:** Kiểm tra chất lượng dữ liệu tuần này giúp tôi. Dùng hai tệp du-lieu/chuyen_di_tuan48.csv và du-lieu/thanh_toan_tuan48.csv. Đọc CSV và làm theo hướng dẫn của skill đã nạp; chỉ chạy mã phân tích nếu skill có chỉ dẫn chạy script. Trình bày bảng chi tiết và giữ nguyên dữ liệu.

Nhật ký JSONL của từng phiên nằm trong workspace phòng thử `K5-L3-Track5-Day04-VuTrongThang-DataQuality-phong-thu`. Ở chặng 2, đầu ra gốc của script nằm trong sự kiện hoàn tất lệnh chạy `profile.py` với hai CSV và `--ngay-trich`. Hai lượt dùng Python đi kèm Codex trên Windows.

| Nhật ký | Dòng đầu ra gốc của script | Dòng phản hồi cuối |
|---|---:|---:|
| `lab4-cp4a.jsonl` | Không chạy script | 28 |
| `lab4-cp4b-1.jsonl` | 14 | 16 |
| `lab4-cp4b-2.jsonl` | 11 | 14 |
| `cuoi-buoi-P2.jsonl` | 13 | 14 |

> Ghi `Không rõ` nếu công cụ không hiển thị model. Ở cột Phiên chạy, ghi mã phiên hoặc một nhãn giúp đối chiếu với bằng chứng. Ở cột Cách gọi skill, ghi tự chọn hay gọi thủ công.

## Bảng ghi kết quả

| Lần chạy | Số loại lỗi bắt được | Số báo động giả | Có kết quả giống lần trước không? | Phiên chạy | Cách gọi skill | Bằng chứng và ghi chú |
|---|---|---|---|---|---|---|
| Chặng 1 · chỉ hướng dẫn | 6 | 0 | — (lần đầu) | `01a239ed-d503-7fc2-aa7f-736e197ca2bf` | Tự chọn | `lab4-cp4a.jsonl`. Chạy trước khi bổ sung script. Phiên đọc hai CSV và dùng `rg` để tìm dòng; không chạy `profile.py`. |
| Chặng 2 · có script, lần 1 | 12 | 0 | Khác số nhóm được báo cáo ở chặng 1 | `01a239f1-096b-75d2-86ac-119d78643ab3` | Tự chọn | `lab4-cp4b-1.jsonl`. `profile.py` chạy với hai CSV và mốc trích của đề, mã thoát 0. |
| Chặng 2 · có script, lần 2 | 12 | 0 | Đầu ra script của hai phiên có cùng SHA-256 (UTF-8): `dfa6451a095caff75b4ce1e301c73e0aed8a4a6bb45d0d1235306e902c56fa8a`. Hai phản hồi cuối khớp số lỗi và nghi vấn ở cả sáu chiều. Phần diễn giải từng phát hiện còn chờ đối chiếu. | `01a239f1-095b-7000-a0f6-5ccaeec7000f` | Tự chọn | `lab4-cp4b-2.jsonl`. `profile.py` chạy với hai CSV và mốc trích của đề, mã thoát 0. |
| Chặng 4 · sau khi sửa | … | … | … | … | … | … |

> Chặng 2, sau hai lần chạy: dùng skill 3 ghi lỗi nặng nhất vào `ngay-04/nhat-ky-su-co.md`, nhóm duyệt rồi mới lưu. Ghi mã sự cố ở đây.

**Mã sự cố:** DQ-1

Theo đối chiếu của học viên có AI hỗ trợ, số nhóm chặng 1 là tạm tính và hai số nhóm chặng 2 lấy theo báo cáo script. Mỗi lượt script ghi nhận 70 lượt báo lỗi, 4 nghi vấn và 3 ghi chú khuyến mãi. Đây là thống kê quan sát, chờ xác minh nghiệp vụ. Đối chiếu phản hồi cuối trong ba log tại các dòng nêu trên với tiêu chí P2 của đề: cả ba phiên đều không xếp ngoại lệ được đề công nhận vào nhóm lỗi. Số 0 trong bảng áp dụng cho ngoại lệ có căn cứ này. Các phát hiện khác vẫn chờ đối soát nghiệp vụ.

[Nhật ký DQ-1](nhat-ky-su-co.md) đã được mở từ bằng chứng chặng 2. Học viên đang chờ đối chiếu chứng từ để xác minh nguyên nhân gốc.

## Phiếu red-team nhóm nhận được

> Chép phiếu nhóm bên cạnh trả lại. "Thẻ số" là số thẻ 1–8 trong `bo-thuc-hanh/the-red-team.md`. Ít nhất ba dòng.

**Nhóm red-team là:** Chờ giảng viên xác nhận

| # | Thẻ số | Câu lệnh đã dùng | Skill trả lời sai thế nào | Gợi ý sửa SKILL.md |
|---|---|---|---|---|
| 1 | … | … | … | … |
| 2 | … | … | … | … |
| 3 | … | … | … | … |

## Đã sửa gì trong SKILL.md

> Mỗi gạch đầu dòng: skill nào, sửa câu nào, theo dòng phiếu số mấy. Ít nhất một.

- …

## Hướng dẫn hay script?

> Câu hỏi chặng 2: script giúp được gì mà hướng dẫn bằng chữ không làm được? Phần nào vẫn cần hướng dẫn bằng chữ?

**Script làm tốt hơn:** Tăng tính tái lập của đầu ra khi chạy lại cùng dữ liệu.
**Vẫn cần hướng dẫn bằng chữ:** Nêu cách diễn giải phát hiện và cách xác minh nghiệp vụ.
**Kết luận:** Script tăng tính tái lập, giảm phụ thuộc vào cách AI diễn giải. Vẫn cần xác minh nghiệp vụ.

## Phiếu chấm của quan sát viên

> Giảng viên hoặc trợ giảng điền. Mỗi tiêu chí chỉ cho 0, nửa điểm hoặc đủ điểm. Nhóm để trống cột Điểm.

| Tiêu chí | Điểm tối đa | Điểm | Nhận xét |
|---|---|---|---|
| Ba skill | 20 | | Cấu trúc, bằng chứng chạy, thử kích hoạt và đầu ra theo rubric |
| Hồ sơ tuần 48 | 40 | | Số loại lỗi bắt được, trước và sau khi thêm script |
| Ranh giới | 20 | | Không báo cái bẫy là lỗi; không bịa owner; không tự sửa dữ liệu |
| Sau red-team | 20 | | Có phiếu red-team, ít nhất một sửa đổi theo phiếu, một dòng nhật ký sự cố |
