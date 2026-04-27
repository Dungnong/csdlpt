USE PTIT_QLSV;
GO

--1. Insert CoSo — 6 cơ sở
INSERT INTO CoSo (MaCoSo, TenCoSo, DiaChi, KhuVuc) VALUES
('CSHN',    N'Cơ sở Hà Nội',
            N'Km10, Đường Nguyễn Trãi, Quận Hà Đông, Hà Nội',
            N'Bắc'),
('CSHY',    N'Cơ sở Hưng Yên',
            N'Đường Nguyễn Văn Linh, Thành phố Hưng Yên, Tỉnh Hưng Yên',
            N'Bắc'),
('CSBN',    N'Cơ sở Bắc Ninh',
            N'Phố Trần Hưng Đạo, Thành phố Bắc Ninh, Tỉnh Bắc Ninh',
            N'Bắc'),
('CSTPHCM', N'Cơ sở Thành phố Hồ Chí Minh',
            N'11 Nguyễn Đình Chiểu, Phường Đa Kao, Quận 1, Thành phố Hồ Chí Minh',
            N'Nam'),
('CSBD',    N'Cơ sở Bình Dương',
            N'Đường Lê Lợi, Thành phố Thủ Dầu Một, Tỉnh Bình Dương',
            N'Nam'),
('CSNB',    N'Cơ sở Ninh Bình',
            N'Phường Nam Thành, Thành phố Ninh Bình, Tỉnh Ninh Bình',
            N'Bắc');

--2. Insert Khoa 
INSERT INTO Khoa (MaKhoa, TenKhoa, MaCoSo) VALUES
-- Cơ sở Hà Nội (trạm tổng)
('CB1',   N'Cơ bản 1',                        'CSHN'),
('CNTT1', N'Công nghệ thông tin',              'CSHN'),
('VT1',   N'Viễn thông',                       'CSHN'),
('KTDT1', N'Kỹ thuật điện tử',                 'CSHN'),
('QTKD1', N'Quản trị kinh doanh',              'CSHN'),
('ATTT1', N'An toàn thông tin',                'CSHN'),
('TCKT1', N'Tài chính kế toán',                'CSHN'),
('DPT1',  N'Đa phương tiện',                   'CSHN'),
('AI1',   N'Trí tuệ nhân tạo',                 'CSHN'),
-- Cơ sở Hưng Yên
('CB2',   N'Cơ bản 2',                        'CSHY'),
('CNTT2', N'Công nghệ thông tin',              'CSHY'),
('QTKD2', N'Quản trị kinh doanh',              'CSHY'),
-- Cơ sở Bắc Ninh
('CB3',   N'Cơ bản 3',                        'CSBN'),
('CNTT3', N'Công nghệ thông tin',              'CSBN'),
('QTKD3', N'Quản trị kinh doanh',             'CSBN'),
-- Cơ sở Tp. Hồ Chí Minh
('CB4',   N'Cơ bản 4',                        'CSTPHCM'),
('CNTT4', N'Công nghệ thông tin',              'CSTPHCM'),
('QTKD4', N'Quản trị kinh doanh',              'CSTPHCM'),
-- Cơ sở Bình Dương
('CB5',   N'Cơ bản 5',                        'CSBD'),
('CNTT5', N'Công nghệ thông tin',              'CSBD'),
-- Cơ sở Ninh Bình
('CB6',   N'Cơ bản 6',                        'CSNB'),
('CNTT6', N'Công nghệ thông tin',              'CSNB');

--3. Insert Nganh 
INSERT INTO Nganh (MaNganh, TenNganh, MaKhoa) VALUES
-- Hà Nội
('CNTT',    N'Công nghệ thông tin',                   'CNTT1'),
('ATTT',    N'An toàn thông tin',                     'ATTT1'),
('KHMT',    N'Khoa học máy tính',                     'CNTT1'),
('KTDT',    N'Kỹ thuật điện tử - viễn thông',         'VT1'),
('KTDD',    N'Công nghệ kỹ thuật điện - điện tử',     'KTDT1'),
('DPT',     N'Công nghệ đa phương tiện',              'DPT1'),
('TCDPT',   N'Truyền thông đa phương tiện',           'DPT1'),
('QTKD',    N'Quản trị kinh doanh',                   'QTKD1'),
('TMDTVN',  N'Thương mại điện tử',                    'TCKT1'),
('MKT',     N'Marketing',                             'QTKD1'),
('KTK',     N'Kế toán',                               'TCKT1'),
('TTNT',    N'Trí tuệ nhân tạo',                      'AI1'),
('CNTTCLC', N'Công nghệ thông tin chất lượng cao',    'CNTT1'),
-- Hưng Yên
('CNTTHY',  N'Công nghệ thông tin',                   'CNTT2'),
('QTKDHY',  N'Quản trị kinh doanh',                   'QTKD2'),
-- Bắc Ninh
('CNTTBN',  N'Công nghệ thông tin',                   'CNTT3'),
('QTKDBN',  N'Quản trị kinh doanh',                   'QTKD3'),
-- Tp. HCM
('CNTTHCM', N'Công nghệ thông tin',                   'CNTT4'),
('QTKDHCM', N'Quản trị kinh doanh',                   'QTKD4'),
-- Bình Dương
('CNTTBD',  N'Công nghệ thông tin',                   'CNTT5'),
-- Ninh Bình
('CNTTNB',  N'Công nghệ thông tin',                   'CNTT6');

--4. Insert KhoaTuyen & HeDaoTao 
INSERT INTO KhoaTuyen (MaKhoaHoc, NamVaoHoc) VALUES
('D22', 2022), ('D23', 2023), ('D24', 2024), ('D25', 2025);

INSERT INTO HeDaoTao (MaHe, TenHe) VALUES
('CQ', N'Chính quy'),
('LK', N'Liên kết'),
('VH', N'Vừa học vừa làm');

--5. Insert LopHanhChinh 
INSERT INTO LopHanhChinh (MaLop, TenLop, MaNganh, MaKhoaHoc, MaHe) VALUES
-- Khóa D23 (SV sinh 2005) – Hà Nội
('L01', N'D23CQCNTT01-HN', 'CNTT',    'D23', 'CQ'),
('L02', N'D23CQATTT01-HN', 'ATTT',    'D23', 'CQ'),
-- Khóa D23 – Hưng Yên
('L03', N'D23CQCNTT01-HY', 'CNTTHY',  'D23', 'CQ'),
-- Khóa D23 – Bắc Ninh
('L04', N'D23CQCNTT01-BN', 'CNTTBN',  'D23', 'CQ'),
('L05', N'D23CQQTKD01-BN', 'QTKDBN',  'D23', 'CQ'),
-- Khóa D23 – Tp. HCM
('L06', N'D23CQCNTT01-HCM','CNTTHCM', 'D23', 'CQ'),
('L07', N'D23CQQTKD01-HCM','QTKDHCM', 'D23', 'CQ'),
-- Khóa D23 – Bình Dương
('L08', N'D23CQCNTT01-BD', 'CNTTBD',  'D23', 'CQ'),
-- Khóa D23 – Ninh Bình
('L09', N'D23CQCNTT01-NB', 'CNTTNB',  'D23', 'CQ'),
-- Khóa D24 (SV sinh 2006) – Hà Nội
('L10', N'D24CQCNTT01-HN', 'CNTT',    'D24', 'CQ'),
('L11', N'D24CQATTT01-HN', 'ATTT',    'D24', 'CQ'),
('L12', N'D24CQKHMT01-HN', 'KHMT',    'D24', 'CQ'),
('L13', N'D24CQTTNT01-HN', 'TTNT',    'D24', 'CQ'),
-- Khóa D24 – Hưng Yên
('L14', N'D24CQCNTT01-HY', 'CNTTHY',  'D24', 'CQ'),
-- Khóa D24 – Tp. HCM
('L15', N'D24CQCNTT01-HCM','CNTTHCM', 'D24', 'CQ'),
-- Khóa D24 – Ninh Bình
('L16', N'D24CQCNTT01-NB', 'CNTTNB',  'D24', 'CQ');

--7. Insert MonHoc
INSERT INTO MonHoc (MaMon, TenMon, SoTinChi) VALUES
('MH01', N'Lập trình C',                        3),
('MH02', N'Cơ sở dữ liệu',                      3),
('MH03', N'Cấu trúc dữ liệu & giải thuật',      3),
('MH04', N'Mạng máy tính',                       3),
('MH05', N'Hệ điều hành',                        3),
('MH06', N'Trí tuệ nhân tạo cơ bản',            3),
('MH07', N'An toàn thông tin',                   3),
('MH08', N'Vi xử lý và vi điều khiển',           3),
('MH09', N'Kinh tế vi mô',                       3),
('MH10', N'Marketing căn bản',                   3),
('MH11', N'Kế toán đại cương',                   3),
('MH12', N'Thương mại điện tử',                  3),
('MH13', N'Phân tích và trực quan dữ liệu',      3),
('MH14', N'Lập trình hướng đối tượng Java',      3),
('MH15', N'Phát triển ứng dụng Web nâng cao',    3),
('MH16', N'Dữ liệu lớn (Big Data)',              3),
('MH17', N'Internet vạn vật (IoT)',               3),
('MH18', N'Điện tử cơ bản',                      3),
('MH19', N'Xử lý ảnh số',                        3),
('MH20', N'Quản trị dự án phần mềm',             3);

--6. Insert SinhVien
--] Mã SV theo chuẩn PTIT: [B/C][YY][MãNgành][STT]
--   B = Bắc (HN/HY/BN/NB), C = Nam (HCM/BD)
--   23 = khóa D23 (sinh 2005), 24 = khóa D24 (sinh 2006)
--   DCCN = CNTT, DCAT = ATTT, DCKH = KHMT, DCTT = TTNT, DCQT = QTKD
INSERT INTO SinhVien
  (MaSV, HoTen, NgaySinh, GioiTinh, Email, DienThoai, DiaChi, MaLop, MaHe)
VALUES
-- Lớp L01 – D23 CNTT Hà Nội → B23DCCN + STT
('B23DCCN001', N'Nguyễn Văn An',   '2005-03-12', N'Nam',
  'an.nv.b23dccn001@stu.ptit.edu.vn', '0912345601',
  N'Số 15 Phố Huế, Phường Nguyễn Du, Quận Hai Bà Trưng, Hà Nội', 'L01', 'CQ'),
('B23DCCN002', N'Trần Thị Bình',   '2005-07-22', N'Nữ',
  'binh.tt.b23dccn002@stu.ptit.edu.vn', '0978654321',
  N'Số 8 Đường Láng, Phường Láng Thượng, Quận Đống Đa, Hà Nội', 'L01', 'CQ'),
('B23DCCN003', N'Lê Quang Cường',  '2005-11-05', N'Nam',
  'cuong.lq.b23dccn003@stu.ptit.edu.vn', '0356781234',
  N'Số 42 Đường Giải Phóng, Phường Đồng Tâm, Quận Hai Bà Trưng, Hà Nội', 'L01', 'CQ'),

-- Lớp L02 – D23 ATTT Hà Nội → B23DCAT + STT
('B23DCAT001', N'Phạm Thị Dung',   '2005-04-18', N'Nữ',
  'dung.pt.b23dcat001@stu.ptit.edu.vn', '0867123456',
  N'Số 3 Ngõ 12 Phố Khâm Thiên, Phường Khâm Thiên, Quận Đống Đa, Hà Nội', 'L02', 'CQ'),
('B23DCAT002', N'Hoàng Văn Em',    '2005-09-30', N'Nam',
  'em.hv.b23dcat002@stu.ptit.edu.vn', '0909876543',
  N'Số 77 Phố Bạch Mai, Phường Bạch Mai, Quận Hai Bà Trưng, Hà Nội', 'L02', 'CQ'),

-- Lớp L03 – D23 CNTT Hưng Yên → B23DCCN + STT (dải riêng mỗi lớp)
('B23DCCN004', N'Nguyễn Thị Hà',   '2005-02-14', N'Nữ',
  'ha.nt.b23dccn004@stu.ptit.edu.vn', '0346789012',
  N'Số 20 Phố Trần Hưng Đạo, Phường Quang Trung, Thành phố Hưng Yên, Tỉnh Hưng Yên', 'L03', 'CQ'),
('B23DCCN005', N'Vũ Minh Hùng',    '2005-06-25', N'Nam',
  'hung.vm.b23dccn005@stu.ptit.edu.vn', '0789012345',
  N'Số 5 Đường Phù Cừ, Phường Hiến Nam, Thành phố Hưng Yên, Tỉnh Hưng Yên', 'L03', 'CQ'),

-- Lớp L04 – D23 CNTT Bắc Ninh → B23DCCN + STT
('B23DCCN006', N'Đỗ Thị Kim',      '2005-08-09', N'Nữ',
  'kim.dt.b23dccn006@stu.ptit.edu.vn', '0912008765',
  N'Số 33 Phố Lý Thái Tổ, Phường Suối Hoa, Thành phố Bắc Ninh, Tỉnh Bắc Ninh', 'L04', 'CQ'),
('B23DCCN007', N'Bùi Văn Lâm',     '2005-12-01', N'Nam',
  'lam.bv.b23dccn007@stu.ptit.edu.vn', '0378451236',
  N'Số 9 Đường Nguyễn Gia Thiều, Phường Vũ Ninh, Thành phố Bắc Ninh, Tỉnh Bắc Ninh', 'L04', 'CQ'),

-- Lớp L05 – D23 QTKD Bắc Ninh → B23DCQT + STT
('B23DCQT001', N'Trịnh Thị Mai',   '2005-05-20', N'Nữ',
  'mai.tt.b23dcqt001@stu.ptit.edu.vn', '0857321654',
  N'Số 17 Phố Hàn Thuyên, Phường Ninh Xá, Thành phố Bắc Ninh, Tỉnh Bắc Ninh', 'L05', 'CQ'),

-- Lớp L06 – D23 CNTT Tp. HCM → C23DCCN + STT
('C23DCCN001', N'Đinh Văn Nam',    '2005-01-17', N'Nam',
  'nam.dv.c23dccn001@stu.ptit.edu.vn', '0938765432',
  N'Số 48 Đường Đinh Tiên Hoàng, Phường Đa Kao, Quận 1, Thành phố Hồ Chí Minh', 'L06', 'CQ'),
('C23DCCN002', N'Lý Thị Oanh',     '2005-10-03', N'Nữ',
  'oanh.lt.c23dccn002@stu.ptit.edu.vn', '0765432109',
  N'Số 12 Đường Nguyễn Thị Minh Khai, Phường Bến Thành, Quận 1, Thành phố Hồ Chí Minh', 'L06', 'CQ'),

-- Lớp L07 – D23 QTKD Tp. HCM → C23DCQT + STT
('C23DCQT001', N'Ngô Văn Phúc',    '2005-03-28', N'Nam',
  'phuc.nv.c23dcqt001@stu.ptit.edu.vn', '0899001122',
  N'Số 6 Đường Lê Văn Sỹ, Phường 13, Quận 3, Thành phố Hồ Chí Minh', 'L07', 'CQ'),

-- Lớp L08 – D23 CNTT Bình Dương → C23DCCN + STT
('C23DCCN003', N'Phan Thị Quỳnh',  '2005-07-11', N'Nữ',
  'quynh.pt.c23dccn003@stu.ptit.edu.vn', '0705678901',
  N'Số 22 Đường Cách Mạng Tháng Tám, Phường Phú Cường, Thành phố Thủ Dầu Một, Tỉnh Bình Dương', 'L08', 'CQ'),
('C23DCCN004', N'Cao Văn Sơn',     '2005-11-19', N'Nam',
  'son.cv.c23dccn004@stu.ptit.edu.vn', '0812345987',
  N'Số 10 Đường Trần Văn Ơn, Phường Hiệp Thành, Thành phố Thủ Dầu Một, Tỉnh Bình Dương', 'L08', 'CQ'),

-- Lớp L09 – D23 CNTT Ninh Bình → B23DCCN + STT
('B23DCCN008', N'Lê Thị Thảo',     '2005-04-07', N'Nữ',
  'thao.lt.b23dccn008@stu.ptit.edu.vn', '0965432187',
  N'Số 5 Phường Nam Thành, Thành phố Ninh Bình, Tỉnh Ninh Bình', 'L09', 'CQ'),
('B23DCCN009', N'Nguyễn Văn Tuấn', '2005-08-14', N'Nam',
  'tuan.nv.b23dccn009@stu.ptit.edu.vn', '0356012345',
  N'Số 30 Phường Thanh Bình, Thành phố Ninh Bình, Tỉnh Ninh Bình', 'L09', 'CQ'),

-- Lớp L10 – D24 CNTT Hà Nội → B24DCCN + STT
('B24DCCN001', N'Trần Minh Uy',    '2006-02-22', N'Nam',
  'uy.tm.b24dccn001@stu.ptit.edu.vn', '0918234567',
  N'Số 55 Phố Kim Mã, Phường Kim Mã, Quận Ba Đình, Hà Nội', 'L10', 'CQ'),
('B24DCCN002', N'Phạm Thị Vân',    '2006-06-30', N'Nữ',
  'van.pt.b24dccn002@stu.ptit.edu.vn', '0345671890',
  N'Số 18 Phố Đội Cấn, Phường Đội Cấn, Quận Ba Đình, Hà Nội', 'L10', 'CQ'),

-- Lớp L11 – D24 ATTT Hà Nội → B24DCAT + STT
('B24DCAT001', N'Đặng Văn Xuân',   '2006-09-05', N'Nam',
  'xuan.dv.b24dcat001@stu.ptit.edu.vn', '0789345612',
  N'Số 7 Ngõ 30 Phố Tây Sơn, Phường Quang Trung, Quận Đống Đa, Hà Nội', 'L11', 'CQ'),

-- Lớp L12 – D24 KHMT Hà Nội → B24DCKH + STT
('B24DCKH001', N'Hoàng Thị Yến',   '2006-01-15', N'Nữ',
  'yen.ht.b24dckh001@stu.ptit.edu.vn', '0971234560',
  N'Số 99 Phố Trần Duy Hưng, Phường Trung Hoà, Quận Cầu Giấy, Hà Nội', 'L12', 'CQ'),

-- Lớp L13 – D24 TTNT Hà Nội → B24DCTT + STT
('B24DCTT001', N'Bùi Trung Hiếu',  '2006-05-08', N'Nam',
  'hieu.bt.b24dctt001@stu.ptit.edu.vn', '0853456789',
  N'Số 14 Phố Cầu Giấy, Phường Dịch Vọng, Quận Cầu Giấy, Hà Nội', 'L13', 'CQ'),

-- Lớp L14 – D24 CNTT Hưng Yên → B24DCCN + STT
('B24DCCN003', N'Nguyễn Thị Hoa',  '2006-11-27', N'Nữ',
  'hoa.nt.b24dccn003@stu.ptit.edu.vn', '0399870123',
  N'Số 16 Phố Ngô Quyền, Phường Hồng Châu, Thành phố Hưng Yên, Tỉnh Hưng Yên', 'L14', 'CQ'),

-- Lớp L15 – D24 CNTT Tp. HCM → C24DCCN + STT
('C24DCCN001', N'Trần Quốc Khánh', '2006-03-19', N'Nam',
  'khanh.tq.c24dccn001@stu.ptit.edu.vn', '0706543210',
  N'Số 88 Đường Võ Thị Sáu, Phường Võ Thị Sáu, Quận 3, Thành phố Hồ Chí Minh', 'L15', 'CQ');

--8. Insert HocKy 
INSERT INTO HocKy (MaHocKy, NamHoc, KySo) VALUES
('HK1',  2023, 1), ('HK2',  2023, 2),
('HK3',  2024, 1), ('HK4',  2024, 2),
('HK5',  2025, 1), ('HK6',  2025, 2),
('HK7',  2026, 1), ('HK8',  2026, 2),
('HK9',  2027, 1), ('HK10', 2027, 2);

--9. Insert GiangVien 
INSERT INTO GiangVien (MaGV, HoTen, Email, DienThoai, MaNganh) VALUES
('GV01', N'Nguyễn Văn Bình',   'gv01@ptit.edu.vn', '0912001001', 'CNTT'),
('GV02', N'Trần Minh Đức',     'gv02@ptit.edu.vn', '0934002002', 'CNTT'),
('GV03', N'Lê Văn Hải',        'gv03@ptit.edu.vn', '0978003003', 'ATTT'),
('GV04', N'Phạm Thị Sơn',      'gv04@ptit.edu.vn', '0356004004', 'KTDT'),
('GV05', N'Nguyễn Thị Tuấn',   'gv05@ptit.edu.vn', '0867005005', 'KHMT'),
('GV06', N'Trần Văn Long',     'gv06@ptit.edu.vn', '0909006006', 'CNTTHY'),
('GV07', N'Lê Thị Nam',        'gv07@ptit.edu.vn', '0346007007', 'ATTT'),
('GV08', N'Phạm Văn Bắc',      'gv08@ptit.edu.vn', '0789008008', 'CNTTHY'),
('GV09', N'Nguyễn Văn Trung',  'gv09@ptit.edu.vn', '0912009009', 'ATTT'),
('GV10', N'Trần Thị Thành',    'gv10@ptit.edu.vn', '0378010010', 'CNTTBN'),
('GV11', N'Lê Văn Khánh',      'gv11@ptit.edu.vn', '0857011011', 'CNTTBN'),
('GV12', N'Phạm Thị Hòa',      'gv12@ptit.edu.vn', '0938012012', 'QTKDBN'),
('GV13', N'Nguyễn Văn Phong',  'gv13@ptit.edu.vn', '0765013013', 'QTKDBN'),
('GV14', N'Trần Văn Dũng',     'gv14@ptit.edu.vn', '0899014014', 'CNTTBN'),
('GV15', N'Lê Thị Tùng',       'gv15@ptit.edu.vn', '0705015015', 'CNTTHCM'),
('GV16', N'Phạm Văn Quang',    'gv16@ptit.edu.vn', '0812016016', 'CNTTHCM'),
('GV17', N'Nguyễn Thị Lâm',    'gv17@ptit.edu.vn', '0965017017', 'QTKDHCM'),
('GV18', N'Trần Văn Hùng',     'gv18@ptit.edu.vn', '0918018018', 'QTKDHCM'),
('GV19', N'Lê Văn Phú',        'gv19@ptit.edu.vn', '0345019019', 'CNTTHCM'),
('GV20', N'Phạm Thị Cường',    'gv20@ptit.edu.vn', '0789020020', 'CNTTHCM'),
('GV21', N'Đinh Văn Hoàng',    'gv21@ptit.edu.vn', '0912021021', 'CNTTBD'),
('GV22', N'Lê Thị Lan',        'gv22@ptit.edu.vn', '0934022022', 'CNTTBD'),
('GV23', N'Bùi Văn Toán',      'gv23@ptit.edu.vn', '0978023023', 'CNTTNB'),
('GV24', N'Vũ Thị Yến',        'gv24@ptit.edu.vn', '0356024024', 'CNTTNB');

--10. Insert PhongHoc
INSERT INTO PhongHoc (MaPhong, TenPhong, SucChua, MaCoSo) VALUES
('P01', N'Phòng A101', 60, 'CSHN'),
('P02', N'Phòng A102', 60, 'CSHN'),
('P03', N'Phòng A103', 55, 'CSHN'),
('P04', N'Phòng A104', 55, 'CSHN'),
('P05', N'Phòng Lab HN-01', 40, 'CSHN'),
('P06', N'Phòng B101', 50, 'CSHY'),
('P07', N'Phòng B102', 50, 'CSHY'),
('P08', N'Phòng Lab HY-01', 35, 'CSHY'),
('P09', N'Phòng C101', 60, 'CSBN'),
('P10', N'Phòng C102', 60, 'CSBN'),
('P11', N'Phòng Lab BN-01', 40, 'CSBN'),
('P12', N'Hội trường Bắc Ninh', 100, 'CSBN'),
('P13', N'Phòng D101', 60, 'CSTPHCM'),
('P14', N'Phòng D102', 55, 'CSTPHCM'),
('P15', N'Phòng Lab HCM-01', 40, 'CSTPHCM'),
('P16', N'Hội trường Thành phố HCM', 120, 'CSTPHCM'),
('P17', N'Phòng E101', 50, 'CSBD'),
('P18', N'Phòng Lab BD-01', 35, 'CSBD'),
('P19', N'Phòng F101', 50, 'CSNB'),
('P20', N'Phòng Lab NB-01', 35, 'CSNB');

--11. Insert LopHocPhan 
INSERT INTO LopHocPhan (MaLHP, MaMon, MaGV, MaHocKy, MaPhong, SiSoToiDa) VALUES
('LHP01','MH01','GV01','HK1','P01',60),
('LHP02','MH02','GV02','HK1','P02',60),
('LHP03','MH07','GV03','HK1','P03',55),
('LHP04','MH04','GV04','HK1','P04',55),
('LHP05','MH05','GV05','HK1','P05',40),
('LHP06','MH01','GV06','HK1','P06',50),
('LHP07','MH07','GV07','HK1','P06',50),
('LHP08','MH02','GV08','HK2','P07',50),
('LHP09','MH09','GV09','HK2','P07',40),
('LHP10','MH10','GV10','HK2','P09',60),
('LHP11','MH11','GV11','HK2','P10',60),
('LHP12','MH12','GV12','HK3','P11',40),
('LHP13','MH13','GV13','HK3','P09',60),
('LHP14','MH14','GV14','HK3','P10',60),
('LHP15','MH15','GV15','HK3','P13',60),
('LHP16','MH16','GV16','HK4','P14',55),
('LHP17','MH17','GV17','HK4','P13',60),
('LHP18','MH18','GV18','HK4','P14',55),
('LHP19','MH19','GV19','HK5','P15',40),
('LHP20','MH20','GV20','HK5','P15',40),
('LHP21','MH01','GV21','HK1','P17',50),
('LHP22','MH02','GV22','HK1','P17',50),
('LHP23','MH01','GV23','HK1','P19',50),
('LHP24','MH02','GV24','HK1','P19',50);

-- ThoiKhoaBieu 
INSERT INTO ThoiKhoaBieu (MaLHP, Thu, TietBatDau, SoTiet) VALUES
('LHP01',2,1,3),('LHP02',3,4,3),('LHP03',4,1,3),
('LHP04',5,4,3),('LHP05',6,1,3),('LHP06',2,4,3),
('LHP07',3,1,3),('LHP08',4,4,3),('LHP09',5,1,3),
('LHP10',6,4,3),('LHP11',2,1,3),('LHP12',3,4,3),
('LHP13',4,1,3),('LHP14',5,4,3),('LHP15',6,1,3),
('LHP16',2,4,3),('LHP17',3,1,3),('LHP18',4,4,3),
('LHP19',5,1,3),('LHP20',6,4,3),
('LHP21',2,1,3),('LHP22',3,4,3),
('LHP23',4,1,3),('LHP24',5,4,3);

-- DangKy
INSERT INTO DangKy (MaSV, MaLHP, DiemQT, DiemThi) VALUES
('B23DCCN001','LHP01',7.5,8.0), ('B23DCCN001','LHP02',6.5,7.0),
('B23DCCN002','LHP01',8.0,8.5), ('B23DCCN002','LHP02',7.0,7.5),
('B23DCCN003','LHP01',6.0,6.5), ('B23DCCN003','LHP02',8.5,9.0),
('B23DCAT001','LHP03',7.0,7.5), ('B23DCAT002','LHP03',8.0,8.0),
('B23DCCN004','LHP06',7.5,8.0), ('B23DCCN005','LHP06',6.5,7.0),
('B23DCCN006','LHP10',8.0,8.5), ('B23DCCN007','LHP10',7.0,7.5),
('B23DCQT001','LHP13',6.5,7.0), ('C23DCCN001','LHP15',7.5,8.0),
('C23DCCN002','LHP15',8.5,9.0), ('C23DCQT001','LHP17',7.0,7.5),
('C23DCCN003','LHP21',8.0,8.5), ('C23DCCN004','LHP21',6.0,6.5),
('B23DCCN008','LHP23',7.5,8.0), ('B23DCCN009','LHP23',6.5,7.0),
('B24DCCN001','LHP01',8.0,8.5), ('B24DCCN002','LHP01',7.5,7.0),
('B24DCAT001','LHP03',6.5,7.5), ('B24DCKH001','LHP05',8.5,9.0),
('B24DCTT001','LHP05',7.0,7.5), ('B24DCCN003','LHP08',6.5,7.0),
('C24DCCN001','LHP15',8.0,8.5);

-- HocPhi
INSERT INTO HocPhi (MaSV, MaHocKy, SoTien, TrangThai) VALUES
('B23DCCN001','HK1',5500000,N'Đã đóng'),
('B23DCCN002','HK1',5500000,N'Đã đóng'),
('B23DCCN003','HK1',5500000,N'Chưa đóng'),
('B23DCAT001','HK1',5500000,N'Đã đóng'),
('B23DCAT002','HK1',5500000,N'Chưa đóng'),
('B23DCCN004','HK1',5200000,N'Đã đóng'),
('B23DCCN005','HK1',5200000,N'Đã đóng'),
('B23DCCN006','HK1',5200000,N'Chưa đóng'),
('B23DCCN007','HK1',5200000,N'Đã đóng'),
('B23DCQT001','HK1',5200000,N'Đã đóng'),
('C23DCCN001','HK1',5300000,N'Đã đóng'),
('C23DCCN002','HK1',5300000,N'Chưa đóng'),
('C23DCQT001','HK1',5300000,N'Đã đóng'),
('C23DCCN003','HK1',5200000,N'Đã đóng'),
('C23DCCN004','HK1',5200000,N'Chưa đóng'),
('B23DCCN008','HK1',5000000,N'Đã đóng'),
('B23DCCN009','HK1',5000000,N'Đã đóng'),
('B24DCCN001','HK1',5500000,N'Đã đóng'),
('B24DCCN002','HK1',5500000,N'Chưa đóng'),
('B24DCAT001','HK1',5500000,N'Đã đóng'),
('B24DCKH001','HK1',5500000,N'Đã đóng'),
('B24DCTT001','HK1',5500000,N'Chưa đóng'),
('B24DCCN003','HK2',5200000,N'Đã đóng'),
('C24DCCN001','HK1',5300000,N'Đã đóng');

-- KetQuaHocTap
-- GPA và XepLoai là thuộc tính dẫn xuất → không insert vào bảng
-- Chỉ insert MaSV + MaHocKy để đánh dấu sinh viên thuộc học kỳ kết quả nào
-- Muốn xem GPA/XepLoai thì dùng VIEW tính từ bảng DangKy
INSERT INTO KetQuaHocTap (MaSV, MaHocKy) VALUES
('B23DCCN001','HK1'), ('B23DCCN002','HK1'),
('B23DCCN003','HK1'), ('B23DCAT001','HK1'),
('B23DCAT002','HK1'), ('B23DCCN004','HK1'),
('B23DCCN005','HK1'), ('B23DCCN006','HK1'),
('B23DCCN007','HK1'), ('B23DCQT001','HK1'),
('C23DCCN001','HK1'), ('C23DCCN002','HK1'),
('C23DCQT001','HK1'), ('C23DCCN003','HK1'),
('C23DCCN004','HK1'), ('B23DCCN008','HK1'),
('B23DCCN009','HK1'), ('B24DCCN001','HK1'),
('B24DCCN002','HK1'), ('B24DCAT001','HK1'),
('B24DCKH001','HK1'), ('B24DCTT001','HK1'),
('B24DCCN003','HK2'), ('C24DCCN001','HK1');


