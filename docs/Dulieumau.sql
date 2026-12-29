-- ====================================================================
-- Data Only Script: StudyMateAI
-- Chạy trực tiếp trên database và các bảng đã tạo sẵn
-- ====================================================================

USE StudyMateAI;
GO

-- Data for Roles (2 rows)
SET IDENTITY_INSERT Roles ON;
GO
INSERT INTO Roles (RoleId, RoleName) VALUES (1, N'Admin');
INSERT INTO Roles (RoleId, RoleName) VALUES (2, N'User');

SET IDENTITY_INSERT Roles OFF;
GO

-- Data for Plans (2 rows)
SET IDENTITY_INSERT Plans ON;
GO
INSERT INTO Plans (PlanId, PlanName, Price, DurationDays, MaxDocuments, DailyQuestions, DailyQuizzes, MonthlyVideos) VALUES (1, N'Free', 0, 365, 5, 10, 2, 1);
INSERT INTO Plans (PlanId, PlanName, Price, DurationDays, MaxDocuments, DailyQuestions, DailyQuizzes, MonthlyVideos) VALUES (2, N'Pro', 199000, 30, 100, 200, 30, 20);

SET IDENTITY_INSERT Plans OFF;
GO

-- Data for Users (122 rows)
SET IDENTITY_INSERT Users ON;
GO
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (1, 1, N'Trần Minh Khôi', N'khoi.ops@example.com', N'Active', 1, '2026-03-01');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (2, 1, N'Lê Ngọc Hân', N'han.ops@example.com', N'Active', 1, '2026-03-02');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (3, 2, N'Nguyễn Bảo An', N'baoan@example.com', N'Active', 1, '2026-04-02');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (4, 2, N'Lý Quang Vinh', N'qvinh@example.com', N'Active', 1, '2026-04-05');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (5, 2, N'Trần Thảo Vy', N'vy.tran@example.com', N'Active', 1, '2026-04-09');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (6, 2, N'Đỗ Đức Minh', N'ducminh@example.com', N'Active', 1, '2026-04-11');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (7, 2, N'Hồ Mai Chi', N'chi.ho@example.com', N'Active', 1, '2026-04-17');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (8, 2, N'Phan Anh Tú', N'tuphan@example.com', N'Active', 1, '2026-04-19');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (9, 2, N'Bùi Thanh Hà', N'hathanh@example.com', N'Active', 1, '2026-04-22');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (10, 2, N'Vũ Gia Huy', N'huyvu@example.com', N'Active', 1, '2026-04-27');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (11, 2, N'Dương Kiều Oanh', N'oanh.dk@example.com', N'Active', 1, '2026-05-01');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (12, 2, N'Tạ Hải Đăng', N'dang.ta@example.com', N'Active', 1, '2026-05-03');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (13, 2, N'Đặng Ngọc Trâm', N'tram.dang@example.com', N'Active', 1, '2026-05-07');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (14, 2, N'Phạm Hữu Nghĩa', N'nghia.pham@example.com', N'Active', 1, '2026-05-08');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (15, 2, N'Lưu Diệu Linh', N'dieulinh@example.com', N'Active', 1, '2026-05-11');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (16, 2, N'Võ Văn Khang', N'khangvo@example.com', N'Active', 1, '2026-05-15');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (17, 2, N'Mai Khánh Ly', N'lymai@example.com', N'Active', 1, '2026-05-18');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (18, 2, N'Cao Tuấn Kiệt', N'kietcao@example.com', N'Active', 1, '2026-05-24');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (19, 2, N'Ngô Phương Lan', N'pl.ngo@example.com', N'Active', 1, '2026-05-26');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (20, 2, N'Trương Quốc Bảo', N'quocbao@example.com', N'Active', 1, '2026-05-29');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (21, 2, N'Trịnh Thiên Kim', N'kimtrinh@example.com', N'Active', 1, '2026-06-01');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (22, 2, N'Lâm Nhật Nam', N'nam.lam@example.com', N'Active', 1, '2026-06-02');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (23, 2, N'Lê Thùy Dương', N'duongle@example.com', N'Active', 1, '2026-06-04');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (24, 2, N'Nguyễn Hoàng Long', N'hoanglong@example.com', N'Active', 1, '2026-06-07');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (25, 2, N'Hà Minh Châu', N'chauha@example.com', N'Active', 1, '2026-06-10');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (26, 2, N'Đinh Thanh Tâm', N'tam.dinh@example.com', N'Active', 1, '2026-06-13');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (27, 2, N'Vũ Yến Nhi', N'nhi.vu@example.com', N'Active', 1, '2026-06-15');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (28, 2, N'Lê Trung Hiếu', N'hieu.lt@example.com', N'Active', 1, '2026-06-17');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (29, 2, N'Nguyễn Khả Hân', N'khahan@example.com', N'Active', 1, '2026-06-20');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (30, 2, N'Trần Công Thành', N'thanh.tc@example.com', N'Active', 1, '2026-06-22');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (31, 2, N'Đoàn Quỳnh Anh', N'quynhanh@example.com', N'Active', 1, '2026-06-23');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (32, 2, N'Hoàng Đình Tùng', N'tung.hoang@example.com', N'Active', 1, '2026-06-25');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (33, 2, N'Nguyễn Hoài Phương', N'phuongnh@example.com', N'Active', 1, '2026-06-27');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (34, 2, N'Lê Vĩnh Phát', N'phat.le@example.com', N'Active', 1, '2026-06-30');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (35, 2, N'Võ Tú Uyên', N'uyenvo@example.com', N'Active', 1, '2026-07-01');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (36, 2, N'Phạm Trọng Nhân', N'nhanpt@example.com', N'Active', 1, '2026-07-02');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (37, 2, N'Tô Ánh Tuyết', N'tuyet.to@example.com', N'Active', 1, '2026-07-04');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (38, 2, N'Bùi Thái Sơn', N'son.bui@example.com', N'Active', 1, '2026-07-07');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (39, 2, N'Trần Mỹ Duyên', N'duyen.my@example.com', N'Active', 1, '2026-07-09');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (40, 2, N'Hồ Tấn Lộc', N'loc.ho@example.com', N'Active', 1, '2026-07-10');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (41, 2, N'Quách Hồng Ngọc', N'ngoc.quach@example.com', N'Active', 1, '2026-07-12');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (42, 2, N'Đào Minh Trí', N'tri.dao@example.com', N'Active', 1, '2026-07-14');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (43, 2, N'Huỳnh Thanh Trúc', N'truc.ht@example.com', N'Active', 1, '2026-07-18');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (44, 2, N'Nguyễn Đình Phúc', N'phucnd@example.com', N'Active', 1, '2026-07-20');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (45, 2, N'Lương Bích Ngân', N'ngan.luong@example.com', N'Active', 1, '2026-07-21');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (46, 2, N'Trần Anh Khoa', N'akhoa@example.com', N'Active', 1, '2026-07-23');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (47, 2, N'Hứa Ngọc Diệp', N'diephua@example.com', N'Active', 1, '2026-07-26');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (48, 2, N'Nguyễn Hoài Ân', N'hoai.an@example.com', N'Active', 1, '2026-07-27');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (49, 2, N'Dương Hạnh Nguyên', N'nguyendh@example.com', N'Active', 1, '2026-07-29');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (50, 2, N'Lý Thế Anh', N'anh.ly@example.com', N'Active', 1, '2026-07-31');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (51, 2, N'Phan Gia Linh', N'linh.phan@example.com', N'Active', 1, '2026-08-02');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (52, 2, N'Võ Minh Tài', N'taivm@example.com', N'Active', 1, '2026-08-03');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (53, 2, N'Đỗ Thu Hương', N'huongdo@example.com', N'Active', 1, '2026-08-05');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (54, 2, N'Trịnh Hải Triều', N'trieu.trinh@example.com', N'Active', 1, '2026-08-07');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (55, 2, N'Trần Lệ Quyên', N'quyentl@example.com', N'Active', 1, '2026-08-09');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (56, 2, N'Đặng Xuân Bắc', N'bac.dx@example.com', N'Active', 1, '2026-08-10');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (57, 2, N'Nguyễn Thục Đoan', N'doan.nt@example.com', N'Active', 1, '2026-08-11');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (58, 2, N'Kim Quốc Hưng', N'hung.kim@example.com', N'Active', 1, '2026-08-12');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (59, 2, N'Bùi Hải Yến', N'yen.bui@example.com', N'Active', 1, '2026-08-13');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (60, 2, N'Vương Duy Khánh', N'khanhvuong@example.com', N'Active', 1, '2026-08-16');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (61, 2, N'Lê Bảo Ngọc', N'baongoc.le@example.com', N'Active', 1, '2026-08-17');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (62, 2, N'Hà Viết Đức', N'duc.ha@example.com', N'Active', 1, '2026-08-18');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (63, 2, N'Mai Đan Thanh', N'thanh.md@example.com', N'Active', 1, '2026-08-19');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (64, 2, N'Nguyễn Tiến Đạt', N'dat.nt@example.com', N'Active', 1, '2026-08-21');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (65, 2, N'Phùng Vân Anh', N'vananh.p@example.com', N'Active', 1, '2026-08-22');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (66, 2, N'Lê Chí Công', N'conglc@example.com', N'Active', 1, '2026-08-24');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (67, 2, N'Ngô Nhật Hạ', N'ha.nhat@example.com', N'Active', 1, '2026-08-25');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (68, 2, N'Vũ Thiên Phú', N'phuvt@example.com', N'Active', 1, '2026-08-26');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (69, 2, N'Phạm Thu Hiền', N'hien.pt@example.com', N'Active', 1, '2026-08-28');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (70, 2, N'Lâm Chấn Vũ', N'vu.lam@example.com', N'Active', 1, '2026-08-30');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (71, 2, N'Tăng Kim Thư', N'thu.tang@example.com', N'Active', 1, '2026-09-01');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (72, 2, N'Đỗ Mạnh Cường', N'cuong.dm@example.com', N'Active', 1, '2026-09-02');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (73, 2, N'Trần Như Ý', N'nhuy.tran@example.com', N'Active', 1, '2026-09-03');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (74, 2, N'Lê Huy Hoàng', N'hoanglh@example.com', N'Active', 1, '2026-09-04');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (75, 2, N'Phan Trúc Quỳnh', N'quynh.pt@example.com', N'Active', 1, '2026-09-05');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (76, 2, N'Trương Đức Tuấn', N'tuant.ex@example.com', N'Active', 1, '2026-09-06');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (77, 2, N'Nguyễn Tường Vi', N'vi.tuong@example.com', N'Active', 1, '2026-09-07');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (78, 2, N'Bạch Thanh Bình', N'binh.bach@example.com', N'Active', 1, '2026-09-08');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (79, 2, N'Lý Gia Hân', N'han.gia@example.com', N'Active', 1, '2026-09-09');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (80, 2, N'Hồ Việt Dũng', N'dung.hv@example.com', N'Active', 1, '2026-09-10');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (81, 2, N'Nguyễn Minh Thư', N'minhthu@example.com', N'Active', 1, '2026-09-12');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (82, 2, N'Đặng Tấn Sang', N'sang.dang@example.com', N'Active', 1, '2026-09-13');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (83, 2, N'Lê Hà My', N'my.le@example.com', N'Active', 1, '2026-09-14');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (84, 2, N'Phạm Duy Tân', N'tan.pham@example.com', N'Active', 1, '2026-09-15');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (85, 2, N'Dương Phương Thảo', N'thao.dp@example.com', N'Active', 1, '2026-09-17');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (86, 2, N'Trần Huy Cường', N'huycuong@example.com', N'Active', 1, '2026-09-19');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (87, 2, N'Vũ Thanh Mai', N'mai.vu@example.com', N'Active', 1, '2026-09-21');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (88, 2, N'Bùi Quốc Việt', N'viet.bui@example.com', N'Active', 1, '2026-09-22');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (89, 2, N'Phạm Hồng Nhung', N'nhung.ph@example.com', N'Active', 1, '2026-09-23');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (90, 2, N'Lâm Trường Giang', N'gianglt@example.com', N'Active', 1, '2026-09-25');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (91, 2, N'Nguyễn Khánh Vân', N'van.nk@example.com', N'Active', 1, '2026-09-26');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (92, 2, N'Tạ Duy Mạnh', N'manh.ta@example.com', N'Active', 1, '2026-09-27');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (93, 2, N'Ngô Bảo Châu', N'chau.nb@example.com', N'Active', 1, '2026-09-28');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (94, 2, N'Lê Hải Phong', N'phonglh@example.com', N'Active', 1, '2026-09-30');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (95, 2, N'Tô Minh Tâm', N'tam.to@example.com', N'Active', 1, '2026-10-02');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (96, 2, N'Võ Thành Đạt', N'dat.vt@example.com', N'Active', 1, '2026-10-03');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (97, 2, N'Đinh Cẩm Tú', N'tu.dinh@example.com', N'Active', 1, '2026-10-05');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (98, 2, N'Lương Anh Duy', N'duy.luong@example.com', N'Active', 1, '2026-10-07');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (99, 2, N'Hà Nhã Phương', N'nhaphuong@example.com', N'Active', 1, '2026-10-09');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (100, 2, N'Trần Quốc Khánh', N'khanh.tq@example.com', N'Active', 1, '2026-10-10');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (101, 2, N'Đào Vân Trang', N'trang.dao@example.com', N'Active', 1, '2026-10-12');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (102, 2, N'Nguyễn Thành Công', N'cong.nt@example.com', N'Active', 1, '2026-10-14');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (103, 2, N'Tạ Hải Anh', N'anh.th@example.com', N'Active', 1, '2026-10-16');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (104, 2, N'Phan Đăng Khoa', N'khoa.pd@example.com', N'Active', 1, '2026-10-18');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (105, 2, N'Đỗ Thanh Huyền', N'huyen.dt@example.com', N'Active', 1, '2026-10-20');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (106, 2, N'Lý Công Danh', N'danh.ly@example.com', N'Active', 1, '2026-10-21');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (107, 2, N'Đặng Thúy Nga', N'nga.dang@example.com', N'Active', 1, '2026-10-23');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (108, 2, N'Trương Hữu Tín', N'tin.th@example.com', N'Active', 1, '2026-10-26');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (109, 2, N'Bùi Ngọc Ánh', N'anh.bn@example.com', N'Active', 1, '2026-10-28');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (110, 2, N'Nguyễn Trí Dũng', N'tridung@example.com', N'Active', 1, '2026-10-31');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (111, 2, N'Phạm Cát Tường', N'tuong.pc@example.com', N'Active', 1, '2026-11-02');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (112, 2, N'Võ Nhật Quang', N'quang.vn@example.com', N'Active', 1, '2026-11-05');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (113, 2, N'Lê Minh Nguyệt', N'nguyet.lm@example.com', N'Active', 1, '2026-11-08');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (114, 2, N'Hồ Gia Bảo', N'bao.hg@example.com', N'Active', 1, '2026-11-11');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (115, 2, N'Dương Ngọc Hạ', N'ha.dn@example.com', N'Active', 1, '2026-11-14');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (116, 2, N'Đào Hữu Hải', N'hai.dao@example.com', N'Active', 1, '2026-11-17');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (117, 2, N'Ngô Khánh An', N'an.nk@example.com', N'Active', 1, '2026-11-20');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (118, 2, N'Mai Trung Kiên', N'kien.mt@example.com', N'Active', 1, '2026-11-25');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (119, 2, N'Vũ Thùy Tiên', N'tien.vt@example.com', N'Active', 1, '2026-12-01');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (120, 2, N'Trần Thiện Nhân', N'thiennhan@example.com', N'Active', 1, '2026-12-05');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (121, 2, N'Nguyễn Quỳnh Như', N'nhu.nq@example.com', N'Active', 1, '2026-12-10');
INSERT INTO Users (UserId, RoleId, FullName, Email, Status, EmailVerified, CreatedAt) VALUES (122, 2, N'Đỗ Quang Hải', N'hai.dq@example.com', N'Active', 0, '2026-12-20');

SET IDENTITY_INSERT Users OFF;
GO

-- Data for Payments (28 rows)
SET IDENTITY_INSERT Payments ON;
GO
INSERT INTO Payments (PaymentId, UserId, PlanId, Amount, TxnRef, Status, CreatedAt, PaidAt, VnpTransactionNo) VALUES (1, 3, 2, 199000, N'SM-KT81', N'Success', '2026-12-01 08:12:00', '2026-12-01 08:13:00', N'TEST4517');
INSERT INTO Payments (PaymentId, UserId, PlanId, Amount, TxnRef, Status, CreatedAt, PaidAt, VnpTransactionNo) VALUES (2, 5, 2, 199000, N'SM-PQ52', N'Success', '2026-12-03 10:14:00', '2026-12-03 10:16:00', N'TEST7512');
INSERT INTO Payments (PaymentId, UserId, PlanId, Amount, TxnRef, Status, CreatedAt, PaidAt, VnpTransactionNo) VALUES (3, 8, 2, 199000, N'SM-MH17', N'Success', '2026-12-05 04:25:00', '2026-12-05 04:26:00', N'TEST1133');
INSERT INTO Payments (PaymentId, UserId, PlanId, Amount, TxnRef, Status, CreatedAt, PaidAt, VnpTransactionNo) VALUES (4, 11, 2, 199000, N'SM-BL69', N'Success', '2026-12-07 15:23:00', '2026-12-07 15:24:00', N'TEST9918');
INSERT INTO Payments (PaymentId, UserId, PlanId, Amount, TxnRef, Status, CreatedAt, PaidAt, VnpTransactionNo) VALUES (5, 17, 2, 199000, N'SM-TT26', N'Success', '2026-12-09 12:42:00', '2026-12-09 12:43:00', N'TEST6225');
INSERT INTO Payments (PaymentId, UserId, PlanId, Amount, TxnRef, Status, CreatedAt, PaidAt, VnpTransactionNo) VALUES (6, 25, 2, 199000, N'SM-AV33', N'Success', '2026-12-10 09:21:00', '2026-12-10 09:23:00', N'TEST8110');
INSERT INTO Payments (PaymentId, UserId, PlanId, Amount, TxnRef, Status, CreatedAt, PaidAt, VnpTransactionNo) VALUES (7, 31, 2, 199000, N'SM-NS84', N'Success', '2026-12-11 09:55:00', '2026-12-11 09:56:00', N'TEST3790');
INSERT INTO Payments (PaymentId, UserId, PlanId, Amount, TxnRef, Status, CreatedAt, PaidAt, VnpTransactionNo) VALUES (8, 38, 2, 199000, N'SM-HE93', N'Success', '2026-12-12 11:18:00', '2026-12-12 11:20:00', N'TEST2431');
INSERT INTO Payments (PaymentId, UserId, PlanId, Amount, TxnRef, Status, CreatedAt, PaidAt, VnpTransactionNo) VALUES (9, 44, 2, 199000, N'SM-LT01', N'Success', '2026-12-13 07:37:00', '2026-12-13 07:39:00', N'TEST1299');
INSERT INTO Payments (PaymentId, UserId, PlanId, Amount, TxnRef, Status, CreatedAt, PaidAt, VnpTransactionNo) VALUES (10, 53, 2, 199000, N'SM-KD19', N'Success', '2026-12-15 10:11:00', '2026-12-15 10:12:00', N'TEST7244');
INSERT INTO Payments (PaymentId, UserId, PlanId, Amount, TxnRef, Status, CreatedAt, PaidAt, VnpTransactionNo) VALUES (11, 61, 2, 199000, N'SM-QQ26', N'Success', '2026-12-16 16:13:00', '2026-12-16 16:15:00', N'TEST6822');
INSERT INTO Payments (PaymentId, UserId, PlanId, Amount, TxnRef, Status, CreatedAt, PaidAt, VnpTransactionNo) VALUES (12, 64, 2, 199000, N'SM-CE48', N'Success', '2026-12-17 02:09:00', '2026-12-17 02:10:00', N'TEST8900');
INSERT INTO Payments (PaymentId, UserId, PlanId, Amount, TxnRef, Status, CreatedAt, PaidAt, VnpTransactionNo) VALUES (13, 75, 2, 199000, N'SM-YT49', N'Success', '2026-12-18 05:15:00', '2026-12-18 05:17:00', N'TEST3223');
INSERT INTO Payments (PaymentId, UserId, PlanId, Amount, TxnRef, Status, CreatedAt, PaidAt, VnpTransactionNo) VALUES (14, 81, 2, 199000, N'SM-HH35', N'Success', '2026-12-19 13:07:00', '2026-12-19 13:09:00', N'TEST4382');
INSERT INTO Payments (PaymentId, UserId, PlanId, Amount, TxnRef, Status, CreatedAt, PaidAt, VnpTransactionNo) VALUES (15, 86, 2, 199000, N'SM-TN84', N'Success', '2026-12-20 14:48:00', '2026-12-20 14:50:00', N'TEST6105');
INSERT INTO Payments (PaymentId, UserId, PlanId, Amount, TxnRef, Status, CreatedAt, PaidAt, VnpTransactionNo) VALUES (16, 90, 2, 199000, N'SM-JR30', N'Success', '2026-12-21 08:25:00', '2026-12-21 08:26:00', N'TEST5227');
INSERT INTO Payments (PaymentId, UserId, PlanId, Amount, TxnRef, Status, CreatedAt, PaidAt, VnpTransactionNo) VALUES (17, 95, 2, 199000, N'SM-XZ72', N'Success', '2026-12-22 04:19:00', '2026-12-22 04:20:00', N'TEST7043');
INSERT INTO Payments (PaymentId, UserId, PlanId, Amount, TxnRef, Status, CreatedAt, PaidAt, VnpTransactionNo) VALUES (18, 103, 2, 199000, N'SM-GV82', N'Success', '2026-12-23 12:44:00', '2026-12-23 12:45:00', N'TEST3901');
INSERT INTO Payments (PaymentId, UserId, PlanId, Amount, TxnRef, Status, CreatedAt, PaidAt, VnpTransactionNo) VALUES (19, 110, 2, 199000, N'SM-NN13', N'Success', '2026-12-24 12:11:00', '2026-12-24 12:12:00', N'TEST2800');
INSERT INTO Payments (PaymentId, UserId, PlanId, Amount, TxnRef, Status, CreatedAt, PaidAt, VnpTransactionNo) VALUES (20, 119, 2, 199000, N'SM-DD09', N'Success', '2026-12-25 09:31:00', '2026-12-25 09:32:00', N'TEST9812');
INSERT INTO Payments (PaymentId, UserId, PlanId, Amount, TxnRef, Status, CreatedAt, PaidAt, VnpTransactionNo) VALUES (21, 10, 2, 199000, N'SM-UY63', N'Success', '2026-06-01 10:12:00', '2026-06-01 10:13:00', N'TEST4680');
INSERT INTO Payments (PaymentId, UserId, PlanId, Amount, TxnRef, Status, CreatedAt, PaidAt, VnpTransactionNo) VALUES (22, 12, 2, 199000, N'SM-VF45', N'Success', '2026-08-11 05:36:00', '2026-08-11 05:37:00', N'TEST4609');
INSERT INTO Payments (PaymentId, UserId, PlanId, Amount, TxnRef, Status, CreatedAt, PaidAt, VnpTransactionNo) VALUES (23, 21, 2, 199000, N'SM-CK58', N'Success', '2026-10-24 07:14:00', '2026-10-24 07:15:00', N'TEST1288');
INSERT INTO Payments (PaymentId, UserId, PlanId, Amount, TxnRef, Status, CreatedAt, PaidAt, VnpTransactionNo) VALUES (24, 3, 2, 199000, N'SM-UN90', N'Success', '2026-11-01 08:10:00', '2026-11-01 08:11:00', N'TEST5547');
INSERT INTO Payments (PaymentId, UserId, PlanId, Amount, TxnRef, Status, CreatedAt, PaidAt, VnpTransactionNo) VALUES (25, 35, 2, 199000, N'SM-BR13', N'Failed', '2026-11-22 03:11:00', NULL, NULL);
INSERT INTO Payments (PaymentId, UserId, PlanId, Amount, TxnRef, Status, CreatedAt, PaidAt, VnpTransactionNo) VALUES (26, 53, 2, 199000, N'SM-MG29', N'Failed', '2026-12-15 10:08:00', NULL, NULL);
INSERT INTO Payments (PaymentId, UserId, PlanId, Amount, TxnRef, Status, CreatedAt, PaidAt, VnpTransactionNo) VALUES (27, 91, 2, 199000, N'SM-PD85', N'Pending', '2026-12-29 04:21:00', NULL, NULL);
INSERT INTO Payments (PaymentId, UserId, PlanId, Amount, TxnRef, Status, CreatedAt, PaidAt, VnpTransactionNo) VALUES (28, 117, 2, 199000, N'SM-VB68', N'Pending', '2026-12-29 05:16:00', NULL, NULL);

SET IDENTITY_INSERT Payments OFF;
GO

-- Data for Subscriptions (124 rows)
SET IDENTITY_INSERT Subscriptions ON;
GO
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (1, 3, 2, 1, '2026-12-01 08:13:00', '2026-12-31 08:13:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (2, 5, 2, 2, '2026-12-03 10:16:00', '2027-01-02 10:16:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (3, 8, 2, 3, '2026-12-05 04:26:00', '2027-01-04 04:26:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (4, 11, 2, 4, '2026-12-07 15:24:00', '2027-01-06 15:24:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (5, 17, 2, 5, '2026-12-09 12:43:00', '2027-01-08 12:43:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (6, 25, 2, 6, '2026-12-10 09:23:00', '2027-01-09 09:23:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (7, 31, 2, 7, '2026-12-11 09:56:00', '2027-01-10 09:56:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (8, 38, 2, 8, '2026-12-12 11:20:00', '2027-01-11 11:20:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (9, 44, 2, 9, '2026-12-13 07:39:00', '2027-01-12 07:39:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (10, 53, 2, 10, '2026-12-15 10:12:00', '2027-01-14 10:12:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (11, 61, 2, 11, '2026-12-16 16:15:00', '2027-01-15 16:15:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (12, 64, 2, 12, '2026-12-17 02:10:00', '2027-01-16 02:10:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (13, 75, 2, 13, '2026-12-18 05:17:00', '2027-01-17 05:17:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (14, 81, 2, 14, '2026-12-19 13:09:00', '2027-01-18 13:09:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (15, 86, 2, 15, '2026-12-20 14:50:00', '2027-01-19 14:50:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (16, 90, 2, 16, '2026-12-21 08:26:00', '2027-01-20 08:26:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (17, 95, 2, 17, '2026-12-22 04:20:00', '2027-01-21 04:20:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (18, 103, 2, 18, '2026-12-23 12:45:00', '2027-01-22 12:45:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (19, 110, 2, 19, '2026-12-24 12:12:00', '2027-01-23 12:12:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (20, 119, 2, 20, '2026-12-25 09:32:00', '2027-01-24 09:32:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (21, 10, 2, 21, '2026-06-01 10:13:00', '2026-07-01 10:13:00', N'Expired');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (22, 12, 2, 22, '2026-08-11 05:37:00', '2026-09-10 05:37:00', N'Expired');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (23, 21, 2, 23, '2026-10-24 07:15:00', '2026-11-23 07:15:00', N'Expired');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (24, 3, 2, 24, '2026-11-01 08:11:00', '2026-12-01 08:11:00', N'Expired');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (25, 4, 1, NULL, '2026-04-05 00:00:00', '2027-04-05 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (26, 6, 1, NULL, '2026-04-11 00:00:00', '2027-04-11 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (27, 7, 1, NULL, '2026-04-17 00:00:00', '2027-04-17 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (28, 9, 1, NULL, '2026-04-22 00:00:00', '2027-04-22 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (29, 10, 1, NULL, '2026-07-02 00:00:00', '2027-07-02 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (30, 12, 1, NULL, '2026-09-11 00:00:00', '2027-09-11 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (31, 13, 1, NULL, '2026-05-07 00:00:00', '2027-05-07 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (32, 14, 1, NULL, '2026-05-08 00:00:00', '2027-05-08 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (33, 15, 1, NULL, '2026-05-11 00:00:00', '2027-05-11 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (34, 16, 1, NULL, '2026-05-15 00:00:00', '2027-05-15 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (35, 18, 1, NULL, '2026-05-24 00:00:00', '2027-05-24 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (36, 19, 1, NULL, '2026-05-26 00:00:00', '2027-05-26 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (37, 20, 1, NULL, '2026-05-29 00:00:00', '2027-05-29 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (38, 21, 1, NULL, '2026-11-24 00:00:00', '2027-11-24 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (39, 22, 1, NULL, '2026-06-02 00:00:00', '2027-06-02 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (40, 23, 1, NULL, '2026-06-04 00:00:00', '2027-06-04 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (41, 24, 1, NULL, '2026-06-07 00:00:00', '2027-06-07 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (42, 26, 1, NULL, '2026-06-13 00:00:00', '2027-06-13 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (43, 27, 1, NULL, '2026-06-15 00:00:00', '2027-06-15 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (44, 28, 1, NULL, '2026-06-17 00:00:00', '2027-06-17 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (45, 29, 1, NULL, '2026-06-20 00:00:00', '2027-06-20 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (46, 30, 1, NULL, '2026-06-22 00:00:00', '2027-06-22 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (47, 32, 1, NULL, '2026-06-25 00:00:00', '2027-06-25 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (48, 33, 1, NULL, '2026-06-27 00:00:00', '2027-06-27 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (49, 34, 1, NULL, '2026-06-30 00:00:00', '2027-06-30 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (50, 35, 1, NULL, '2026-07-01 00:00:00', '2027-07-01 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (51, 36, 1, NULL, '2026-07-02 00:00:00', '2027-07-02 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (52, 37, 1, NULL, '2026-07-04 00:00:00', '2027-07-04 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (53, 39, 1, NULL, '2026-07-09 00:00:00', '2027-07-09 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (54, 40, 1, NULL, '2026-07-10 00:00:00', '2027-07-10 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (55, 41, 1, NULL, '2026-07-12 00:00:00', '2027-07-12 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (56, 42, 1, NULL, '2026-07-14 00:00:00', '2027-07-14 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (57, 43, 1, NULL, '2026-07-18 00:00:00', '2027-07-18 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (58, 45, 1, NULL, '2026-07-21 00:00:00', '2027-07-21 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (59, 46, 1, NULL, '2026-07-23 00:00:00', '2027-07-23 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (60, 47, 1, NULL, '2026-07-26 00:00:00', '2027-07-26 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (61, 48, 1, NULL, '2026-07-27 00:00:00', '2027-07-27 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (62, 49, 1, NULL, '2026-07-29 00:00:00', '2027-07-29 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (63, 50, 1, NULL, '2026-07-31 00:00:00', '2027-07-31 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (64, 51, 1, NULL, '2026-08-02 00:00:00', '2027-08-02 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (65, 52, 1, NULL, '2026-08-03 00:00:00', '2027-08-03 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (66, 54, 1, NULL, '2026-08-07 00:00:00', '2027-08-07 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (67, 55, 1, NULL, '2026-08-09 00:00:00', '2027-08-09 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (68, 56, 1, NULL, '2026-08-10 00:00:00', '2027-08-10 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (69, 57, 1, NULL, '2026-08-11 00:00:00', '2027-08-11 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (70, 58, 1, NULL, '2026-08-12 00:00:00', '2027-08-12 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (71, 59, 1, NULL, '2026-08-13 00:00:00', '2027-08-13 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (72, 60, 1, NULL, '2026-08-16 00:00:00', '2027-08-16 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (73, 62, 1, NULL, '2026-08-18 00:00:00', '2027-08-18 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (74, 63, 1, NULL, '2026-08-19 00:00:00', '2027-08-19 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (75, 65, 1, NULL, '2026-08-22 00:00:00', '2027-08-22 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (76, 66, 1, NULL, '2026-08-24 00:00:00', '2027-08-24 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (77, 67, 1, NULL, '2026-08-25 00:00:00', '2027-08-25 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (78, 68, 1, NULL, '2026-08-26 00:00:00', '2027-08-26 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (79, 69, 1, NULL, '2026-08-28 00:00:00', '2027-08-28 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (80, 70, 1, NULL, '2026-08-30 00:00:00', '2027-08-30 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (81, 71, 1, NULL, '2026-09-01 00:00:00', '2027-09-01 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (82, 72, 1, NULL, '2026-09-02 00:00:00', '2027-09-02 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (83, 73, 1, NULL, '2026-09-03 00:00:00', '2027-09-03 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (84, 74, 1, NULL, '2026-09-04 00:00:00', '2027-09-04 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (85, 76, 1, NULL, '2026-09-06 00:00:00', '2027-09-06 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (86, 77, 1, NULL, '2026-09-07 00:00:00', '2027-09-07 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (87, 78, 1, NULL, '2026-09-08 00:00:00', '2027-09-08 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (88, 79, 1, NULL, '2026-09-09 00:00:00', '2027-09-09 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (89, 80, 1, NULL, '2026-09-10 00:00:00', '2027-09-10 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (90, 82, 1, NULL, '2026-09-13 00:00:00', '2027-09-13 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (91, 83, 1, NULL, '2026-09-14 00:00:00', '2027-09-14 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (92, 84, 1, NULL, '2026-09-15 00:00:00', '2027-09-15 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (93, 85, 1, NULL, '2026-09-17 00:00:00', '2027-09-17 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (94, 87, 1, NULL, '2026-09-21 00:00:00', '2027-09-21 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (95, 88, 1, NULL, '2026-09-22 00:00:00', '2027-09-22 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (96, 89, 1, NULL, '2026-09-23 00:00:00', '2027-09-23 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (97, 91, 1, NULL, '2026-09-26 00:00:00', '2027-09-26 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (98, 92, 1, NULL, '2026-09-27 00:00:00', '2027-09-27 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (99, 93, 1, NULL, '2026-09-28 00:00:00', '2027-09-28 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (100, 94, 1, NULL, '2026-09-30 00:00:00', '2027-09-30 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (101, 96, 1, NULL, '2026-10-03 00:00:00', '2027-10-03 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (102, 97, 1, NULL, '2026-10-05 00:00:00', '2027-10-05 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (103, 98, 1, NULL, '2026-10-07 00:00:00', '2027-10-07 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (104, 99, 1, NULL, '2026-10-09 00:00:00', '2027-10-09 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (105, 100, 1, NULL, '2026-10-10 00:00:00', '2027-10-10 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (106, 101, 1, NULL, '2026-10-12 00:00:00', '2027-10-12 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (107, 102, 1, NULL, '2026-10-14 00:00:00', '2027-10-14 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (108, 104, 1, NULL, '2026-10-18 00:00:00', '2027-10-18 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (109, 105, 1, NULL, '2026-10-20 00:00:00', '2027-10-20 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (110, 106, 1, NULL, '2026-10-21 00:00:00', '2027-10-21 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (111, 107, 1, NULL, '2026-10-23 00:00:00', '2027-10-23 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (112, 108, 1, NULL, '2026-10-26 00:00:00', '2027-10-26 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (113, 109, 1, NULL, '2026-10-28 00:00:00', '2027-10-28 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (114, 111, 1, NULL, '2026-11-02 00:00:00', '2027-11-02 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (115, 112, 1, NULL, '2026-11-05 00:00:00', '2027-11-05 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (116, 113, 1, NULL, '2026-11-08 00:00:00', '2027-11-08 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (117, 114, 1, NULL, '2026-11-11 00:00:00', '2027-11-11 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (118, 115, 1, NULL, '2026-11-14 00:00:00', '2027-11-14 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (119, 116, 1, NULL, '2026-11-17 00:00:00', '2027-11-17 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (120, 117, 1, NULL, '2026-11-20 00:00:00', '2027-11-20 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (121, 118, 1, NULL, '2026-11-25 00:00:00', '2027-11-25 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (122, 120, 1, NULL, '2026-12-05 00:00:00', '2027-12-05 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (123, 121, 1, NULL, '2026-12-10 00:00:00', '2027-12-10 00:00:00', N'Active');
INSERT INTO Subscriptions (SubscriptionId, UserId, PlanId, PaymentId, StartDate, EndDate, Status) VALUES (124, 122, 1, NULL, '2026-12-20 00:00:00', '2027-12-20 00:00:00', N'Active');

SET IDENTITY_INSERT Subscriptions OFF;
GO

-- Data for Documents (12 rows)
SET IDENTITY_INSERT Documents ON;
GO
INSERT INTO Documents (DocumentId, UserId, Title, FilePath, Category, Status, UploadedAt, FileSize, PageCount) VALUES (1, 3, N'Phân biệt WHERE và HAVING', N'demo/sql-nhom.pdf', N'Cơ sở dữ liệu', N'Completed', '2026-06-18', 183220, 3);
INSERT INTO Documents (DocumentId, UserId, Title, FilePath, Category, Status, UploadedAt, FileSize, PageCount) VALUES (2, 4, N'Ngăn xếp và thao tác hoàn tác', N'demo/stack.pdf', N'Cấu trúc dữ liệu', N'Completed', '2026-07-12', 235112, 5);
INSERT INTO Documents (DocumentId, UserId, Title, FilePath, Category, Status, UploadedAt, FileSize, PageCount) VALUES (3, 5, N'Xác suất có điều kiện qua bảng chéo', N'demo/xac-suat.pdf', N'Toán', N'Completed', '2026-08-17', 173420, 4);
INSERT INTO Documents (DocumentId, UserId, Title, FilePath, Category, Status, UploadedAt, FileSize, PageCount) VALUES (4, 6, N'Độ co giãn của cầu theo giá', N'demo/co-gian.pdf', N'Kinh tế vi mô', N'Completed', '2026-09-02', 318530, 7);
INSERT INTO Documents (DocumentId, UserId, Title, FilePath, Category, Status, UploadedAt, FileSize, PageCount) VALUES (5, 7, N'Past simple and present perfect', N'demo/past.pdf', N'Tiếng Anh', N'Completed', '2026-09-14', 247101, 6);
INSERT INTO Documents (DocumentId, UserId, Title, FilePath, Category, Status, UploadedAt, FileSize, PageCount) VALUES (6, 8, N'HTTP và các mã trạng thái thường gặp', N'demo/http.pdf', N'Mạng máy tính', N'Completed', '2026-09-23', 422190, 8);
INSERT INTO Documents (DocumentId, UserId, Title, FilePath, Category, Status, UploadedAt, FileSize, PageCount) VALUES (7, 9, N'Kiểm tra mô hình trên dữ liệu mới', N'demo/validation.pdf', N'Học máy', N'Completed', '2026-10-01', 350010, 6);
INSERT INTO Documents (DocumentId, UserId, Title, FilePath, Category, Status, UploadedAt, FileSize, PageCount) VALUES (8, 10, N'Vận tốc tức thời và đạo hàm', N'demo/van-toc.pdf', N'Vật lý', N'Completed', '2026-10-12', 122349, 3);
INSERT INTO Documents (DocumentId, UserId, Title, FilePath, Category, Status, UploadedAt, FileSize, PageCount) VALUES (9, 11, N'Viết email xin đổi lịch họp', N'demo/reschedule.pdf', N'Tiếng Anh', N'Completed', '2026-10-31', 153306, 4);
INSERT INTO Documents (DocumentId, UserId, Title, FilePath, Category, Status, UploadedAt, FileSize, PageCount) VALUES (10, 12, N'Đọc báo cáo chuyển đổi chiến dịch', N'demo/conversion.pdf', N'Marketing', N'Completed', '2026-11-03', 219750, 5);
INSERT INTO Documents (DocumentId, UserId, Title, FilePath, Category, Status, UploadedAt, FileSize, PageCount) VALUES (11, 17, N'Tham chiếu và sao chép danh sách Python', N'demo/list-copy.pdf', N'Lập trình', N'Completed', '2026-11-18', 168870, 4);
INSERT INTO Documents (DocumentId, UserId, Title, FilePath, Category, Status, UploadedAt, FileSize, PageCount) VALUES (12, 25, N'Giá trị thời gian của tiền', N'demo/lai-kep.pdf', N'Tài chính', N'Completed', '2026-12-11', 306250, 6);

SET IDENTITY_INSERT Documents OFF;
GO

-- Data for DocumentChunks (24 rows)
SET IDENTITY_INSERT DocumentChunks ON;
GO
INSERT INTO DocumentChunks (ChunkId, DocumentId, ChunkIndex, Content, PageNumber) VALUES (1, 1, 0, N'WHERE lọc từng dòng trước khi gom nhóm. Muốn tính doanh thu đã thu, trước hết chỉ lấy hóa đơn có trạng thái Paid.', 1);
INSERT INTO DocumentChunks (ChunkId, DocumentId, ChunkIndex, Content, PageNumber) VALUES (2, 1, 1, N'HAVING lọc kết quả sau khi gom nhóm. GROUP BY CustomerId HAVING SUM(Amount) > 1000000 giữ khách có tổng chi vượt một triệu đồng.', 2);
INSERT INTO DocumentChunks (ChunkId, DocumentId, ChunkIndex, Content, PageNumber) VALUES (3, 2, 0, N'Stack là cấu trúc vào sau ra trước. Push thêm vào đỉnh, Pop lấy phần tử trên đỉnh ra, còn Peek chỉ đọc đỉnh.', 1);
INSERT INTO DocumentChunks (ChunkId, DocumentId, ChunkIndex, Content, PageNumber) VALUES (4, 2, 1, N'Trình soạn thảo lưu các thao tác thêm chữ A rồi B. Lần Undo đầu đảo thao tác thêm B. Một stack riêng có thể lưu thao tác vừa hủy để Redo.', 3);
INSERT INTO DocumentChunks (ChunkId, DocumentId, ChunkIndex, Content, PageNumber) VALUES (5, 3, 0, N'Trong 40 sinh viên, 16 người học Python, 10 người học cả Python lẫn SQL. Khi biết sinh viên được chọn học Python, không gian xét còn 16 người.', 2);
INSERT INTO DocumentChunks (ChunkId, DocumentId, ChunkIndex, Content, PageNumber) VALUES (6, 3, 1, N'P(SQL khi biết Python) bằng 10/16, tức 62,5%. Xác suất học cả hai môn khi chọn từ toàn lớp là 10/40, tức 25%.', 3);
INSERT INTO DocumentChunks (ChunkId, DocumentId, ChunkIndex, Content, PageNumber) VALUES (7, 4, 0, N'Độ co giãn theo giá bằng phần trăm thay đổi lượng cầu chia cho phần trăm thay đổi giá. So sánh trị tuyệt đối với 1 để phân loại.', 2);
INSERT INTO DocumentChunks (ChunkId, DocumentId, ChunkIndex, Content, PageNumber) VALUES (8, 4, 1, N'Giá tăng 5% còn lượng mua giảm 10% thì hệ số theo tỷ lệ đã cho là -2. Doanh thu mới bằng 1,05 nhân 0,90, tức 94,5% mức cũ.', 5);
INSERT INTO DocumentChunks (ChunkId, DocumentId, ChunkIndex, Content, PageNumber) VALUES (9, 5, 0, N'Use the past simple for a finished event at a definite past time. I submitted the report yesterday. The word yesterday fixes the event in the past.', 1);
INSERT INTO DocumentChunks (ChunkId, DocumentId, ChunkIndex, Content, PageNumber) VALUES (10, 5, 1, N'Use the present perfect for a situation that started in the past and continues now. I have lived here since 2021. Since introduces the starting point, while for introduces a duration.', 4);
INSERT INTO DocumentChunks (ChunkId, DocumentId, ChunkIndex, Content, PageNumber) VALUES (11, 6, 0, N'HTTP 201 Created cho biết yêu cầu đã tạo được tài nguyên. HTTP 204 No Content báo xử lý thành công và không trả nội dung phản hồi.', 2);
INSERT INTO DocumentChunks (ChunkId, DocumentId, ChunkIndex, Content, PageNumber) VALUES (12, 6, 1, N'401 thường yêu cầu thông tin xác thực hợp lệ. 403 cho biết máy chủ hiểu yêu cầu nhưng từ chối thực hiện, chẳng hạn người dùng thiếu quyền quản trị.', 5);
INSERT INTO DocumentChunks (ChunkId, DocumentId, ChunkIndex, Content, PageNumber) VALUES (13, 7, 0, N'Tập huấn luyện dùng để khớp tham số. Tập validation giúp chọn siêu tham số. Tập test được giữ riêng cho đánh giá cuối cùng.', 2);
INSERT INTO DocumentChunks (ChunkId, DocumentId, ChunkIndex, Content, PageNumber) VALUES (14, 7, 1, N'Tính trung bình để chuẩn hóa trên toàn bộ dữ liệu trước khi chia tập làm rò rỉ thông tin. Chỉ khớp bộ chuẩn hóa trên tập huấn luyện rồi áp dụng cho các tập còn lại.', 4);
INSERT INTO DocumentChunks (ChunkId, DocumentId, ChunkIndex, Content, PageNumber) VALUES (15, 8, 0, N'Vị trí của xe tính theo mét là x(t) = 3t² + 2t, với t tính bằng giây. Vận tốc tức thời là đạo hàm của vị trí theo thời gian.', 1);
INSERT INTO DocumentChunks (ChunkId, DocumentId, ChunkIndex, Content, PageNumber) VALUES (16, 8, 1, N'Ta có v(t) = 6t + 2. Sau 2 giây vận tốc bằng 14 m/s. Gia tốc là đạo hàm của vận tốc, bằng 6 m/s².', 2);
INSERT INTO DocumentChunks (ChunkId, DocumentId, ChunkIndex, Content, PageNumber) VALUES (17, 9, 0, N'Open with a brief reason. I have a scheduling conflict on Tuesday. A polite request follows: Could we move our meeting to Thursday morning?', 1);
INSERT INTO DocumentChunks (ChunkId, DocumentId, ChunkIndex, Content, PageNumber) VALUES (18, 9, 1, N'Offer a fallback. If Thursday does not work for you, I can also meet on Friday afternoon. Close by asking for confirmation.', 3);
INSERT INTO DocumentChunks (ChunkId, DocumentId, ChunkIndex, Content, PageNumber) VALUES (19, 10, 0, N'Tỷ lệ chuyển đổi theo phiên bằng số phiên có chuyển đổi chia cho tổng số phiên. Có 48 phiên đặt hàng trong 1200 phiên truy cập, tỷ lệ là 4%.', 2);
INSERT INTO DocumentChunks (ChunkId, DocumentId, ChunkIndex, Content, PageNumber) VALUES (20, 10, 1, N'Chi phí mỗi đơn bằng chi phí quảng cáo chia số đơn được ghi nhận. Với 2,4 triệu đồng và 48 đơn, mỗi đơn tốn 50.000 đồng.', 4);
INSERT INTO DocumentChunks (ChunkId, DocumentId, ChunkIndex, Content, PageNumber) VALUES (21, 11, 0, N'Trong Python, b = a gán thêm một tên cho cùng đối tượng danh sách. Sau khi b.append(3), đọc qua tên a cũng thấy phần tử mới.', 1);
INSERT INTO DocumentChunks (ChunkId, DocumentId, ChunkIndex, Content, PageNumber) VALUES (22, 11, 1, N'a.copy() tạo bản sao nông. Hai danh sách ngoài độc lập nhưng vẫn có thể tham chiếu cùng danh sách con. Dùng copy.deepcopy khi cần sao chép sâu dữ liệu lồng nhau.', 3);
INSERT INTO DocumentChunks (ChunkId, DocumentId, ChunkIndex, Content, PageNumber) VALUES (23, 12, 0, N'Lãi kép nhập lãi vào gốc sau mỗi kỳ. Với lãi suất cố định r và n kỳ, giá trị tương lai của khoản P là P × (1 + r)^n.', 2);
INSERT INTO DocumentChunks (ChunkId, DocumentId, ChunkIndex, Content, PageNumber) VALUES (24, 12, 1, N'Gửi 10 triệu đồng với lãi 6% mỗi năm, nhập lãi cuối năm. Sau năm đầu có 10,6 triệu. Sau năm thứ hai có 11.236.000 đồng, cao hơn lãi đơn 36.000 đồng.', 4);

SET IDENTITY_INSERT DocumentChunks OFF;
GO

-- Data for Topics (12 rows)
SET IDENTITY_INSERT Topics ON;
GO
INSERT INTO Topics (TopicId, DocumentId, TopicName) VALUES (1, 1, N'Lọc dữ liệu theo nhóm');
INSERT INTO Topics (TopicId, DocumentId, TopicName) VALUES (2, 2, N'LIFO');
INSERT INTO Topics (TopicId, DocumentId, TopicName) VALUES (3, 3, N'Không gian mẫu có điều kiện');
INSERT INTO Topics (TopicId, DocumentId, TopicName) VALUES (4, 4, N'Co giãn và doanh thu');
INSERT INTO Topics (TopicId, DocumentId, TopicName) VALUES (5, 5, N'Mốc thời gian và khoảng thời gian');
INSERT INTO Topics (TopicId, DocumentId, TopicName) VALUES (6, 6, N'Phản hồi HTTP');
INSERT INTO Topics (TopicId, DocumentId, TopicName) VALUES (7, 7, N'Chia tập dữ liệu');
INSERT INTO Topics (TopicId, DocumentId, TopicName) VALUES (8, 8, N'Đạo hàm trong chuyển động');
INSERT INTO Topics (TopicId, DocumentId, TopicName) VALUES (9, 9, N'Lời đề nghị lịch sự');
INSERT INTO Topics (TopicId, DocumentId, TopicName) VALUES (10, 10, N'Hiệu quả quảng cáo');
INSERT INTO Topics (TopicId, DocumentId, TopicName) VALUES (11, 11, N'Bản sao nông');
INSERT INTO Topics (TopicId, DocumentId, TopicName) VALUES (12, 12, N'Lãi suất theo kỳ');

SET IDENTITY_INSERT Topics OFF;
GO

-- Data for Quizzes (12 rows)
SET IDENTITY_INSERT Quizzes ON;
GO
INSERT INTO Quizzes (QuizId, DocumentId, Title, CreatedAt) VALUES (1, 1, N'Lọc hóa đơn theo doanh thu', '2026-06-19');
INSERT INTO Quizzes (QuizId, DocumentId, Title, CreatedAt) VALUES (2, 2, N'Thứ tự hoàn tác', '2026-07-13');
INSERT INTO Quizzes (QuizId, DocumentId, Title, CreatedAt) VALUES (3, 3, N'Chọn đúng mẫu số', '2026-08-18');
INSERT INTO Quizzes (QuizId, DocumentId, Title, CreatedAt) VALUES (4, 4, N'Dự báo doanh thu sau tăng giá', '2026-09-03');
INSERT INTO Quizzes (QuizId, DocumentId, Title, CreatedAt) VALUES (5, 5, N'Which tense fits?', '2026-09-15');
INSERT INTO Quizzes (QuizId, DocumentId, Title, CreatedAt) VALUES (6, 6, N'Đọc phản hồi từ API', '2026-09-24');
INSERT INTO Quizzes (QuizId, DocumentId, Title, CreatedAt) VALUES (7, 7, N'Phát hiện rò rỉ dữ liệu', '2026-10-02');
INSERT INTO Quizzes (QuizId, DocumentId, Title, CreatedAt) VALUES (8, 8, N'Tính vận tốc từ vị trí', '2026-10-13');
INSERT INTO Quizzes (QuizId, DocumentId, Title, CreatedAt) VALUES (9, 9, N'Đề xuất lịch thay thế', '2026-11-01');
INSERT INTO Quizzes (QuizId, DocumentId, Title, CreatedAt) VALUES (10, 10, N'Tính chỉ số chiến dịch', '2026-11-04');
INSERT INTO Quizzes (QuizId, DocumentId, Title, CreatedAt) VALUES (11, 11, N'Theo dõi thay đổi danh sách', '2026-11-19');
INSERT INTO Quizzes (QuizId, DocumentId, Title, CreatedAt) VALUES (12, 12, N'Tiền gửi sau hai năm', '2026-12-12');

SET IDENTITY_INSERT Quizzes OFF;
GO

-- Data for Questions (24 rows)
SET IDENTITY_INSERT Questions ON;
GO
INSERT INTO Questions (QuestionId, QuizId, TopicId, SourceChunkId, Content, Type, Difficulty, Explanation) VALUES (1, 1, 1, 1, N'Để loại hóa đơn chưa thanh toán trước GROUP BY, dùng mệnh đề nào?', N'MultipleChoice', 1, N'WHERE lọc dòng trước khi gom nhóm.');
INSERT INTO Questions (QuestionId, QuizId, TopicId, SourceChunkId, Content, Type, Difficulty, Explanation) VALUES (2, 1, 1, 2, N'Mệnh đề nào lọc nhóm theo SUM(Amount) lớn hơn một triệu?', N'MultipleChoice', 2, N'HAVING kiểm tra điều kiện trên tổng của từng nhóm.');
INSERT INTO Questions (QuestionId, QuizId, TopicId, SourceChunkId, Content, Type, Difficulty, Explanation) VALUES (3, 2, 2, 3, N'Thao tác nào đọc đỉnh stack mà không xóa phần tử?', N'MultipleChoice', 1, N'Peek giữ nguyên số phần tử.');
INSERT INTO Questions (QuestionId, QuizId, TopicId, SourceChunkId, Content, Type, Difficulty, Explanation) VALUES (4, 2, 2, 4, N'Gõ A rồi B thành hai thao tác riêng. Sau một lần Undo còn gì?', N'MultipleChoice', 1, N'Thao tác thêm B được hoàn tác trước.');
INSERT INTO Questions (QuestionId, QuizId, TopicId, SourceChunkId, Content, Type, Difficulty, Explanation) VALUES (5, 3, 3, 5, N'Trong 40 bạn có 16 bạn học Python. Khi đã biết người được chọn học Python, mẫu số là bao nhiêu?', N'MultipleChoice', 2, N'Chỉ xét 16 người thỏa điều kiện.');
INSERT INTO Questions (QuestionId, QuizId, TopicId, SourceChunkId, Content, Type, Difficulty, Explanation) VALUES (6, 3, 3, 6, N'Có 10 trong 16 bạn học Python cũng học SQL. Xác suất có điều kiện là bao nhiêu?', N'MultipleChoice', 2, N'10 chia 16 bằng 0,625.');
INSERT INTO Questions (QuestionId, QuizId, TopicId, SourceChunkId, Content, Type, Difficulty, Explanation) VALUES (7, 4, 4, 7, N'Nếu độ co giãn theo giá là -2 thì cầu thuộc nhóm nào?', N'MultipleChoice', 2, N'Trị tuyệt đối lớn hơn 1 nên cầu co giãn nhiều.');
INSERT INTO Questions (QuestionId, QuizId, TopicId, SourceChunkId, Content, Type, Difficulty, Explanation) VALUES (8, 4, 4, 8, N'Giá tăng 5%, lượng mua giảm 10%. Doanh thu thay đổi thế nào?', N'MultipleChoice', 3, N'1,05 × 0,90 = 0,945 nên doanh thu giảm 5,5%.');
INSERT INTO Questions (QuestionId, QuizId, TopicId, SourceChunkId, Content, Type, Difficulty, Explanation) VALUES (9, 5, 5, 9, N'I ___ the report yesterday.', N'MultipleChoice', 1, N'Yesterday chỉ thời điểm quá khứ đã kết thúc.');
INSERT INTO Questions (QuestionId, QuizId, TopicId, SourceChunkId, Content, Type, Difficulty, Explanation) VALUES (10, 5, 5, 10, N'I have lived here ___ 2021.', N'MultipleChoice', 1, N'Since đứng trước mốc bắt đầu.');
INSERT INTO Questions (QuestionId, QuizId, TopicId, SourceChunkId, Content, Type, Difficulty, Explanation) VALUES (11, 6, 6, 11, N'Mã nào báo tạo tài nguyên mới thành công?', N'MultipleChoice', 1, N'201 nghĩa là Created.');
INSERT INTO Questions (QuestionId, QuizId, TopicId, SourceChunkId, Content, Type, Difficulty, Explanation) VALUES (12, 6, 6, 12, N'Tài khoản đã xác thực nhưng thiếu quyền truy cập. Mã nào phù hợp nhất khi công khai lý do từ chối?', N'MultipleChoice', 2, N'403 là Forbidden.');
INSERT INTO Questions (QuestionId, QuizId, TopicId, SourceChunkId, Content, Type, Difficulty, Explanation) VALUES (13, 7, 7, 13, N'Dùng tập nào để chọn siêu tham số trước lần đánh giá cuối?', N'MultipleChoice', 2, N'Validation phục vụ chọn cấu hình.');
INSERT INTO Questions (QuestionId, QuizId, TopicId, SourceChunkId, Content, Type, Difficulty, Explanation) VALUES (14, 7, 7, 14, N'Cần tính trung bình để chuẩn hóa từ tập nào để tránh rò rỉ?', N'MultipleChoice', 2, N'Chỉ dùng tập huấn luyện để khớp bộ chuẩn hóa.');
INSERT INTO Questions (QuestionId, QuizId, TopicId, SourceChunkId, Content, Type, Difficulty, Explanation) VALUES (15, 8, 8, 15, N'Với x(t) = 3t² + 2t, biểu thức vận tốc là gì?', N'MultipleChoice', 2, N'Đạo hàm lần lượt là 6t và 2.');
INSERT INTO Questions (QuestionId, QuizId, TopicId, SourceChunkId, Content, Type, Difficulty, Explanation) VALUES (16, 8, 8, 16, N'v(t) = 6t + 2 m/s với t tính theo giây. Vận tốc lúc t = 2 là bao nhiêu?', N'MultipleChoice', 1, N'Thay t bằng 2 được 14 m/s.');
INSERT INTO Questions (QuestionId, QuizId, TopicId, SourceChunkId, Content, Type, Difficulty, Explanation) VALUES (17, 9, 9, 17, N'Câu nào đề nghị đổi lịch một cách lịch sự?', N'MultipleChoice', 1, N'Could we mở đầu lời đề nghị hợp tác.');
INSERT INTO Questions (QuestionId, QuizId, TopicId, SourceChunkId, Content, Type, Difficulty, Explanation) VALUES (18, 9, 9, 18, N'If Thursday ___ not work for you, I can meet on Friday.', N'MultipleChoice', 2, N'Thursday là chủ ngữ số ít nên dùng does.');
INSERT INTO Questions (QuestionId, QuizId, TopicId, SourceChunkId, Content, Type, Difficulty, Explanation) VALUES (19, 10, 10, 19, N'48 trên 1200 phiên có đơn hàng. Tỷ lệ chuyển đổi là bao nhiêu?', N'MultipleChoice', 1, N'48/1200 × 100 = 4%.');
INSERT INTO Questions (QuestionId, QuizId, TopicId, SourceChunkId, Content, Type, Difficulty, Explanation) VALUES (20, 10, 10, 20, N'Chi 2,4 triệu đồng cho 48 đơn, trung bình mỗi đơn tốn bao nhiêu?', N'MultipleChoice', 2, N'2.400.000 chia 48 bằng 50.000.');
INSERT INTO Questions (QuestionId, QuizId, TopicId, SourceChunkId, Content, Type, Difficulty, Explanation) VALUES (21, 11, 11, 21, N'Với a = [1, 2], b = a rồi b.append(3), a có giá trị nào?', N'MultipleChoice', 1, N'Hai tên trỏ đến cùng danh sách.');
INSERT INTO Questions (QuestionId, QuizId, TopicId, SourceChunkId, Content, Type, Difficulty, Explanation) VALUES (22, 11, 11, 22, N'Hàm nào tạo bản sao sâu một danh sách lồng nhau trong Python?', N'MultipleChoice', 2, N'deepcopy sao chép đệ quy các danh sách con.');
INSERT INTO Questions (QuestionId, QuizId, TopicId, SourceChunkId, Content, Type, Difficulty, Explanation) VALUES (23, 12, 12, 23, N'Công thức lãi kép sau n kỳ với vốn P và lãi suất mỗi kỳ r là gì?', N'MultipleChoice', 2, N'Mỗi kỳ nhân số dư với 1 + r.');
INSERT INTO Questions (QuestionId, QuizId, TopicId, SourceChunkId, Content, Type, Difficulty, Explanation) VALUES (24, 12, 12, 24, N'Gửi 10 triệu, lãi 6% mỗi năm, nhập lãi hằng năm. Sau hai năm thu về bao nhiêu?', N'MultipleChoice', 2, N'10.000.000 × 1,06² = 11.236.000.');

SET IDENTITY_INSERT Questions OFF;
GO

-- Data for QuestionOptions (96 rows)
SET IDENTITY_INSERT QuestionOptions ON;
GO
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (1, 1, N'ORDER BY', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (2, 1, N'WHERE', 1);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (3, 1, N'HAVING', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (4, 1, N'DISTINCT', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (5, 2, N'WHERE', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (6, 2, N'JOIN', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (7, 2, N'HAVING', 1);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (8, 2, N'TOP', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (9, 3, N'Peek', 1);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (10, 3, N'Pop', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (11, 3, N'Push', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (12, 3, N'Clear', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (13, 4, N'AB', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (14, 4, N'B', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (15, 4, N'Chuỗi rỗng', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (16, 4, N'A', 1);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (17, 5, N'40 người', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (18, 5, N'10 người', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (19, 5, N'16 người', 1);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (20, 5, N'24 người', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (21, 6, N'25%', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (22, 6, N'62,5%', 1);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (23, 6, N'40%', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (24, 6, N'37,5%', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (25, 7, N'Co giãn nhiều', 1);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (26, 7, N'Co giãn đơn vị', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (27, 7, N'Hoàn toàn không co giãn', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (28, 7, N'Co giãn ít', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (29, 8, N'Tăng 5%', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (30, 8, N'Giảm 5%', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (31, 8, N'Tăng 4,5%', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (32, 8, N'Giảm 5,5%', 1);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (33, 9, N'submit', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (34, 9, N'have submitted', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (35, 9, N'submitted', 1);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (36, 9, N'am submitting', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (37, 10, N'since', 1);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (38, 10, N'for', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (39, 10, N'during', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (40, 10, N'until', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (41, 11, N'204', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (42, 11, N'201', 1);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (43, 11, N'301', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (44, 11, N'409', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (45, 12, N'401', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (46, 12, N'200', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (47, 12, N'403', 1);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (48, 12, N'503', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (49, 13, N'Tập kiểm thử cuối', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (50, 13, N'Tập validation', 1);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (51, 13, N'Toàn bộ dữ liệu', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (52, 13, N'Tập chưa gán nhãn', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (53, 14, N'Tập huấn luyện', 1);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (54, 14, N'Tập test', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (55, 14, N'Tập validation', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (56, 14, N'Cả ba tập', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (57, 15, N'3t + 2', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (58, 15, N'6t', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (59, 15, N'6t + 2', 1);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (60, 15, N'3t²', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (61, 16, N'6 m/s', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (62, 16, N'8 m/s', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (63, 16, N'12 m/s', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (64, 16, N'14 m/s', 1);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (65, 17, N'Move it now.', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (66, 17, N'Could we move our meeting to Thursday?', 1);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (67, 17, N'You must change it.', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (68, 17, N'Thursday is mandatory.', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (69, 18, N'does', 1);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (70, 18, N'do', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (71, 18, N'is', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (72, 18, N'are', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (73, 19, N'0,4%', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (74, 19, N'2,5%', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (75, 19, N'4%', 1);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (76, 19, N'40%', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (77, 20, N'5.000 đồng', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (78, 20, N'50.000 đồng', 1);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (79, 20, N'500.000 đồng', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (80, 20, N'115.200 đồng', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (81, 21, N'[1, 2]', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (82, 21, N'[3]', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (83, 21, N'None', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (84, 21, N'[1, 2, 3]', 1);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (85, 22, N'list.copy', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (86, 22, N'copy.copy', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (87, 22, N'copy.deepcopy', 1);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (88, 22, N'list.append', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (89, 23, N'P × (1 + r)^n', 1);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (90, 23, N'P × (1 + nr)', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (91, 23, N'P + r^n', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (92, 23, N'P × n × r', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (93, 24, N'11.200.000 đồng', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (94, 24, N'11.236.000 đồng', 1);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (95, 24, N'10.600.000 đồng', 0);
INSERT INTO QuestionOptions (OptionId, QuestionId, Content, IsCorrect) VALUES (96, 24, N'12.000.000 đồng', 0);

SET IDENTITY_INSERT QuestionOptions OFF;
GO

-- Data for Attempts (14 rows)
SET IDENTITY_INSERT Attempts ON;
GO
INSERT INTO Attempts (AttemptId, QuizId, Score, StartedAt, SubmittedAt) VALUES (1, 1, 5, '2026-06-19 07:10:00', '2026-06-19 07:12:00');
INSERT INTO Attempts (AttemptId, QuizId, Score, StartedAt, SubmittedAt) VALUES (2, 2, 10, '2026-07-15 08:21:00', '2026-07-15 08:22:00');
INSERT INTO Attempts (AttemptId, QuizId, Score, StartedAt, SubmittedAt) VALUES (3, 3, 5, '2026-08-20 03:09:00', '2026-08-20 03:11:00');
INSERT INTO Attempts (AttemptId, QuizId, Score, StartedAt, SubmittedAt) VALUES (4, 4, 5, '2026-09-04 04:23:00', '2026-09-04 04:25:00');
INSERT INTO Attempts (AttemptId, QuizId, Score, StartedAt, SubmittedAt) VALUES (5, 5, 10, '2026-09-16 09:13:00', '2026-09-16 09:15:00');
INSERT INTO Attempts (AttemptId, QuizId, Score, StartedAt, SubmittedAt) VALUES (6, 6, 5, '2026-09-24 11:31:00', '2026-09-24 11:32:00');
INSERT INTO Attempts (AttemptId, QuizId, Score, StartedAt, SubmittedAt) VALUES (7, 7, 10, '2026-10-05 13:05:00', '2026-10-05 13:07:00');
INSERT INTO Attempts (AttemptId, QuizId, Score, StartedAt, SubmittedAt) VALUES (8, 8, 10, '2026-10-14 15:15:00', '2026-10-14 15:17:00');
INSERT INTO Attempts (AttemptId, QuizId, Score, StartedAt, SubmittedAt) VALUES (9, 9, 5, '2026-11-02 12:22:00', '2026-11-02 12:24:00');
INSERT INTO Attempts (AttemptId, QuizId, Score, StartedAt, SubmittedAt) VALUES (10, 10, 10, '2026-11-06 07:21:00', '2026-11-06 07:23:00');
INSERT INTO Attempts (AttemptId, QuizId, Score, StartedAt, SubmittedAt) VALUES (11, 11, 5, '2026-11-19 05:39:00', '2026-11-19 05:40:00');
INSERT INTO Attempts (AttemptId, QuizId, Score, StartedAt, SubmittedAt) VALUES (12, 12, 5, '2026-12-13 09:08:00', '2026-12-13 09:11:00');
INSERT INTO Attempts (AttemptId, QuizId, Score, StartedAt, SubmittedAt) VALUES (13, 1, 10, '2026-06-22 12:30:00', '2026-06-22 12:31:00');
INSERT INTO Attempts (AttemptId, QuizId, Score, StartedAt, SubmittedAt) VALUES (14, 12, 10, '2026-12-18 06:21:00', '2026-12-18 06:23:00');

SET IDENTITY_INSERT Attempts OFF;
GO

-- Data for AttemptAnswers (28 rows)
SET IDENTITY_INSERT AttemptAnswers ON;
GO
INSERT INTO AttemptAnswers (AttemptAnswerId, AttemptId, QuestionId, IsCorrect, Score, TimeSpentSeconds, AiFeedback) VALUES (1, 1, 1, 1, 5, 23, N'Bạn đã lọc đúng trước khi nhóm.');
INSERT INTO AttemptAnswers (AttemptAnswerId, AttemptId, QuestionId, IsCorrect, Score, TimeSpentSeconds, AiFeedback) VALUES (2, 1, 2, 0, 0, 42, N'SUM được tính sau WHERE. Hãy thử HAVING.');
INSERT INTO AttemptAnswers (AttemptAnswerId, AttemptId, QuestionId, IsCorrect, Score, TimeSpentSeconds, AiFeedback) VALUES (3, 2, 3, 1, 5, 14, N'Peek chỉ đọc phần tử trên cùng.');
INSERT INTO AttemptAnswers (AttemptAnswerId, AttemptId, QuestionId, IsCorrect, Score, TimeSpentSeconds, AiFeedback) VALUES (4, 2, 4, 1, 5, 19, N'B vào sau nên được hủy trước.');
INSERT INTO AttemptAnswers (AttemptAnswerId, AttemptId, QuestionId, IsCorrect, Score, TimeSpentSeconds, AiFeedback) VALUES (5, 3, 5, 0, 0, 38, N'Đã biết học Python nên chỉ còn 16 bạn để xét.');
INSERT INTO AttemptAnswers (AttemptAnswerId, AttemptId, QuestionId, IsCorrect, Score, TimeSpentSeconds, AiFeedback) VALUES (6, 3, 6, 1, 5, 32, N'Tỷ lệ 10 trên 16 đã được đổi sang phần trăm đúng.');
INSERT INTO AttemptAnswers (AttemptAnswerId, AttemptId, QuestionId, IsCorrect, Score, TimeSpentSeconds, AiFeedback) VALUES (7, 4, 7, 1, 5, 29, N'Bạn đã so sánh độ lớn với 1.');
INSERT INTO AttemptAnswers (AttemptAnswerId, AttemptId, QuestionId, IsCorrect, Score, TimeSpentSeconds, AiFeedback) VALUES (8, 4, 8, 0, 0, 52, N'Hãy nhân hai hệ số thay vì cộng phần trăm.');
INSERT INTO AttemptAnswers (AttemptAnswerId, AttemptId, QuestionId, IsCorrect, Score, TimeSpentSeconds, AiFeedback) VALUES (9, 5, 9, 1, 5, 18, N'Bạn đã nhận ra mốc yesterday.');
INSERT INTO AttemptAnswers (AttemptAnswerId, AttemptId, QuestionId, IsCorrect, Score, TimeSpentSeconds, AiFeedback) VALUES (10, 5, 10, 1, 5, 21, N'Since đi với năm bắt đầu.');
INSERT INTO AttemptAnswers (AttemptAnswerId, AttemptId, QuestionId, IsCorrect, Score, TimeSpentSeconds, AiFeedback) VALUES (11, 6, 11, 1, 5, 12, N'201 báo tài nguyên đã được tạo.');
INSERT INTO AttemptAnswers (AttemptAnswerId, AttemptId, QuestionId, IsCorrect, Score, TimeSpentSeconds, AiFeedback) VALUES (12, 6, 12, 0, 0, 26, N'Tài khoản đã xác thực nên cần phân biệt 403 với 401.');
INSERT INTO AttemptAnswers (AttemptAnswerId, AttemptId, QuestionId, IsCorrect, Score, TimeSpentSeconds, AiFeedback) VALUES (13, 7, 13, 1, 5, 33, N'Tập test vẫn được giữ riêng.');
INSERT INTO AttemptAnswers (AttemptAnswerId, AttemptId, QuestionId, IsCorrect, Score, TimeSpentSeconds, AiFeedback) VALUES (14, 7, 14, 1, 5, 40, N'Chuẩn hóa đúng giúp tránh rò rỉ.');
INSERT INTO AttemptAnswers (AttemptAnswerId, AttemptId, QuestionId, IsCorrect, Score, TimeSpentSeconds, AiFeedback) VALUES (15, 8, 15, 1, 5, 28, N'Bạn đã lấy đạo hàm cả hai số hạng.');
INSERT INTO AttemptAnswers (AttemptAnswerId, AttemptId, QuestionId, IsCorrect, Score, TimeSpentSeconds, AiFeedback) VALUES (16, 8, 16, 1, 5, 17, N'Thay đúng t = 2.');
INSERT INTO AttemptAnswers (AttemptAnswerId, AttemptId, QuestionId, IsCorrect, Score, TimeSpentSeconds, AiFeedback) VALUES (17, 9, 17, 1, 5, 25, N'Lời đề nghị đã đủ lịch sự.');
INSERT INTO AttemptAnswers (AttemptAnswerId, AttemptId, QuestionId, IsCorrect, Score, TimeSpentSeconds, AiFeedback) VALUES (18, 9, 18, 0, 0, 30, N'Thursday là chủ ngữ số ít.');
INSERT INTO AttemptAnswers (AttemptAnswerId, AttemptId, QuestionId, IsCorrect, Score, TimeSpentSeconds, AiFeedback) VALUES (19, 10, 19, 1, 5, 37, N'Bạn đã đổi tỷ số ra phần trăm.');
INSERT INTO AttemptAnswers (AttemptAnswerId, AttemptId, QuestionId, IsCorrect, Score, TimeSpentSeconds, AiFeedback) VALUES (20, 10, 20, 1, 5, 34, N'Chi phí đã được chia đều cho 48 đơn.');
INSERT INTO AttemptAnswers (AttemptAnswerId, AttemptId, QuestionId, IsCorrect, Score, TimeSpentSeconds, AiFeedback) VALUES (21, 11, 21, 1, 5, 22, N'Bạn nhận ra hai tên cùng trỏ một đối tượng.');
INSERT INTO AttemptAnswers (AttemptAnswerId, AttemptId, QuestionId, IsCorrect, Score, TimeSpentSeconds, AiFeedback) VALUES (22, 11, 22, 0, 0, 26, N'copy.copy vẫn giữ tham chiếu tới danh sách con.');
INSERT INTO AttemptAnswers (AttemptAnswerId, AttemptId, QuestionId, IsCorrect, Score, TimeSpentSeconds, AiFeedback) VALUES (23, 12, 23, 1, 5, 30, N'Bạn đã dùng đúng số kỳ làm số mũ.');
INSERT INTO AttemptAnswers (AttemptAnswerId, AttemptId, QuestionId, IsCorrect, Score, TimeSpentSeconds, AiFeedback) VALUES (24, 12, 24, 0, 0, 71, N'Bạn đang tính lãi đơn. Năm thứ hai tính trên 10,6 triệu.');
INSERT INTO AttemptAnswers (AttemptAnswerId, AttemptId, QuestionId, IsCorrect, Score, TimeSpentSeconds, AiFeedback) VALUES (25, 13, 1, 1, 5, 16, N'Bạn chọn đúng điều kiện theo dòng.');
INSERT INTO AttemptAnswers (AttemptAnswerId, AttemptId, QuestionId, IsCorrect, Score, TimeSpentSeconds, AiFeedback) VALUES (26, 13, 2, 1, 5, 25, N'Bạn đã sửa được lỗi lọc tổng ở lần trước.');
INSERT INTO AttemptAnswers (AttemptAnswerId, AttemptId, QuestionId, IsCorrect, Score, TimeSpentSeconds, AiFeedback) VALUES (27, 14, 23, 1, 5, 32, N'Công thức phản ánh đủ hai lần nhập lãi.');
INSERT INTO AttemptAnswers (AttemptAnswerId, AttemptId, QuestionId, IsCorrect, Score, TimeSpentSeconds, AiFeedback) VALUES (28, 14, 24, 1, 5, 42, N'Kết quả đã bao gồm 36.000 đồng lãi trên lãi.');

SET IDENTITY_INSERT AttemptAnswers OFF;
GO

-- Data for AttemptChoices (28 rows)
INSERT INTO AttemptChoices (AttemptAnswerId, SelectedOptionId) VALUES (1, 2);
INSERT INTO AttemptChoices (AttemptAnswerId, SelectedOptionId) VALUES (2, 5);
INSERT INTO AttemptChoices (AttemptAnswerId, SelectedOptionId) VALUES (3, 9);
INSERT INTO AttemptChoices (AttemptAnswerId, SelectedOptionId) VALUES (4, 16);
INSERT INTO AttemptChoices (AttemptAnswerId, SelectedOptionId) VALUES (5, 17);
INSERT INTO AttemptChoices (AttemptAnswerId, SelectedOptionId) VALUES (6, 22);
INSERT INTO AttemptChoices (AttemptAnswerId, SelectedOptionId) VALUES (7, 25);
INSERT INTO AttemptChoices (AttemptAnswerId, SelectedOptionId) VALUES (8, 30);
INSERT INTO AttemptChoices (AttemptAnswerId, SelectedOptionId) VALUES (9, 35);
INSERT INTO AttemptChoices (AttemptAnswerId, SelectedOptionId) VALUES (10, 37);
INSERT INTO AttemptChoices (AttemptAnswerId, SelectedOptionId) VALUES (11, 42);
INSERT INTO AttemptChoices (AttemptAnswerId, SelectedOptionId) VALUES (12, 45);
INSERT INTO AttemptChoices (AttemptAnswerId, SelectedOptionId) VALUES (13, 50);
INSERT INTO AttemptChoices (AttemptAnswerId, SelectedOptionId) VALUES (14, 53);
INSERT INTO AttemptChoices (AttemptAnswerId, SelectedOptionId) VALUES (15, 59);
INSERT INTO AttemptChoices (AttemptAnswerId, SelectedOptionId) VALUES (16, 64);
INSERT INTO AttemptChoices (AttemptAnswerId, SelectedOptionId) VALUES (17, 66);
INSERT INTO AttemptChoices (AttemptAnswerId, SelectedOptionId) VALUES (18, 70);
INSERT INTO AttemptChoices (AttemptAnswerId, SelectedOptionId) VALUES (19, 75);
INSERT INTO AttemptChoices (AttemptAnswerId, SelectedOptionId) VALUES (20, 78);
INSERT INTO AttemptChoices (AttemptAnswerId, SelectedOptionId) VALUES (21, 84);
INSERT INTO AttemptChoices (AttemptAnswerId, SelectedOptionId) VALUES (22, 86);
INSERT INTO AttemptChoices (AttemptAnswerId, SelectedOptionId) VALUES (23, 89);
INSERT INTO AttemptChoices (AttemptAnswerId, SelectedOptionId) VALUES (24, 93);
INSERT INTO AttemptChoices (AttemptAnswerId, SelectedOptionId) VALUES (25, 2);
INSERT INTO AttemptChoices (AttemptAnswerId, SelectedOptionId) VALUES (26, 7);
INSERT INTO AttemptChoices (AttemptAnswerId, SelectedOptionId) VALUES (27, 89);
INSERT INTO AttemptChoices (AttemptAnswerId, SelectedOptionId) VALUES (28, 94);

-- Data for QuestionReports (5 rows)
SET IDENTITY_INSERT QuestionReports ON;
GO
INSERT INTO QuestionReports (ReportId, QuestionId, Reason, Status, CreatedAt) VALUES (1, 2, N'Nên thêm ví dụ có cả WHERE và HAVING để thấy thứ tự lọc.', N'Pending', '2026-06-20');
INSERT INTO QuestionReports (ReportId, QuestionId, Reason, Status, CreatedAt) VALUES (2, 8, N'Xin ghi rõ doanh thu được so với mức trước khi tăng giá.', N'Pending', '2026-09-05');
INSERT INTO QuestionReports (ReportId, QuestionId, Reason, Status, CreatedAt) VALUES (3, 12, N'Mong có thêm tình huống token hết hạn để so sánh 401 và 403.', N'Pending', '2026-09-25');
INSERT INTO QuestionReports (ReportId, QuestionId, Reason, Status, CreatedAt) VALUES (4, 22, N'Có thể thêm ví dụ danh sách hai chiều trong lời giải không?', N'Pending', '2026-11-20');
INSERT INTO QuestionReports (ReportId, QuestionId, Reason, Status, CreatedAt) VALUES (5, 24, N'Nên ghi rõ giả định không có phí rút tiền.', N'Pending', '2026-12-14');

SET IDENTITY_INSERT QuestionReports OFF;
GO

-- Data for Conversations (12 rows)
SET IDENTITY_INSERT Conversations ON;
GO
INSERT INTO Conversations (ConversationId, DocumentId, Title, CreatedAt) VALUES (1, 1, N'Nên lọc tổng ở đâu?', '2026-06-19 07:14:00');
INSERT INTO Conversations (ConversationId, DocumentId, Title, CreatedAt) VALUES (2, 2, N'Undo và Redo', '2026-07-15 08:23:00');
INSERT INTO Conversations (ConversationId, DocumentId, Title, CreatedAt) VALUES (3, 3, N'Mẫu số có thay đổi không?', '2026-08-20 03:12:00');
INSERT INTO Conversations (ConversationId, DocumentId, Title, CreatedAt) VALUES (4, 4, N'Vì sao không giảm đúng 5%?', '2026-09-04 04:26:00');
INSERT INTO Conversations (ConversationId, DocumentId, Title, CreatedAt) VALUES (5, 5, N'Phân biệt since và for', '2026-09-16 09:16:00');
INSERT INTO Conversations (ConversationId, DocumentId, Title, CreatedAt) VALUES (6, 6, N'Đăng nhập rồi vẫn bị chặn', '2026-09-24 11:33:00');
INSERT INTO Conversations (ConversationId, DocumentId, Title, CreatedAt) VALUES (7, 7, N'Chuẩn hóa trước hay sau khi chia tập?', '2026-10-05 13:08:00');
INSERT INTO Conversations (ConversationId, DocumentId, Title, CreatedAt) VALUES (8, 8, N'Gia tốc của xe', '2026-10-14 15:18:00');
INSERT INTO Conversations (ConversationId, DocumentId, Title, CreatedAt) VALUES (9, 9, N'Cách đưa ra lịch dự phòng', '2026-11-02 12:25:00');
INSERT INTO Conversations (ConversationId, DocumentId, Title, CreatedAt) VALUES (10, 10, N'Ngân sách quảng cáo', '2026-11-06 07:24:00');
INSERT INTO Conversations (ConversationId, DocumentId, Title, CreatedAt) VALUES (11, 11, N'Khi nào cần deepcopy?', '2026-11-19 05:41:00');
INSERT INTO Conversations (ConversationId, DocumentId, Title, CreatedAt) VALUES (12, 12, N'Lãi trên lãi đến từ đâu?', '2026-12-13 09:12:00');

SET IDENTITY_INSERT Conversations OFF;
GO

-- Data for Messages (24 rows)
SET IDENTITY_INSERT Messages ON;
GO
INSERT INTO Messages (MessageId, ConversationId, Sender, Content, CreatedAt) VALUES (1, 1, N'User', N'Mỗi hóa đơn chỉ 600 nghìn nhưng khách mua hai lần thì sao?', '2026-06-19 07:14:00');
INSERT INTO Messages (MessageId, ConversationId, Sender, Content, CreatedAt) VALUES (2, 1, N'AI', N'Gom hai dòng theo CustomerId rồi lọc bằng HAVING SUM(Amount) > 1000000. Tổng 1,2 triệu nên khách này được giữ lại.', '2026-06-19 07:15:00');
INSERT INTO Messages (MessageId, ConversationId, Sender, Content, CreatedAt) VALUES (3, 2, N'User', N'Tại sao Redo cần lưu thao tác vừa hủy?', '2026-07-15 08:23:00');
INSERT INTO Messages (MessageId, ConversationId, Sender, Content, CreatedAt) VALUES (4, 2, N'AI', N'Sau khi hủy B, văn bản chỉ còn A. Lưu thao tác vừa hủy cho phép Redo thêm B trở lại mà không phải gõ lại.', '2026-07-15 08:24:00');
INSERT INTO Messages (MessageId, ConversationId, Sender, Content, CreatedAt) VALUES (5, 3, N'User', N'Sao không lấy 10 chia 40?', '2026-08-20 03:12:00');
INSERT INTO Messages (MessageId, ConversationId, Sender, Content, CreatedAt) VALUES (6, 3, N'AI', N'10/40 trả lời câu hỏi chọn ngẫu nhiên từ toàn lớp. Khi đã biết bạn đó học Python, chỉ 16 người còn phù hợp nên dùng 10/16.', '2026-08-20 03:13:00');
INSERT INTO Messages (MessageId, ConversationId, Sender, Content, CreatedAt) VALUES (7, 4, N'User', N'Em lấy 5 trừ 10 ra âm 5 có đúng không?', '2026-09-04 04:26:00');
INSERT INTO Messages (MessageId, ConversationId, Sender, Content, CreatedAt) VALUES (8, 4, N'AI', N'Đó là xấp xỉ. Nếu ban đầu doanh thu là 100, tăng giá 5% rồi nhân với 90% lượng bán còn lại sẽ được 94,5.', '2026-09-04 04:27:00');
INSERT INTO Messages (MessageId, ConversationId, Sender, Content, CreatedAt) VALUES (9, 5, N'User', N'Dùng for 2021 được không nếu muốn nói từ năm 2021?', '2026-09-16 09:16:00');
INSERT INTO Messages (MessageId, ConversationId, Sender, Content, CreatedAt) VALUES (10, 5, N'AI', N'Hãy dùng since 2021 cho mốc bắt đầu. Với khoảng thời gian, bạn có thể nói for five years.', '2026-09-16 09:17:00');
INSERT INTO Messages (MessageId, ConversationId, Sender, Content, CreatedAt) VALUES (11, 6, N'User', N'Tôi đăng nhập thành công rồi mà trang quản trị báo 403.', '2026-09-24 11:33:00');
INSERT INTO Messages (MessageId, ConversationId, Sender, Content, CreatedAt) VALUES (12, 6, N'AI', N'Đăng nhập xác nhận danh tính. Trang quản trị còn kiểm tra quyền, vì vậy tài khoản thường vẫn có thể nhận 403.', '2026-09-24 11:34:00');
INSERT INTO Messages (MessageId, ConversationId, Sender, Content, CreatedAt) VALUES (13, 7, N'User', N'Em chỉ tính trung bình toàn bộ dữ liệu, chưa dùng nhãn. Vẫn bị rò rỉ à?', '2026-10-05 13:08:00');
INSERT INTO Messages (MessageId, ConversationId, Sender, Content, CreatedAt) VALUES (14, 7, N'AI', N'Có. Trung bình đã chứa thông tin về phân phối tập kiểm thử. Hãy chia tập trước và tính trung bình trên tập huấn luyện.', '2026-10-05 13:09:00');
INSERT INTO Messages (MessageId, ConversationId, Sender, Content, CreatedAt) VALUES (15, 8, N'User', N'Vận tốc tăng theo thời gian thì gia tốc có tăng không?', '2026-10-14 15:18:00');
INSERT INTO Messages (MessageId, ConversationId, Sender, Content, CreatedAt) VALUES (16, 8, N'AI', N'Ở đây v = 6t + 2 tăng đều. Mỗi giây vận tốc tăng 6 m/s nên gia tốc giữ ở 6 m/s².', '2026-10-14 15:19:00');
INSERT INTO Messages (MessageId, ConversationId, Sender, Content, CreatedAt) VALUES (17, 9, N'User', N'Viết giúp mình một câu đề xuất chiều thứ Sáu nếu thứ Năm bận.', '2026-11-02 12:25:00');
INSERT INTO Messages (MessageId, ConversationId, Sender, Content, CreatedAt) VALUES (18, 9, N'AI', N'If Thursday does not work for you, I can also meet on Friday afternoon.', '2026-11-02 12:26:00');
INSERT INTO Messages (MessageId, ConversationId, Sender, Content, CreatedAt) VALUES (19, 10, N'User', N'Nếu giữ chi phí mỗi đơn và muốn có 60 đơn thì dự kiến chi bao nhiêu?', '2026-11-06 07:24:00');
INSERT INTO Messages (MessageId, ConversationId, Sender, Content, CreatedAt) VALUES (20, 10, N'AI', N'Giả sử chi phí giữ ở 50.000 đồng mỗi đơn, ngân sách dự kiến là 60 × 50.000 = 3 triệu đồng.', '2026-11-06 07:25:00');
INSERT INTO Messages (MessageId, ConversationId, Sender, Content, CreatedAt) VALUES (21, 11, N'User', N'Tại sao sửa b[0][0] sau khi copy vẫn làm a thay đổi?', '2026-11-19 05:41:00');
INSERT INTO Messages (MessageId, ConversationId, Sender, Content, CreatedAt) VALUES (22, 11, N'AI', N'Bản sao nông vẫn chia sẻ danh sách con ở vị trí 0. Nếu cần hai danh sách con độc lập, hãy thử copy.deepcopy(a).', '2026-11-19 05:42:00');
INSERT INTO Messages (MessageId, ConversationId, Sender, Content, CreatedAt) VALUES (23, 12, N'User', N'Khoản chênh 36 nghìn là gì?', '2026-12-13 09:12:00');
INSERT INTO Messages (MessageId, ConversationId, Sender, Content, CreatedAt) VALUES (24, 12, N'AI', N'Năm đầu sinh 600.000 đồng tiền lãi. Năm thứ hai riêng phần đó sinh thêm 600.000 × 6% = 36.000 đồng.', '2026-12-13 09:13:00');

SET IDENTITY_INSERT Messages OFF;
GO

-- Data for Citations (14 rows)
INSERT INTO Citations (MessageId, ChunkId) VALUES (2, 2);
INSERT INTO Citations (MessageId, ChunkId) VALUES (4, 4);
INSERT INTO Citations (MessageId, ChunkId) VALUES (6, 5);
INSERT INTO Citations (MessageId, ChunkId) VALUES (6, 6);
INSERT INTO Citations (MessageId, ChunkId) VALUES (8, 8);
INSERT INTO Citations (MessageId, ChunkId) VALUES (10, 10);
INSERT INTO Citations (MessageId, ChunkId) VALUES (12, 12);
INSERT INTO Citations (MessageId, ChunkId) VALUES (14, 14);
INSERT INTO Citations (MessageId, ChunkId) VALUES (16, 16);
INSERT INTO Citations (MessageId, ChunkId) VALUES (18, 18);
INSERT INTO Citations (MessageId, ChunkId) VALUES (20, 20);
INSERT INTO Citations (MessageId, ChunkId) VALUES (22, 22);
INSERT INTO Citations (MessageId, ChunkId) VALUES (24, 23);
INSERT INTO Citations (MessageId, ChunkId) VALUES (24, 24);

-- Data for Summaries (12 rows)
SET IDENTITY_INSERT Summaries ON;
GO
INSERT INTO Summaries (SummaryId, DocumentId, Level, Content, CreatedAt) VALUES (1, 1, N'Short', N'Lọc hóa đơn đã thu bằng WHERE, gom theo khách hàng rồi dùng HAVING để kiểm tra tổng.', '2026-06-20');
INSERT INTO Summaries (SummaryId, DocumentId, Level, Content, CreatedAt) VALUES (2, 2, N'Short', N'Stack lấy phần tử mới nhất trước. Peek chỉ xem, Pop lấy ra. Undo và Redo có thể dùng hai stack.', '2026-07-14');
INSERT INTO Summaries (SummaryId, DocumentId, Level, Content, CreatedAt) VALUES (3, 3, N'Short', N'Điều kiện học Python thu hẹp mẫu từ 40 xuống 16. Xác suất học SQL trong nhóm này bằng 62,5%.', '2026-08-19');
INSERT INTO Summaries (SummaryId, DocumentId, Level, Content, CreatedAt) VALUES (4, 4, N'Short', N'Khi cầu co giãn nhiều, tăng giá có thể làm giảm doanh thu. Trong ví dụ, doanh thu giảm 5,5%.', '2026-09-04');
INSERT INTO Summaries (SummaryId, DocumentId, Level, Content, CreatedAt) VALUES (5, 5, N'Short', N'Dùng quá khứ đơn với yesterday. Dùng hiện tại hoàn thành với tình huống còn kéo dài, since cho mốc và for cho khoảng.', '2026-09-15');
INSERT INTO Summaries (SummaryId, DocumentId, Level, Content, CreatedAt) VALUES (6, 6, N'Short', N'201 báo tạo thành công, 204 thành công không có nội dung. 401 liên quan xác thực, 403 liên quan từ chối truy cập.', '2026-09-24');
INSERT INTO Summaries (SummaryId, DocumentId, Level, Content, CreatedAt) VALUES (7, 7, N'Short', N'Tách dữ liệu trước khi chuẩn hóa. Huấn luyện để khớp tham số, validation để chọn cấu hình, test để đánh giá cuối.', '2026-10-05');
INSERT INTO Summaries (SummaryId, DocumentId, Level, Content, CreatedAt) VALUES (8, 8, N'Short', N'Từ vị trí lấy đạo hàm ra vận tốc. Lấy thêm một đạo hàm được gia tốc không đổi 6 m/s².', '2026-10-13');
INSERT INTO Summaries (SummaryId, DocumentId, Level, Content, CreatedAt) VALUES (9, 9, N'Short', N'Nêu lý do ngắn gọn, đề xuất ngày mới, đưa lựa chọn dự phòng và xin xác nhận.', '2026-11-01');
INSERT INTO Summaries (SummaryId, DocumentId, Level, Content, CreatedAt) VALUES (10, 10, N'Short', N'Chiến dịch có tỷ lệ chuyển đổi 4% và chi phí 50.000 đồng cho mỗi đơn hàng.', '2026-11-05');
INSERT INTO Summaries (SummaryId, DocumentId, Level, Content, CreatedAt) VALUES (11, 11, N'Short', N'Phép gán chia sẻ danh sách. Sao chép nông tách lớp ngoài. Sao chép sâu tách cả các danh sách con.', '2026-11-19');
INSERT INTO Summaries (SummaryId, DocumentId, Level, Content, CreatedAt) VALUES (12, 12, N'Short', N'Nhập lãi hằng năm giúp 10 triệu đồng tăng lên 11.236.000 đồng sau hai năm ở mức 6%.', '2026-12-12');

SET IDENTITY_INSERT Summaries OFF;
GO

-- Data for Videos (6 rows)
SET IDENTITY_INSERT Videos ON;
GO
INSERT INTO Videos (VideoId, DocumentId, Script, Status, CreatedAt) VALUES (1, 1, N'Hiện hai hóa đơn mỗi đơn 600.000 đồng. Gom chúng theo khách hàng. Tô sáng tổng 1,2 triệu khi áp dụng HAVING.', N'Draft', '2026-12-04');
INSERT INTO Videos (VideoId, DocumentId, Script, Status, CreatedAt) VALUES (2, 3, N'Vẽ 40 chấm. Khoanh 16 chấm học Python rồi tô màu 10 chấm học SQL trong nhóm. Hiện tỷ số 10/16.', N'Draft', '2026-12-08');
INSERT INTO Videos (VideoId, DocumentId, Script, Status, CreatedAt) VALUES (3, 6, N'Minh họa một người quên thẻ rồi một người có thẻ nhưng vào sai phòng. Ghép từng cảnh với 401 và 403.', N'Draft', '2026-12-09');
INSERT INTO Videos (VideoId, DocumentId, Script, Status, CreatedAt) VALUES (4, 9, N'Đọc lời đề nghị đổi lịch, dừng hai giây để người xem chọn ngày, sau đó đọc phương án dự phòng.', N'Draft', '2026-12-12');
INSERT INTO Videos (VideoId, DocumentId, Script, Status, CreatedAt) VALUES (5, 11, N'Vẽ hai mũi tên a và b cùng trỏ vào danh sách. Thêm số 3 qua b rồi hiển thị giá trị a.', N'Draft', '2026-12-14');
INSERT INTO Videos (VideoId, DocumentId, Script, Status, CreatedAt) VALUES (6, 12, N'Vẽ hai cột số dư cuối năm. Tách 36.000 đồng ở cột thứ hai và giải thích phần lãi sinh thêm.', N'Draft', '2026-12-20');

SET IDENTITY_INSERT Videos OFF;
GO

-- Data for Vocabularies (16 rows)
SET IDENTITY_INSERT Vocabularies ON;
GO
INSERT INTO Vocabularies (VocabularyId, DocumentId, Word, Meaning, Example) VALUES (1, 1, N'aggregate', N'tổng hợp', N'SUM is an aggregate function.');
INSERT INTO Vocabularies (VocabularyId, DocumentId, Word, Meaning, Example) VALUES (2, 2, N'stack', N'ngăn xếp', N'Push the item onto the stack.');
INSERT INTO Vocabularies (VocabularyId, DocumentId, Word, Meaning, Example) VALUES (3, 3, N'conditional probability', N'xác suất có điều kiện', N'The new information changes the conditional probability.');
INSERT INTO Vocabularies (VocabularyId, DocumentId, Word, Meaning, Example) VALUES (4, 4, N'elasticity', N'độ co giãn', N'The price elasticity of demand is negative in this example.');
INSERT INTO Vocabularies (VocabularyId, DocumentId, Word, Meaning, Example) VALUES (5, 5, N'submit', N'nộp', N'I submitted the report yesterday.');
INSERT INTO Vocabularies (VocabularyId, DocumentId, Word, Meaning, Example) VALUES (6, 5, N'duration', N'khoảng thời gian', N'For describes a duration.');
INSERT INTO Vocabularies (VocabularyId, DocumentId, Word, Meaning, Example) VALUES (7, 6, N'forbidden', N'bị cấm', N'Access to this page is forbidden.');
INSERT INTO Vocabularies (VocabularyId, DocumentId, Word, Meaning, Example) VALUES (8, 7, N'data leakage', N'rò rỉ dữ liệu', N'Fitting on test data causes data leakage.');
INSERT INTO Vocabularies (VocabularyId, DocumentId, Word, Meaning, Example) VALUES (9, 8, N'acceleration', N'gia tốc', N'The car has constant acceleration.');
INSERT INTO Vocabularies (VocabularyId, DocumentId, Word, Meaning, Example) VALUES (10, 9, N'reschedule', N'đổi lịch', N'Can we reschedule the meeting?');
INSERT INTO Vocabularies (VocabularyId, DocumentId, Word, Meaning, Example) VALUES (11, 9, N'scheduling conflict', N'trùng lịch', N'I have a scheduling conflict on Tuesday.');
INSERT INTO Vocabularies (VocabularyId, DocumentId, Word, Meaning, Example) VALUES (12, 9, N'confirm', N'xác nhận', N'Please confirm your availability.');
INSERT INTO Vocabularies (VocabularyId, DocumentId, Word, Meaning, Example) VALUES (13, 10, N'conversion rate', N'tỷ lệ chuyển đổi', N'Our conversion rate rose to four percent.');
INSERT INTO Vocabularies (VocabularyId, DocumentId, Word, Meaning, Example) VALUES (14, 11, N'shallow copy', N'bản sao nông', N'A shallow copy shares nested objects.');
INSERT INTO Vocabularies (VocabularyId, DocumentId, Word, Meaning, Example) VALUES (15, 12, N'compound interest', N'lãi kép', N'Compound interest increases the balance.');
INSERT INTO Vocabularies (VocabularyId, DocumentId, Word, Meaning, Example) VALUES (16, 5, N'starting point', N'mốc bắt đầu', N'Since introduces a starting point.');

SET IDENTITY_INSERT Vocabularies OFF;
GO

-- Data for Grammars (8 rows)
SET IDENTITY_INSERT Grammars ON;
GO
INSERT INTO Grammars (GrammarId, DocumentId, Structure, Meaning, Example) VALUES (1, 5, N'S + V2/ed + time', N'Hành động đã kết thúc tại thời điểm xác định.', N'Mai finished the report yesterday.');
INSERT INTO Grammars (GrammarId, DocumentId, Structure, Meaning, Example) VALUES (2, 5, N'S + have/has + V3 + since + mốc', N'Tình huống bắt đầu ở một mốc và kéo dài tới nay.', N'We have lived here since 2021.');
INSERT INTO Grammars (GrammarId, DocumentId, Structure, Meaning, Example) VALUES (3, 5, N'S + have/has + V3 + for + khoảng', N'Diễn đạt thời lượng tính đến hiện tại.', N'He has worked here for three years.');
INSERT INTO Grammars (GrammarId, DocumentId, Structure, Meaning, Example) VALUES (4, 5, N'Did + S + V nguyên mẫu?', N'Hỏi về một việc trong quá khứ.', N'Did you submit the report?');
INSERT INTO Grammars (GrammarId, DocumentId, Structure, Meaning, Example) VALUES (5, 9, N'Could we + V nguyên mẫu?', N'Đề nghị cùng thực hiện một việc.', N'Could we meet on Thursday?');
INSERT INTO Grammars (GrammarId, DocumentId, Structure, Meaning, Example) VALUES (6, 9, N'If + S + hiện tại đơn, S + can + V', N'Đưa ra lựa chọn nếu điều kiện xảy ra.', N'If Monday is busy, I can meet on Tuesday.');
INSERT INTO Grammars (GrammarId, DocumentId, Structure, Meaning, Example) VALUES (7, 9, N'Would + thời gian + work for you?', N'Hỏi xem lịch đề xuất có phù hợp.', N'Would Friday morning work for you?');
INSERT INTO Grammars (GrammarId, DocumentId, Structure, Meaning, Example) VALUES (8, 9, N'Please + V nguyên mẫu', N'Đề nghị trực tiếp và lịch sự.', N'Please confirm the new meeting time.');

SET IDENTITY_INSERT Grammars OFF;
GO

-- Data for ReviewSchedules (16 rows)
SET IDENTITY_INSERT ReviewSchedules ON;
GO
INSERT INTO ReviewSchedules (ReviewId, QuestionId, VocabularyId, EaseFactor, IntervalDays, Repetition, NextReviewDate, LastReviewedAt) VALUES (1, 2, NULL, 2.4, 12, 3, '2026-12-29', '2026-12-17');
INSERT INTO ReviewSchedules (ReviewId, QuestionId, VocabularyId, EaseFactor, IntervalDays, Repetition, NextReviewDate, LastReviewedAt) VALUES (2, 5, NULL, 2.1, 3, 2, '2026-12-28', '2026-12-25');
INSERT INTO ReviewSchedules (ReviewId, QuestionId, VocabularyId, EaseFactor, IntervalDays, Repetition, NextReviewDate, LastReviewedAt) VALUES (3, 8, NULL, 1.9, 1, 1, '2026-12-29', '2026-12-28');
INSERT INTO ReviewSchedules (ReviewId, QuestionId, VocabularyId, EaseFactor, IntervalDays, Repetition, NextReviewDate, LastReviewedAt) VALUES (4, 12, NULL, 2.3, 6, 2, '2027-01-02', '2026-12-27');
INSERT INTO ReviewSchedules (ReviewId, QuestionId, VocabularyId, EaseFactor, IntervalDays, Repetition, NextReviewDate, LastReviewedAt) VALUES (5, 18, NULL, 2.2, 4, 2, '2026-12-30', '2026-12-26');
INSERT INTO ReviewSchedules (ReviewId, QuestionId, VocabularyId, EaseFactor, IntervalDays, Repetition, NextReviewDate, LastReviewedAt) VALUES (6, 22, NULL, 2.1, 2, 1, '2026-12-28', '2026-12-26');
INSERT INTO ReviewSchedules (ReviewId, QuestionId, VocabularyId, EaseFactor, IntervalDays, Repetition, NextReviewDate, LastReviewedAt) VALUES (7, 24, NULL, 2.5, 10, 3, '2026-12-31', '2026-12-21');
INSERT INTO ReviewSchedules (ReviewId, QuestionId, VocabularyId, EaseFactor, IntervalDays, Repetition, NextReviewDate, LastReviewedAt) VALUES (8, 15, NULL, 2.6, 15, 3, '2027-01-07', '2026-12-23');
INSERT INTO ReviewSchedules (ReviewId, QuestionId, VocabularyId, EaseFactor, IntervalDays, Repetition, NextReviewDate, LastReviewedAt) VALUES (9, NULL, 1, 2.5, 6, 2, '2026-12-30', '2026-12-24');
INSERT INTO ReviewSchedules (ReviewId, QuestionId, VocabularyId, EaseFactor, IntervalDays, Repetition, NextReviewDate, LastReviewedAt) VALUES (10, NULL, 3, 2.3, 4, 2, '2026-12-29', '2026-12-25');
INSERT INTO ReviewSchedules (ReviewId, QuestionId, VocabularyId, EaseFactor, IntervalDays, Repetition, NextReviewDate, LastReviewedAt) VALUES (11, NULL, 5, 2.6, 14, 3, '2027-01-03', '2026-12-20');
INSERT INTO ReviewSchedules (ReviewId, QuestionId, VocabularyId, EaseFactor, IntervalDays, Repetition, NextReviewDate, LastReviewedAt) VALUES (12, NULL, 6, 2.4, 3, 2, '2026-12-28', '2026-12-25');
INSERT INTO ReviewSchedules (ReviewId, QuestionId, VocabularyId, EaseFactor, IntervalDays, Repetition, NextReviewDate, LastReviewedAt) VALUES (13, NULL, 8, 2.5, 7, 2, '2026-12-31', '2026-12-24');
INSERT INTO ReviewSchedules (ReviewId, QuestionId, VocabularyId, EaseFactor, IntervalDays, Repetition, NextReviewDate, LastReviewedAt) VALUES (14, NULL, 10, 2.1, 1, 1, '2026-12-29', '2026-12-28');
INSERT INTO ReviewSchedules (ReviewId, QuestionId, VocabularyId, EaseFactor, IntervalDays, Repetition, NextReviewDate, LastReviewedAt) VALUES (15, NULL, 12, 2.3, 5, 2, '2027-01-01', '2026-12-27');
INSERT INTO ReviewSchedules (ReviewId, QuestionId, VocabularyId, EaseFactor, IntervalDays, Repetition, NextReviewDate, LastReviewedAt) VALUES (16, NULL, 15, 2.5, 6, 2, '2026-12-30', '2026-12-24');

SET IDENTITY_INSERT ReviewSchedules OFF;
GO

-- Data for AuditLogs (8 rows)
SET IDENTITY_INSERT AuditLogs ON;
GO
INSERT INTO AuditLogs (AuditLogId, AdminId, Action, TargetType, TargetId, CreatedAt) VALUES (1, 1, N'ReviewUser', N'User', 3, '2026-06-19 00:00:00');
INSERT INTO AuditLogs (AuditLogId, AdminId, Action, TargetType, TargetId, CreatedAt) VALUES (2, 2, N'ReviewUser', N'User', 10, '2026-07-02 00:00:00');
INSERT INTO AuditLogs (AuditLogId, AdminId, Action, TargetType, TargetId, CreatedAt) VALUES (3, 2, N'ReviewUser', N'User', 12, '2026-09-11 00:00:00');
INSERT INTO AuditLogs (AuditLogId, AdminId, Action, TargetType, TargetId, CreatedAt) VALUES (4, 1, N'ReviewUser', N'User', 21, '2026-11-24 00:00:00');
INSERT INTO AuditLogs (AuditLogId, AdminId, Action, TargetType, TargetId, CreatedAt) VALUES (5, 1, N'ReviewUser', N'User', 35, '2026-11-25 00:00:00');
INSERT INTO AuditLogs (AuditLogId, AdminId, Action, TargetType, TargetId, CreatedAt) VALUES (6, 2, N'ReviewUser', N'User', 53, '2026-12-15 11:03:00');
INSERT INTO AuditLogs (AuditLogId, AdminId, Action, TargetType, TargetId, CreatedAt) VALUES (7, 1, N'ReviewUser', N'User', 119, '2026-12-25 10:04:00');
INSERT INTO AuditLogs (AuditLogId, AdminId, Action, TargetType, TargetId, CreatedAt) VALUES (8, 2, N'ReviewUser', N'User', 122, '2026-12-27 00:00:00');

SET IDENTITY_INSERT AuditLogs OFF;
GO

-- Data for UserTokens (8 rows)
SET IDENTITY_INSERT UserTokens ON;
GO
INSERT INTO UserTokens (TokenId, UserId, TokenType, TokenHash, ExpiresAt, UsedAt) VALUES (1, 3, N'VerifyEmail', N'EXPIRED-DEMO-BAOAN', '2026-04-03 00:00:00', '2026-04-02 01:06:00');
INSERT INTO UserTokens (TokenId, UserId, TokenType, TokenHash, ExpiresAt, UsedAt) VALUES (2, 4, N'VerifyEmail', N'EXPIRED-DEMO-QVINH', '2026-04-06 00:00:00', '2026-04-05 07:22:00');
INSERT INTO UserTokens (TokenId, UserId, TokenType, TokenHash, ExpiresAt, UsedAt) VALUES (3, 6, N'ResetPassword', N'EXPIRED-DEMO-DMINH', '2026-08-01 12:00:00', '2026-08-01 11:50:00');
INSERT INTO UserTokens (TokenId, UserId, TokenType, TokenHash, ExpiresAt, UsedAt) VALUES (4, 11, N'VerifyEmail', N'EXPIRED-DEMO-KOANH', '2026-05-02 00:00:00', '2026-05-01 10:25:00');
INSERT INTO UserTokens (TokenId, UserId, TokenType, TokenHash, ExpiresAt, UsedAt) VALUES (5, 17, N'ResetPassword', N'EXPIRED-DEMO-KLY', '2026-12-10 07:00:00', '2026-12-10 06:47:00');
INSERT INTO UserTokens (TokenId, UserId, TokenType, TokenHash, ExpiresAt, UsedAt) VALUES (6, 31, N'VerifyEmail', N'EXPIRED-DEMO-QANH', '2026-06-24 00:00:00', '2026-06-23 09:34:00');
INSERT INTO UserTokens (TokenId, UserId, TokenType, TokenHash, ExpiresAt, UsedAt) VALUES (7, 64, N'VerifyEmail', N'EXPIRED-DEMO-TDAT', '2026-08-22 00:00:00', '2026-08-21 11:12:00');
INSERT INTO UserTokens (TokenId, UserId, TokenType, TokenHash, ExpiresAt, UsedAt) VALUES (8, 120, N'VerifyEmail', N'EXPIRED-DEMO-TNHAN', '2026-12-06 00:00:00', '2026-12-05 08:22:00');

SET IDENTITY_INSERT UserTokens OFF;
GO

-- Data for UsageLogs (52 rows)
SET IDENTITY_INSERT UsageLogs ON;
GO
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (1, 3, N'UploadDocument', '2026-06-18 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (2, 3, N'Quiz', '2026-06-19 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (3, 3, N'Chat', '2026-06-19 07:14:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (4, 3, N'Summary', '2026-06-20 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (5, 4, N'UploadDocument', '2026-07-12 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (6, 4, N'Quiz', '2026-07-13 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (7, 4, N'Summary', '2026-07-14 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (8, 4, N'Chat', '2026-07-15 08:23:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (9, 5, N'UploadDocument', '2026-08-17 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (10, 5, N'Quiz', '2026-08-18 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (11, 5, N'Summary', '2026-08-19 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (12, 5, N'Chat', '2026-08-20 03:12:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (13, 6, N'UploadDocument', '2026-09-02 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (14, 6, N'Quiz', '2026-09-03 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (15, 6, N'Summary', '2026-09-04 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (16, 6, N'Chat', '2026-09-04 04:26:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (17, 7, N'UploadDocument', '2026-09-14 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (18, 7, N'Quiz', '2026-09-15 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (19, 7, N'Chat', '2026-09-16 09:16:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (20, 8, N'UploadDocument', '2026-09-23 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (21, 8, N'Quiz', '2026-09-24 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (22, 8, N'Chat', '2026-09-24 11:33:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (23, 9, N'UploadDocument', '2026-10-01 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (24, 9, N'Quiz', '2026-10-02 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (25, 9, N'Chat', '2026-10-05 13:08:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (26, 10, N'UploadDocument', '2026-10-12 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (27, 10, N'Quiz', '2026-10-13 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (28, 10, N'Chat', '2026-10-14 15:18:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (29, 11, N'UploadDocument', '2026-10-31 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (30, 11, N'Quiz', '2026-11-01 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (31, 11, N'Chat', '2026-11-02 12:25:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (32, 12, N'UploadDocument', '2026-11-03 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (33, 12, N'Quiz', '2026-11-04 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (34, 12, N'Chat', '2026-11-06 07:24:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (35, 17, N'UploadDocument', '2026-11-18 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (36, 17, N'Quiz', '2026-11-19 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (37, 17, N'Chat', '2026-11-19 05:41:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (38, 3, N'Video', '2026-12-04 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (39, 5, N'Video', '2026-12-08 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (40, 8, N'Video', '2026-12-09 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (41, 25, N'UploadDocument', '2026-12-11 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (42, 11, N'Video', '2026-12-12 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (43, 25, N'Quiz', '2026-12-12 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (44, 25, N'Chat', '2026-12-13 09:12:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (45, 17, N'Video', '2026-12-14 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (46, 25, N'Video', '2026-12-20 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (47, 25, N'Review', '2026-12-21 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (48, 10, N'Review', '2026-12-23 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (49, 5, N'Review', '2026-12-25 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (50, 17, N'Review', '2026-12-26 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (51, 8, N'Review', '2026-12-27 00:00:00');
INSERT INTO UsageLogs (UsageLogId, UserId, Feature, UsedAt) VALUES (52, 6, N'Review', '2026-12-28 00:00:00');
SET IDENTITY_INSERT UsageLogs OFF;
GO
