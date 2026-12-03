-- Quy tắc chất lượng chạy được · CaseCo · Nhóm …
-- Mốc: trước buổi Ngày 5. Chạy thử: python3 -m labkit --chay-luat
--
-- Quy ước (handout 10):
--   * Mỗi quy tắc mở đầu bằng MỘT dòng tiêu đề:  -- DQ-R01 | Chiều | bang.cot
--     Chiều là một trong: Chính xác, Đầy đủ, Nhất quán, Kịp thời, Duy nhất, Hợp lệ (và "Hợp lý" nếu cần).
--     Mã và chiều phải trùng thẻ trong quy-tac-cde.md.
--   * Sau tiêu đề là đúng MỘT câu SELECT (hoặc WITH ... SELECT) trả về MỘT số: số dòng vi phạm.
--   * Bảng có sẵn: chuyen_di, thanh_toan (tên cột như file CSV, ô trống là NULL).
--     gia_cuoc_vnd và so_tien là số nguyên; thời điểm là chữ 'YYYY-MM-DD HH:MM'.
--   * :ngay_trich là thời điểm trích dữ liệu ('2026-11-30 06:00'), dùng cho chiều Kịp thời.
--   * Chỉ đọc. Câu INSERT, UPDATE, DELETE, CREATE bị chặn.
--   * Quy tắc phải bắt LOẠI lỗi, không bắt từng mã chuyến. Coach chấm trên một tuần dữ liệu khác mà
--     nhóm không được xem: "WHERE chuyen_id = 'CX48038'" sẽ không bắt được gì ở tuần đó.
--
-- Ví dụ (đã tắt, không được chấm; chữ "VD" đứng trước nên labkit bỏ qua):
-- VD DQ-R00 | Đầy đủ | thanh_toan.chuyen_id
-- SELECT COUNT(*) FROM thanh_toan WHERE chuyen_id IS NULL OR TRIM(chuyen_id) = '';
--
-- Viết quy tắc của nhóm từ dưới dòng này. Xóa chữ "VIẾT TIẾP" khi bắt đầu.
-- DQ-R01 | Đầy đủ | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*)
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND gia_cuoc_vnd IS NULL;

-- DQ-R02 | Hợp lệ | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*)
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND gia_cuoc_vnd < 0;

-- DQ-R03 | Hợp lệ | chuyen_di.trang_thai
SELECT COUNT(*)
FROM chuyen_di
WHERE trang_thai IS NULL
   OR trang_thai NOT IN ('hoan_thanh', 'huy');


-- DQ-R04 | Nhất quán | chuyen_di.trang_thai
SELECT COUNT(*)
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND datetime(ket_thuc_luc) < datetime(dat_luc);


-- DQ-R05 | Đầy đủ | chuyen_di.tai_xe_id
SELECT COUNT(*)
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND (tai_xe_id IS NULL OR TRIM(tai_xe_id) = '');


-- DQ-R06 | Hợp lệ | chuyen_di.tai_xe_id
SELECT COUNT(*)
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND tai_xe_id IS NOT NULL
  AND TRIM(tai_xe_id) <> ''
  AND tai_xe_id NOT GLOB 'TX[0-9][0-9][0-9][0-9]';


-- DQ-R07 | Nhất quán | chuyen_di.gia_cuoc_vnd
WITH tong_thanh_toan AS (
    SELECT chuyen_id,
           SUM(CASE don_vi
                   WHEN 'VND' THEN so_tien
                   WHEN 'nghin_VND' THEN so_tien * 1000
               END) AS tong_vnd
    FROM thanh_toan
    WHERE trang_thai = 'thanh_cong'
      AND don_vi IN ('VND', 'nghin_VND')
    GROUP BY chuyen_id
)
SELECT COUNT(*)
FROM chuyen_di AS c
INNER JOIN tong_thanh_toan AS t
    ON c.chuyen_id = t.chuyen_id
WHERE c.gia_cuoc_vnd <> t.tong_vnd;


-- DQ-R08 | Kịp thời | chuyen_di.ghi_nhan_luc
SELECT COUNT(*)
FROM chuyen_di
WHERE trang_thai = 'hoan_thanh'
  AND ket_thuc_luc IS NOT NULL
  AND ghi_nhan_luc IS NOT NULL
  AND (
      strftime('%s', ghi_nhan_luc)
      - strftime('%s', ket_thuc_luc)
  ) > 2 * 3600;


-- DQ-R09 | Duy nhất | chuyen_di.chuyen_id
WITH theo_ma AS (
    SELECT chuyen_id, COUNT(*) AS so_ban_ghi
    FROM chuyen_di
    GROUP BY chuyen_id
)
SELECT COALESCE(SUM(so_ban_ghi - 1), 0)
FROM theo_ma;


-- DQ-R10 | Hợp lệ | chuyen_di.kenh
SELECT COUNT(*)
FROM chuyen_di
WHERE kenh IS NULL
   OR kenh NOT IN ('ung_dung', 'doi_tac', 'doanh_nghiep');


-- DQ-R11 | Hợp lệ | thanh_toan.so_tien
SELECT COUNT(*)
FROM thanh_toan
WHERE trang_thai = 'thanh_cong'
  AND so_tien < 0;


-- DQ-R12 | Hợp lệ | thanh_toan.don_vi
SELECT COUNT(*)
FROM thanh_toan
WHERE don_vi IS NULL
   OR don_vi NOT IN ('VND', 'nghin_VND');
