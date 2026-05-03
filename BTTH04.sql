-- Câu 1: 
SELECT *
FROM SinhVien
WHERE tuoi < (
    SELECT tuoi
    FROM SinhVien
    WHERE ma_sv = 'SV001'
);

-- Câu 2:
SELECT sv.ten_sv, sv.ma_sv, dk.diem
FROM SinhVien sv
JOIN DangKy dk ON sv.ma_sv = dk.ma_sv
JOIN KhoaHoc kh ON dk.ma_kh = kh.ma_kh
WHERE kh.ten_kh = 'Tiếng Anh Giao Tiếp'
AND dk.diem = (
    SELECT MAX(dk2.diem)
    FROM DangKy dk2
    JOIN KhoaHoc kh2 ON dk2.ma_kh = kh2.ma_kh
    WHERE kh2.ten_kh = 'Tiếng Anh Giao Tiếp'
);

-- Câu 3:
SELECT *
FROM SinhVien sv
WHERE NOT EXISTS (
    SELECT 1
    FROM DangKy dk
    WHERE dk.ma_sv = sv.ma_sv
);

-- Câu 4:
DELETE FROM DangKy
WHERE ma_kh = (
    SELECT ma_kh
    FROM KhoaHoc
    WHERE ten_kh = 'Triết học'
);

DELETE FROM KhoaHoc
WHERE ten_kh = 'Triết học';