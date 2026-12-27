use master
GO
if exists (select name from sys.databases where name = 'NTDL_5211')
begin
	alter database NTDL_5211 set single_user with rollback immediate;
	drop database NTDL_5211;
end
GO

--Tạo database có tên NTDL_5211
create database NTDL_5211
GO
-- Chuyển sang sử dụng database NTDL_5211
USE NTDL_5211
-- Thiết lập định dạng ngày tháng năm
GO
SET DATEFORMAT DMY

-- Tạo bảng KhachHang
GO
create table KhachHang
(
	--Mã khách hàng, có độ dài 10 ký tự và là khóa chính
	maKH char(10) PRIMARY KEY,
	--Tên khách hàng, có độ dài 50 ký tự và không được để trống
	tenKH nvarchar(50) NOT NULL,
	--địa chỉ khách hàng, có độ dài 50 ký tự và không được để trống
	diaChiKH nvarchar(50) NOT NULL,
	--số điện thoại khách hàng, có độ dài 11 ký tự, không được để trống và không được lặp lại
	SDT varchar(11) NOT NULL UNIQUE,
	--email khách hàng, có độ dài 35 ký tự, không được để trống và không được lặp lại
	Email varchar(35) NOT NULL UNIQUE,
	--số dư tài khoản khách hàng, mặc định là 0 và số dư không được âm
	soDuTaiKhoan money DEFAULT 0 CHECK(soDuTaiKhoan >= 0)
)
GO
--Tạo bảng NhanVien
create table NhanVien
(
	--mã nhân viên, có độ dài 10 ký tự và là khóa chính
	maNV char(10) PRIMARY KEY,
	--Tên nhân viên, có độ dài 50 ký tự và không được để trống
	tenNV nvarchar(50) NOT NULL,
	--số điện thoại nhân viên, có độ dài 11 ký tự, không được để trống và không được lặp lại
	SDT varchar(11) NOT NULL UNIQUE,
	--email nhân viên, có độ dài 35 ký tự, không được để trống và không được lặp lại
	Email varchar(35) NOT NULL UNIQUE,
	--giới tính nhân viên,không được để trống và mặc định là nam
	gioiTinh bit NOT NULL DEFAULT 0,
	--ngày sinh nhân viên, không được để trống
	DoB date NOT NULL,
	--lương của nhân viên, không được để trống, mặc định băng 0 và không âm
	Salary money NOT NULL DEFAULT 0 CHECK(Salary >= 0)
)
GO
--Tạo bảng NhaCungCap
create table NhaCungCap
(
	--mã nhà cung cấp, có độ dài 10 ký tự và là khóa chính
	maNCC char(10) PRIMARY KEY,
	--Tên nhà cung cấp, có độ dài 50 ký tự và không được để trống
	tenNCC nvarchar(50) NOT NULL,
	--địa chỉ nhà cung cấp, có độ dài 50 ký tự và không được để trống
	diaChiNCC nvarchar(50) NOT NULL,
	--số điện thoại nhà cung cấp, có độ dài 11 ký tự, không được để trống và không được lặp lại
	SDT varchar(11) NOT NULL UNIQUE,
	--nhân viên liên hệ, có độ dài 50 ký tự và không được để trống
	nhanVienLienHe nvarchar(50) NOT NULL
)
GO
--Tạo bảng SanPham
create table SanPham
(
	--mã sản phẩm, có độ dài 7 ký tự và là khóa chính
	maSP char(7) PRIMARY KEY,
	--Tên sản phẩm, có độ dài 50 ký tự và không được để trống
	tenSP nvarchar(50) NOT NULL,
	--đơn giá bán, không được để trống và đơn giá bán không được âm
	donGiaBan money NOT NULL CHECK(donGiaBan >= 0),
	--số lượng hiện còn, không được để trống, mặc định bằng 0 và số lượng hiện còn không được âm
	soLuongHienCon bigint NOT NULL DEFAULT 0 CHECK(soLuongHienCon >= 0),
	--số lượng cần đặt dưới mức, không được để trống, mặc định bằng 0 và số lượng không được âm
	soLuongCanDuoi smallint NOT NULL DEFAULT 0 CHECK(soLuongCanDuoi >=0)
)
GO
--Tạo bảng PhieuNhap
create table PhieuNhap
(
	--mã phiếu nhập, có độ dài 7 ký tự và là khóa chính
	maPN char(7) PRIMARY KEY,
	--ngày nhập hàng, không được để trống
	ngayNhapHang date NOT NULL,
	-- mã nhà cung cấp, dùng làm khóa ngoại liên kết với bảng NhaCungCap
    maNCC char(10) NOT NULL,
    -- Liên kết mã nhà cung cấp với khóa chính maNCC của bảng NhaCungCap
    FOREIGN KEY (maNCC) REFERENCES NhaCungCap(maNCC)
)
GO
--Tạo bảng DonDatHang_HoaDon
create table DonDatHang_HoaDon
(
	--mã đơn hàng, có độ dài 10 ký tự, không được để trống và là khóa chính
	maDH char(10) NOT NULL PRIMARY KEY,
	--ngày tạo đơn hàng, không được để trống
	ngayTaoDH date NOT NULL,
	--địa chỉ giao hàng, có độ dài 50 ký tự và không được để trống
	diaChiGiaoHang nvarchar(50) NOT NULL,
	--số điện thoại giao hàng, có độ dài 11 ký tự, không được để trống và không được lặp lại
	SDTGiaoHang varchar(11) NOT NULL UNIQUE,
	--mã hóa đơn điện tử, có độ dài 10 ký tự và không được để trống
	maHoaDonDienTu varchar(10) NOT NULL,
	--ngày thanh toán, không được để trống
	ngayThanhToan date NOT NULL,
	--ngày giao hàng, không được để trống
	ngayGiaoHang date NOT NULL,
	--trạng thái giao hàng, có độ dài 30 ký tự và không được để trống
	trangThaiDonHang nvarchar(30) NOT NULL,
	-- Mã khách hàng, dùng làm khóa ngoại liên kết với bảng KhachHang
    maKH char(10) NOT NULL,
    -- Mã nhân viên, dùng làm khóa ngoại liên kết với bảng NhanVien
	maNV char(10) NOT NULL,
    -- Liên kết mã khách hàng với khóa chính maKH của bảng KhachHang
    FOREIGN KEY (maKH) REFERENCES KhachHang(maKH),
    -- Liên kết mã nhân viên với khóa chính maNV của bảng NhanVien
    FOREIGN KEY (maNV) REFERENCES NhanVien(maNV),
    -- Đảm bảo ngày thanh toán không nhỏ hơn ngày tạo đơn hàng
    CHECK (ngayThanhToan >= ngayTaoDH),
    -- Đảm bảo ngày giao hàng không nhỏ hơn ngày tạo đơn hàng
    CHECK(ngayGiaoHang >= ngayTaoDH)
)
GO
--Tạo bảng ChiTietPhieuNhap
create table ChiTietPhieuNhap
(
	--mã phiếu nhập, có độ dài 7 ký tự và không được để trống
	maPN char(7) NOT NULL,
	--mã sản phẩm, có độ dài 7 ký tự và không được để trống
	maSP char(7) NOT NULL,
	--số lượng nhập, không được để trống, mặc định là 1, số lượng nhập phải lớn hơn 0
	soLuongNhap int NOT NULL DEFAULT 1 CHECK(soLuongNhap > 0),
	--giá nhập, không được để trống, giá nhập phải lớn hơn hoặc bằng 0
	giaNhap money NOT NULL CHECK(giaNhap >= 0),
	-- Khóa chính kết hợp giữa mã phiếu nhập và mã sản phẩm
    PRIMARY KEY(maPN, maSP),
    -- Liên kết mã phiếu nhập với bảng PhieuNhap
    FOREIGN KEY (maPN) REFERENCES PhieuNhap(maPN),
    -- Liên kết mã sản phẩm với bảng SanPham
    FOREIGN KEY (maSP) REFERENCES SanPham(maSP)
)
GO
--Tạo bảng ChiTietDonHang
create table ChiTietDonHang
(
	--mã đơn hàng, có độ dài 10 ký tự và không được để trống
	maDH char(10) NOT NULL,
	--mã sản phẩm, có độ dài 7 ký tự và không được để trống
	maSP char(7) NOT NULL,
	--số lượng đặt, không được để trống, số lượng đặt mặc định là 1
	soLuongDat int NOT NULL DEFAULT 1,
	--đơn giá, không được để trống, đơn giá phải lớn hơn hoặc bằng 0
	donGia money NOT NULL CHECK(donGia >= 0),
	 -- Khóa chính kết hợp giữa mã đơn hàng và mã sản phẩm
	PRIMARY KEY (maDH, maSP),
    -- Liên kết mã đơn hàng với bảng DonDatHang_HoaDon
    FOREIGN KEY (maDH) REFERENCES DonDatHang_HoaDon(maDH),
    -- Liên kết mã sản phẩm với bảng SanPham 
    FOREIGN KEY (maSP) REFERENCES SanPham(maSP)
)
GO
-- Tạo bảng KhuyenMai để lưu thông tin chương trình khuyến mãi
create table KhuyenMai
(
    -- Mã khuyến mãi, tự tăng và là khóa chính, IDENTITY được khai báo khi tạo bảng
    maKM int IDENTITY(1,1) NOT NULL PRIMARY KEY,
    -- Tên chương trình khuyến mãi
    tenKM nvarchar(50) NOT NULL,
    -- Mô tả chương trình khuyến mãi
    MoTa nvarchar(255),
    -- Ngày bắt đầu chương trình khuyến mãi
    NgayBatDau date NOT NULL,
    -- Ngày kết thúc chương trình khuyến mãi
    NgayKetThuc date NOT NULL,
    -- Phần trăm giảm giá, phải từ 0 đến 100
    PhanTramGiam decimal(5,2) NOT NULL CHECK (PhanTramGiam >= 0 AND PhanTramGiam <= 100),
    -- Đảm bảo ngày kết thúc không được trước ngày bắt đầu
    CONSTRAINT CK_KhuyenMai_Ngay CHECK (NgayKetThuc >= NgayBatDau)
)
GO
-- Tạo bảng KhuyenMai_SP để cho thấy một chương trình có thể áp dụng cho nhiều sản phẩm
create table KhuyenMai_SP
(
    -- Mã khuyến mãi, là khóa ngoại đến bảng KhuyenMai
    maKM int NOT NULL,
    -- Mã sản phẩm, là khóa ngoại đến bảng SanPham
    maSP char(7) NOT NULL,
    -- Khóa chính kết hợp để một sản phẩm không bị ghi trùng trong cùng một chương trình
    CONSTRAINT PK_KhuyenMai_SP PRIMARY KEY (maKM, maSP),
    -- Khóa ngoại liên kết mã khuyến mãi với bảng KhuyenMai
    CONSTRAINT FK_KM_SP_KhuyenMai FOREIGN KEY (maKM) REFERENCES KhuyenMai(maKM),
    -- Khóa ngoại liên kết mã sản phẩm với bảng SanPham
    CONSTRAINT FK_KM_SP_SanPham FOREIGN KEY (maSP) REFERENCES SanPham(maSP)
)
GO
-- Tạo bảng POSITION để lưu danh sách các chức vụ được phép sử dụng
create table POSITION
(
    -- Mã position, tự tăng và là khóa chính, IDENTITY được khai báo khi tạo bảng
    PositionID int IDENTITY(1,1) NOT NULL PRIMARY KEY,
    -- Tên position
    PositionName nvarchar(50) NOT NULL UNIQUE,
    -- Chỉ cho phép bốn position theo đề bài
    CONSTRAINT CK_POSITION_Name CHECK
    (
        PositionName IN
        (
            N'Nhân viên bán hàng',
            N'Nhân viên kho',
            N'Nhân viên giao hàng',
            N'Quản lý viên'
        )
    )
)
GO
-- Tạo bảng NhanVien_POSITION để thể hiện quan hệ nhiều-nhiều giữa nhân viên và position
create table NhanVien_POSITION
(
    -- Mã nhân viên, là khóa ngoại đến bảng NhanVien
    maNV char(10) NOT NULL,
    -- Mã position, là khóa ngoại đến bảng POSITION
    PositionID int NOT NULL,
    -- Khóa chính kết hợp, tránh một nhân viên nhận cùng một position hai lần
    CONSTRAINT PK_NhanVien_POSITION PRIMARY KEY (maNV, PositionID),
    -- Khóa ngoại liên kết nhân viên
    CONSTRAINT FK_NV_P_NHANVIEN FOREIGN KEY (maNV) REFERENCES NhanVien(maNV),
    -- Khóa ngoại liên kết position
    CONSTRAINT FK_NV_P_POSITION FOREIGN KEY (PositionID) REFERENCES POSITION(PositionID)
)
GO
-- Thêm các cột để lưu Tỉnh/Thành phố, Quận/Huyện, Phường/Xã và Số nhà/Tên đường
alter table KhachHang
    ADD TinhThanh nvarchar(50) NOT NULL,
        QuanHuyen nvarchar(50) NOT NULL,
        PhuongXa nvarchar(50) NOT NULL,
        SoNhaDuong nvarchar(50) NOT NULL
GO
-- Xóa cột diaChiKH cũ vì địa chỉ đã được tách thành các thuộc tính riêng
alter table KhachHang
    DROP COLUMN diaChiKH
GO
-- Thêm ràng buộc để trạng thái đơn hàng chỉ nhận bốn giá trị theo đề
alter table DonDatHang_HoaDon
    ADD CONSTRAINT CK_DonDatHang_trangThaiDonHang
        CHECK
        (
            trangThaiDonHang IN
            (
                N'Chưa xử lý',
                N'Đã duyệt – Đang đóng gói',
                N'Đang giao',
                N'Đã giao'
            )
        )
GO
-- Ràng buộc Email khách hàng có dạng chữ cái đầu + @ và thuộc một trong ba dịch vụ
alter table KhachHang
    ADD CONSTRAINT CK_KhachHang_Email
        CHECK
            (
                Email LIKE '[A-Za-z]%@gmail.com'
                OR Email LIKE '[A-Za-z]%@yahoo.com'
                OR Email LIKE '[A-Za-z]%@ute.udn.vn'
            )
GO
-- Ràng buộc Email nhân viên có dạng chữ cái đầu + @ và thuộc một trong ba dịch vụ
alter table NhanVien
    ADD CONSTRAINT CK_NhanVien_Email
        CHECK
            (
                Email LIKE '[A-Za-z]%@gmail.com'
                OR Email LIKE '[A-Za-z]%@yahoo.com'
                OR Email LIKE '[A-Za-z]%@ute.udn.vn'
            )
GO
-- Áp dụng cho số điện thoại khách hàng
alter table KhachHang
    ADD CONSTRAINT CK_KhachHang_SDT
        CHECK
        (
            SDT like '[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]'
                or SDT like '[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]'
        )
GO
-- Áp dụng cho số điện thoại nhân viên
alter table NhanVien
    ADD CONSTRAINT CK_NhanVien_SDT
        CHECK
        (
            SDT like '[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]'
                or SDT like '[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]'
        )
GO
-- Thêm ràng buộc ngày sinh phải nhỏ hơn hoặc bằng ngày hiện tại trừ 18 năm
alter table NhanVien
    ADD CONSTRAINT CK_NhanVien_DoB_18
        CHECK (DoB IS NULL OR DoB <= DATEADD(YEAR, -18, CAST(GETDATE() AS DATE)))
GO
-- Xóa rằng buộc DEFAULT của gioiTinh
alter table NhanVien
    DROP CONSTRAINT DF__NhanVien__gioiTi__52593CB8
GO
-- Đổi kiểu dữ liệu gioiTinh từ bit sang char(1)
alter table NhanVien
    ALTER COLUMN gioiTinh char(1) NOT NULL
GO
-- Thêm giá trị mặc định F cho giới tính
alter table NhanVien
    ADD CONSTRAINT DF_NhanVien_gioiTinh DEFAULT 'F' FOR gioiTinh
GO
-- Chỉ cho phép gioiTinh nhận F hoặc M, F là nam M là nữ
alter table NhanVien
    ADD CONSTRAINT CK_NhanVien_gioiTinh CHECK (gioiTinh IN ('F', 'M'))
GO
-- Bổ sung giá trị mặc định cho PositionName
alter table POSITION
    ADD CONSTRAINT DF_POSITION_Name
        DEFAULT N'Nhân viên bán hàng' FOR PositionName
GO
-- Thêm ràng buộc ngày thanh toán phải nhỏ hơn ngày hiện tại
alter table DonDatHang_HoaDon
    ADD CONSTRAINT CK_DonDatHang_ngayThanhToan
    CHECK (ngayThanhToan IS NULL OR ngayThanhToan < GETDATE())
GO
alter table DonDatHang_HoaDon
    ADD CONSTRAINT CK_DonDatHang_ngayGiaoHang
    CHECK
    (
        ngayGiaoHang IS NULL
        OR
        (
            ngayGiaoHang < GETDATE()
            AND ngayThanhToan IS NOT NULL
            AND ngayGiaoHang > ngayThanhToan
        )
    )
GO
-- Thêm cột TinhTrangGiaoHang vào bảng DonDatHang_HoaDon
alter table DonDatHang_HoaDon
    ADD TinhTrangGiaoHang char(2) NOT NULL
        CONSTRAINT DF_DonDatHang_TinhTrangGiaoHang DEFAULT 'BT'
GO
-- Chỉ cho phép BT, ER hoặc LL
alter table DonDatHang_HoaDon
    ADD CONSTRAINT CK_DonDatHang_TinhTrangGiaoHang
        CHECK (TinhTrangGiaoHang IN ('BT', 'ER', 'LL'))
GO
alter table NhaCungCap
    ADD CONSTRAINT CK_NhaCungCap_diaChiNCC
        CHECK (diaChiNCC IN (N'Đà Nẵng', N'TP Hồ Chí Minh', N'Quảng Nam'))
GO
-- Thêm ràng buộc cho tỉnh/thành trong địa chỉ khách hàng
alter table KhachHang
    ADD CONSTRAINT CK_KhachHang_TinhThanh
        CHECK 
        (   TinhThanh IS NULL OR TinhThanh IN 
            (N'Đà Nẵng', N'TP Hồ Chí Minh', N'Quảng Nam')
        )
GO
-- Tỉnh/thành khách hàng mặc định Đà Nẵng
alter table KhachHang
    ADD CONSTRAINT DF_KhachHang_TinhThanh
        DEFAULT N'Đà Nẵng' FOR TinhThanh
GO
-- Thêm cột TongTien, đặt giá trị mặc định bằng 0 và không cho phép giá trị âm
alter table DonDatHang_HoaDon
    ADD TongTien money NOT NULL
        CONSTRAINT DF_DonDatHang_TongTien DEFAULT 0
        CONSTRAINT CK_DonDatHang_TongTien CHECK (TongTien >= 0)
GO
-- Xóa khóa ngoại cũ giữa DonDatHang_HoaDon và KhachHang
alter table DonDatHang_HoaDon
    DROP CONSTRAINT FK__DonDatHang__maKH__6477ECF3
GO
-- Tạo lại khóa ngoại với ON UPDATE CASCADE và ON DELETE CASCADE
alter table DonDatHang_HoaDon
    ADD CONSTRAINT FK_DonDatHang_KhachHang
        FOREIGN KEY (maKH) REFERENCES KhachHang(maKH)
            ON UPDATE CASCADE
            ON DELETE CASCADE
GO 
-- Xóa khóa ngoại cũ giữa DonDatHang_HoaDon và NhanVien
alter table DonDatHang_HoaDon
    DROP CONSTRAINT FK__DonDatHang__maNV__656C112C
GO
-- Tạo lại khóa ngoại với ON UPDATE CASCADE và ON DELETE CASCADE
alter table DonDatHang_HoaDon
    ADD CONSTRAINT FK_DonDatHang_NhanVien
        FOREIGN KEY (maNV) REFERENCES NhanVien(maNV)
            ON UPDATE CASCADE
            ON DELETE CASCADE
GO
-- Xóa khóa ngoại cũ giữa PhieuNhap và NhaCungCap
alter table PhieuNhap
    DROP CONSTRAINT FK__PhieuNhap__maNCC__60A75C0F
GO
-- Tạo lại khóa ngoại với ON UPDATE CASCADE và ON DELETE CASCADE
alter table PhieuNhap
    ADD CONSTRAINT FK_PhieuNhap_NhaCungCap
        FOREIGN KEY (maNCC) REFERENCES NhaCungCap(MaNCC)
            ON UPDATE CASCADE
            ON DELETE CASCADE
GO
-- Xóa khóa ngoại cũ giữa ChiTietPhieuNhap và PhieuNhap
alter table ChiTietPhieuNhap
    DROP CONSTRAINT FK__ChiTietPhi__maPN__6D0D32F4
GO
-- Tạo lại khóa ngoại với ON UPDATE CASCADE và ON DELETE CASCADE
alter table ChiTietPhieuNhap
    ADD CONSTRAINT FK_CTPhieuNhap_PhieuNhap
        FOREIGN KEY (maPN) REFERENCES PhieuNhap(maPN)
            ON UPDATE CASCADE
            ON DELETE CASCADE
GO
-- Xóa khóa ngoại cũ giữa ChiTietPhieuNhap và SanPham
alter table ChiTietPhieuNhap
    DROP CONSTRAINT FK__ChiTietPhi__maSP__6E01572D
GO
-- Tạo lại khóa ngoại với ON UPDATE CASCADE và ON DELETE CASCADE
alter table ChiTietPhieuNhap
    ADD CONSTRAINT FK_CTPhieuNhap_SanPham
        FOREIGN KEY (maSP) REFERENCES SanPham(maSP)
            ON UPDATE CASCADE
            ON DELETE CASCADE
GO
-- Xóa khóa ngoại cũ giữa ChiTietDonHang và DonDatHang_HoaDon
alter table ChiTietDonHang
    DROP CONSTRAINT FK__ChiTietDon__maDH__72C60C4A
-- Tạo lại khóa ngoại với ON UPDATE CASCADE và ON DELETE CASCADE
alter table ChiTietDonHang
    ADD CONSTRAINT FK_CTDONHANG_DonDatHang
        FOREIGN KEY (maDH) REFERENCES DonDatHang_HoaDon(maDH)
            ON UPDATE CASCADE
            ON DELETE CASCADE
GO
-- Xóa khóa ngoại cũ giữa ChiTietDonHang và SanPham
alter table ChiTietDonHang
    DROP CONSTRAINT FK__ChiTietDon__maSP__73BA3083
GO
-- Tạo lại khóa ngoại với ON UPDATE CASCADE và ON DELETE CASCADE
alter table ChiTietDonHang
    ADD CONSTRAINT FK_CTDONHANG_SanPham
        FOREIGN KEY (maSP) REFERENCES SanPham(maSP)
            ON UPDATE CASCADE
            ON DELETE CASCADE
GO
-- Thêm CASCADE cho khóa ngoại giữa KhuyenMai_SP và KhuyenMai
alter table KhuyenMai_SP
    DROP CONSTRAINT FK_KM_SP_KhuyenMai
GO

-- Tạo lại khóa ngoại khuyến mãi với CASCADE khi UPDATE và DELETE
alter table KhuyenMai_SP
    ADD CONSTRAINT FK_KM_SP_KhuyenMai
        FOREIGN KEY (maKM) REFERENCES KhuyenMai(maKM)
            ON UPDATE CASCADE 
            ON DELETE CASCADE
GO
-- Xóa khóa ngoại sản phẩm trong bảng KhuyenMai_SP
alter table KhuyenMai_SP
    DROP CONSTRAINT FK_KM_SP_SanPham
GO
-- Tạo lại khóa ngoại sản phẩm với CASCADE khi UPDATE và DELETE
alter table KhuyenMai_SP
    ADD CONSTRAINT FK_KM_SP_SanPham
        FOREIGN KEY (maSP) REFERENCES SanPham(maSP)
            ON UPDATE CASCADE 
            ON DELETE CASCADE
GO
-- Xóa khóa ngoại nhân viên trong bảng NhanVien_POSITION
alter table NhanVien_POSITION
    DROP CONSTRAINT FK_NV_P_NhanVien
GO
-- Tạo lại khóa ngoại nhân viên với CASCADE khi UPDATE và DELETE
alter table NhanVien_POSITION
    ADD CONSTRAINT FK_NV_P_NhanVien
        FOREIGN KEY (maNV) REFERENCES NhanVien(maNV)
            ON UPDATE CASCADE 
            ON DELETE CASCADE
GO
-- Xóa khóa ngoại chức vụ trong bảng NhanVien_POSITION
alter table NhanVien_POSITION
    DROP CONSTRAINT FK_NV_P_POSITION
GO
-- Tạo lại khóa ngoại chức vụ với CASCADE khi UPDATE và DELETE
alter table NhanVien_POSITION
    ADD CONSTRAINT FK_NV_P_POSITION
        FOREIGN KEY (PositionID) REFERENCES POSITION(PositionID)
            ON UPDATE CASCADE 
            ON DELETE CASCADE

GO
-- Thêm dữ liệu bảng KhachHang, tên 4 sv trước mình 
INSERT INTO KhachHang
    (maKH, tenKH, SDT, Email, soDuTaiKhoan,
     TinhThanh, QuanHuyen, PhuongXa, SoNhaDuong)
VALUES
    -- 4 sinh viên trước mình
     ('KH00000001', N'PHẠM NGUYỄN MINH KHÔI', '0901234567',
     'minhkhoi@ute.udn.vn', 1000000,
     N'Đà Nẵng', N'Hải Châu', N'Thanh Bình', N'12 Nguyễn Văn Linh'),

    ('KH00000002', N'TÔN HOÀNG KHÔI', '0901234568',
     'hoangkhoi@ute.udn.vn', 500000,
     N'Đà Nẵng', N'Thanh Khê', N'Thanh Khê Đông', N'25 Điện Biên Phủ'),

    ('KH00000003', N'NGUYỄN TUẤN ANH KIỆT', '0901234569',
     'tuankiet@ute.udn.vn', 200000,
     N'Đà Nẵng', N'Hội An', N'Minh An', N'18 Trần Phú'),

    ('KH00000004', N'PHẠM KIM Ý LAN', '0901234570',
     'ylan@ute.udn.vn', 0,
     N'Đà Nẵng', N'Sơn Trà', N'An Hải Bắc', N'30 Ngô Quyền'),
     -- chính mình
    ('KH00000005', N'NGUYỄN TẠ DIỆU LINH', '0901234571',
     'dieulinh@ute.udn.vn', 1500000,
      N'Đà Nẵng', N'Hải Châu', N'Thuận Phước', N'132 Lý Tự Trọng'),
     -- 5 sinh viên sau mình
    ('KH00000006', N'PHAN LỢI', '0901234572',
     'loi@ute.udn.vn', 750000,
     N'Đà Nẵng', N'Liên Chiểu', N'Hòa Khánh Bắc', N'50 Nguyễn Lương Bằng'),

    ('KH00000007', N'TRẦN VĂN DUY LONG', '0901234573',
     'duylong@ute.udn.vn', 300000,
     N'Quảng Nam', N'Tam Kỳ', N'An Mỹ', N'21 Phan Châu Trinh'),

    ('KH00000008', N'TRƯƠNG NGUYỄN HOÀI MI', '0901234574',
     'hoaimi@ute.udn.vn', 900000,
     N'Đà Nẵng', N'Cẩm Lệ', N'Hòa Thọ Đông', N'16 Cách Mạng Tháng 8'),

    ('KH00000009', N'NGUYỄN NGỌC HẢI NAM', '0901234575',
     'hainam@ute.udn.vn', 450000,
     N'Đà Nẵng', N'Ngũ Hành Sơn', N'Mỹ An', N'60 Hồ Xuân Hương'),

    ('KH00000010', N'TRẦN PHƯỚC BẢO NGÂN', '0901234576',
     'baongan@ute.udn.vn', 600000,
     N'Đà Nẵng', N'Cẩm Lệ', N'Hòa Thọ Đông', N'23 Trần Phú')
GO

-- Kiểm tra dữ liệu đã thêm vào bảng KhachHang
SELECT * 
FROM KhachHang
GO

-- Thêm dữ liệu bảng NhanVien
INSERT INTO NhanVien
    (maNV, tenNV, SDT, Email, gioiTinh, DoB, Salary)
VALUES
    -- 4 sinh viên trước mình
    ('NV00000001', N'PHẠM NGUYỄN MINH KHÔI',
     '0911234567', 'minhkhoi@gmail.com', 'F', '15-02-2007', 8000000),

    ('NV00000002', N'TÔN HOÀNG KHÔI',
     '0911234568', 'hoangkhoi@gmail.com', 'F', '20-03-2007', 8500000),

    ('NV00000003', N'NGUYỄN TUẤN ANH KIỆT',
     '0911234569', 'anhkiet@gmail.com', 'F', '10-04-2007', 9000000),

    ('NV00000004', N'PHẠM KIM Ý LAN',
     '0911234570', 'ylan@gmail.com', 'M', '12-05-2007', 7500000),
     -- chính mình
    ('NV00000005', N'NGUYỄN TẠ DIỆU LINH',
     '0911234571', 'dieulinh@gmail.com', 'M', '24-04-2007', 9500000),
     -- 5 sinh viên sau mình
    ('NV00000006', N'PHAN LỢI',
     '0911234572', 'loi@gmail.com', 'F', '22-07-2007', 8000000),

    ('NV00000007', N'TRẦN VĂN DUY LONG',
     '0911234573', 'duylong@gmail.com', 'F', '09-08-2007', 8200000),

    ('NV00000008', N'TRƯƠNG NGUYỄN HOÀI MI',
     '0911234574', 'hoaimi@gmail.com', 'M', '11-09-2007', 7800000),

    ('NV00000009', N'NGUYỄN NGỌC HẢI NAM',
     '0911234575', 'hainam@gmail.com', 'F', '14-10-2007', 8800000),

    ('NV00000010', N'TRẦN PHƯỚC BẢO NGÂN',
     '0911234576', 'baongan@gmail.com', 'M', '16-11-2007', 9200000)
GO

-- Kiểm tra dữ liệu bảng NhanVien
SELECT * 
FROM NhanVien
GO


-- Thêm dữ liệu bảng NhaCungCap
INSERT INTO NhaCungCap
    (maNCC, tenNCC, diaChiNCC, SDT, nhanVienLienHe)
VALUES
    ('NCC0000001', N'Công ty An Phát', N'Đà Nẵng', '02361234567', N'Nguyễn Văn An'),
    ('NCC0000002', N'Công ty Bình Minh', N'TP Hồ Chí Minh', '02361234568', N'Phạm Thị Bình'),
    ('NCC0000003', N'Công ty Đại Việt', N'Quảng Nam', '02361234569', N'Trần Văn Lộc'),
    ('NCC0000004', N'Công ty Hoàng Gia', N'Đà Nẵng', '02361234570', N'Phạm Thị Hiếu'),
    ('NCC0000005', N'Công ty Minh Long', N'TP Hồ Chí Minh', '02361234571', N'Nguyễn Văn Sang'),
    ('NCC0000006', N'Công ty Phú Quý', N'Quảng Nam', '02361234572', N'Trần Thị Hồng'),
    ('NCC0000007', N'Công ty Thành Công', N'Đà Nẵng', '02361234573', N'Trần Nguyên Ngọc'),
    ('NCC0000008', N'Công ty Tiến Đạt', N'TP Hồ Chí Minh', '02361234574', N'Bùi Thị Lan'),
    ('NCC0000009', N'Công ty Việt Tiến', N'Quảng Nam', '02361234575', N'Đỗ Văn Minh'),
    ('NCC0000010', N'Công ty Hưng Thịnh', N'Đà Nẵng', '02361234576', N'Ngô Thị Ngọc')
GO
-- Kiểm tra dữ liệu bảng NhaCungCap
SELECT * 
FROM NhaCungCap
GO

-- Thêm dữ liệu bảng SanPham, mã sản phẩm phải có 3 số cuối là 3 số cuối mã sinh viên
INSERT INTO SanPham
    (maSP, tenSP, donGiaBan, soLuongHienCon, soLuongCanDuoi)
VALUES
    ('SP01211', N'Bàn phím máy tính', 250000, 100, 10),
    ('SP02211', N'Chuột máy tính', 150000, 120, 10),
    ('SP03211', N'Màn hình máy tính', 2500000, 50, 5),
    ('SP04211', N'Tai nghe', 350000, 80, 10),
    ('SP05211', N'USB 32GB', 120000, 150, 20),
    ('SP06211', N'Ổ cứng SSD', 1200000, 60, 5),
    ('SP07211', N'Webcam', 450000, 40, 5),
    ('SP08211', N'Loa máy tính', 550000, 45, 5),
    ('SP09211', N'Bàn máy tính', 1800000, 25, 3),
    ('SP10211', N'Ghế máy tính', 2200000, 30, 3)
GO
-- Kiểm tra dữ liệu bảng SanPham
SELECT * 
FROM SanPham
GO

-- Thêm dữ liệu bảng PhieuNhap, mã sản phẩm phải có 3 số cuối là 3 số kề cuối mã sinh viên

INSERT INTO PhieuNhap (maPN, ngayNhapHang, maNCC)
VALUES
    ('PN01521', '01-09-2026', 'NCC0000001'),
    ('PN02521', '02-09-2026', 'NCC0000002'),
    ('PN03521', '03-09-2026', 'NCC0000003'),
    ('PN04521', '04-09-2026', 'NCC0000004'),
    ('PN05521', '05-09-2026', 'NCC0000005'),
    ('PN06521', '06-09-2026', 'NCC0000006'),
    ('PN07521', '07-09-2026', 'NCC0000007'),
    ('PN08521', '08-09-2026', 'NCC0000008'),
    ('PN09521', '09-09-2026', 'NCC0000009'),
    ('PN10521', '10-09-2026', 'NCC0000010')
GO
-- Kiểm tra dữ liệu bảng PhieuNhap
SELECT * 
FROM PhieuNhap
GO

-- Thêm dữ liệu bảng DonDatHang_HoaDon 
INSERT INTO DonDatHang_HoaDon
    (maDH, ngayTaoDH, diaChiGiaoHang, SDTGiaoHang,
     maHoaDonDienTu, ngayThanhToan, ngayGiaoHang,
     trangThaiDonHang, maKH, maNV)
VALUES
    --khách hàng KH00000001 đặt 2 đơn hàng DH00001TDL,DH00002TDL
    ('DH00001TDL', '01-09-2026', N'12 Nguyễn Văn Linh, Thanh Bình ', '0921234567',
     'HD00000001', '02-09-2026', '03-09-2026',
     N'Đã giao', 'KH00000001', 'NV00000001'),
    
    ('DH00002TDL', '02-09-2026', N'132 Lý Tự Trọng, Thuận Phước', '0921234568',
     'HD00000002', '03-09-2026', '04-09-2026',
     N'Đã giao', 'KH00000001', 'NV00000010'),
    --nhân viên NV00000002 xử lý 2 đơn hàng DH00003TDL,DH00004TDL
    ('DH00003TDL', '03-09-2026', N'18 Trần Phú, Hội An', '0921234569',
     'HD00000003', '04-09-2026', '05-09-2026',
     N'Đã giao', 'KH00000002', 'NV00000002'),

    ('DH00004TDL', '04-09-2026', N'30 Ngô Quyền, Sơn Trà', '0921234570',
     'HD00000004', '05-09-2026', '06-09-2026',
     N'Đã giao', 'KH00000003', 'NV00000002'),

    ('DH00005TDL', '05-09-2026', N'45 Lê Lợi, Quận 1', '0921234571',
     'HD00000005', '06-09-2026', '07-09-2026',
     N'Đã giao', 'KH00000004', 'NV00000004'),
     -- 2 đơn hàng DH00006TDL, DH00007TDL có cùng địa chỉ giao hàng
    ('DH00006TDL', '06-09-2026', N'50 Nguyễn Lương Bằng, Hòa Khánh Bắc', '0921234572',
     'HD00000006', '07-09-2026', '08-09-2026',
     N'Đã giao', 'KH00000005', 'NV00000005'),

    ('DH00007TDL', '07-09-2026', N'50 Nguyễn Lương Bằng, Hòa Khánh Bắc', '0921234573',
     'HD00000007', '08-09-2026', '09-09-2026',
     N'Đã giao', 'KH00000006', 'NV00000006'),

    ('DH00008TDL', '08-09-2026', N'16 Cách Mạng Tháng 8', '0921234574',
     'HD00000008', '09-09-2026', '10-09-2026',
     N'Đã giao', 'KH00000007', 'NV00000007'),

    ('DH00009TDL', '09-09-2026', N'60 Hồ Xuân Hương', '0921234575',
     'HD00000009', '10-09-2026', '11-09-2026',
     N'Đã giao', 'KH00000008', 'NV00000008'),

    ('DH00010TDL', '10-09-2026', N'72 Nguyễn Đình Chiểu', '0921234576',
     'HD00000010', '11-09-2026', '12-09-2026',
     N'Đã giao', 'KH00000009', 'NV00000009')
GO

-- Kiểm tra dữ liệu DonDatHang_HoaDon
SELECT * 
FROM DonDatHang_HoaDon
GO

-- Thêm dữ liệu bảng ChiTietPhieuNhap

INSERT INTO ChiTietPhieuNhap
    (maPN, maSP, soLuongNhap, giaNhap)
VALUES
    -- phiếu nhập PN01521 chứa 2 sản phẩm SP01211, SP02211
    -- sản phẩm SP01211 xuất hiện ở 2 phiếu nhập PN01521, PN02521 
    ('PN01521', 'SP01211', 20, 180000),
    ('PN01521', 'SP02211', 30, 90000),
    ('PN02521', 'SP01211', 15, 180000),
    ('PN02521', 'SP03211', 10, 2000000),
    ('PN03521', 'SP04211', 25, 250000),
    ('PN04521', 'SP05211', 40, 80000),
    ('PN05521', 'SP06211', 12, 950000),
    ('PN06521', 'SP07211', 15, 300000),
    ('PN07521', 'SP08211', 10, 400000),
    ('PN08521', 'SP09211', 8, 1400000)
GO
-- Kiểm tra dữ liệu ChiTietPhieuNhap
SELECT * 
FROM ChiTietPhieuNhap
GO

-- Thêm dữ liệu bảng ChiTietDonHang
INSERT INTO ChiTietDonHang
    (maDH, maSP, soLuongDat, donGia)
VALUES
    ('DH00001TDL', 'SP01211', 2, 250000),
    ('DH00001TDL', 'SP02211', 1, 150000),
    ('DH00002TDL', 'SP01211', 3, 250000),
    ('DH00002TDL', 'SP03211', 1, 2500000),
    ('DH00003TDL', 'SP04211', 2, 350000),
    ('DH00004TDL', 'SP05211', 4, 120000),
    ('DH00005TDL', 'SP06211', 1, 1200000),
    ('DH00006TDL', 'SP07211', 2, 450000),
    ('DH00007TDL', 'SP08211', 1, 550000),
    ('DH00008TDL', 'SP09211', 1, 1800000)
GO
-- Kiểm tra dữ liệu ChiTietDonHang
SELECT * 
FROM ChiTietDonHang
GO

-- Thêm dữ liệu bảng KhuyenMai
INSERT INTO KhuyenMai
    (tenKM, MoTa, NgayBatDau, NgayKetThuc, PhanTramGiam)
VALUES
    (N'Khuyến mãi 1', N'Giảm giá thiết bị', '01-09-2026', '30-09-2026', 5),
    (N'Khuyến mãi 2', N'Ưu đãi bàn phím', '01-09-2026', '30-09-2026', 10),
    (N'Khuyến mãi 3', N'Ưu đãi chuột', '01-09-2026', '30-09-2026', 15),
    (N'Khuyến mãi 4', N'Giảm giá màn hình', '01-09-2026', '30-09-2026', 20),
    (N'Khuyến mãi 5', N'Ưu đãi tai nghe', '01-09-2026', '30-09-2026', 8),
    (N'Khuyến mãi 6', N'Giảm giá USB', '01-09-2026', '30-09-2026', 12),
    (N'Khuyến mãi 7', N'Ưu đãi ổ cứng', '01-09-2026', '30-09-2026', 7),
    (N'Khuyến mãi 8', N'Giảm giá webcam', '01-09-2026', '30-09-2026', 9),
    (N'Khuyến mãi 9', N'Ưu đãi loa', '01-09-2026', '30-09-2026', 11),
    (N'Khuyến mãi 10', N'Giảm giá bàn ghế', '01-09-2026', '30-09-2026', 18)
GO
-- Kiểm tra dữ liệu KhuyenMai
SELECT * 
FROM KhuyenMai
GO

-- Thêm dữ liệu bảng KhuyenMai_SP
INSERT INTO KhuyenMai_SP (maKM, maSP)
VALUES
    (1, 'SP01211'),
    (1, 'SP02211'),
    (3, 'SP03211'),
    (4, 'SP04211'),
    (5, 'SP05211'),
    (6, 'SP06211'),
    (7, 'SP07211'),
    (8, 'SP08211'),
    (9, 'SP09211'),
    (10, 'SP10211')
GO
-- Kiểm tra dữ liệu KhuyenMai_SP
SELECT * 
FROM KhuyenMai_SP
GO

-- Thêm dữ liệu bảng POSITION
INSERT INTO POSITION (PositionName)
VALUES
    (N'Nhân viên bán hàng'),
    (N'Nhân viên kho'),
    (N'Nhân viên giao hàng'),
    (N'Quản lý viên')
GO
-- Kiểm tra dữ liệu POSITION
SELECT * 
FROM POSITION
GO

--Thêm dữ liệu bảng NhanVien_POSITION
INSERT INTO NhanVien_POSITION (maNV, PositionID)
VALUES
    ('NV00000001', 1),
    ('NV00000001', 2),
    ('NV00000002', 1),
    ('NV00000003', 2),
    ('NV00000004', 1),
    ('NV00000005', 3),
    ('NV00000006', 2),
    ('NV00000007', 3),
    ('NV00000008', 1),
    ('NV00000009', 4)
GO
-- Kiểm tra dữ liệu NhanVien_POSITION
SELECT * 
FROM NhanVien_POSITION
GO

-- thông tin các sản phẩm có giá bán nằm trong top 3 giá bán cao nhất
SELECT maSP, tenSP, FORMAT(donGiaBan,'C0','vn-VN') as giaban -- mã sản phẩm, tên sản phẩm, định dạng giá bán đơn vị tiền việt
FROM SanPham
WHERE donGiaBan IN
(
    SELECT DISTINCT TOP 3 donGiaBan
    FROM SanPham
    ORDER BY donGiaBan DESC
)
ORDER BY donGiaBan DESC

GO
-- thông tin sản phẩm có số lần nhập hàng về nhiều nhất
SELECT TOP 1 CTPN.maSP, tenSP, COUNT(maPN) as solannhap --mã sp, tên sp, đếm số lần nhập bằng mã phiếu nhập
FROM SanPham as SP, ChiTietPhieuNhap as CTPN
WHERE SP.maSP = CTPN.maSP
GROUP BY CTPN.maSP, tenSP-- nhóm mã pn
ORDER BY COUNT(maPN) DESC


GO
-- thống kê những sản phẩm thuộc top 3 bán chạy nhất
SELECT SP.maSP, tenSP, 
       (SELECT SUM(soLuongDat) 
        FROM ChiTietDonHang 
        WHERE maSP = SP.maSP) AS soluongban
FROM SanPham AS SP
WHERE SP.maSP IN (
    SELECT TOP 3 maSP
    FROM ChiTietDonHang
    GROUP BY maSP
    ORDER BY SUM(soLuongDat) DESC
)

GO
-- thống kê nhưng sản phẩm chưa bán được
SELECT *
FROM SanPham
WHERE maSP NOT IN(SELECT maSP
                  FROM ChiTietDonHang)

GO
-- hiển thị những đơn hàng giao thành công và thông tin cụ thể của người giao hàng
SELECT maDH, D.maNV, NV.*, PositionName, trangThaiDonHang
FROM DonDatHang_HoaDon AS D, NhanVien AS NV, POSITION AS P, NhanVien_POSITION AS CV
WHERE D.maNV = NV.maNV 
      AND NV.maNV = CV.maNV 
      AND P.PositionID = CV.PositionID
      AND trangThaiDonHang = N'Đã giao'
      AND PositionName = N'Nhân viên giao hàng'

GO
-- hiển thị những đơn hàng của khách hàng ở Đà Nẵng hoặc Quảng Nam (nên có điều kiện DN và QN, mặc định là DN hoặc QN)
SELECT maDH, D.maKH, TinhThanh, trangThaiDonHang
FROM KhachHang AS K, DonDatHang_HoaDon AS D
WHERE K.maKH = D.maKH
      AND (TinhThanh = N'Đà Nẵng' OR TinhThanh = N'Quảng Nam')


GO
-- hiển thị những sản phẩm có giá từ 500k – 2.000k 
SELECT *, FORMAT(donGiaBan,'C0','vn-VN') as giaban
FROM SanPham
WHERE donGiaBan BETWEEN 500000 AND 2000000
ORDER BY donGiaBan ASC

-- những tháng có doanh thu trên 2000000 (có tham số là định mức tiền)  
GO
-- DECLARE dùng để khai bán biến tiền
DECLARE @DinhMucTien MONEY
SET @DinhMucTien = 2000000 --gán giá trị là 2000000
SELECT YEAR(D.ngayTaoDH) AS Nam,
       MONTH(D.ngayTaoDH) AS Thang,
       SUM(CTDH.soLuongDat * CTDH.donGia) AS DoanhThu
FROM DonDatHang_HoaDon AS D, ChiTietDonHang AS CTDH
WHERE D.maDH = CTDH.maDH
GROUP BY YEAR(D.ngayTaoDH), MONTH(D.ngayTaoDH)
HAVING SUM(CTDH.soLuongDat * CTDH.donGia) > @DinhMucTien
ORDER BY Nam, Thang


GO
-- thống kê số lượng khách theo từng tỉnh/thành phố (sắp xếp giảm dần)
SELECT TinhThanh,
       COUNT(maKH) AS SoLuongKhach
FROM KhachHang
GROUP BY TinhThanh
ORDER BY SoLuongKhach DESC

GO
-- thống kê giá trung bình, giá max, giá min nhập hàng cho mỗi sản phẩm
SELECT SP.maSP, tenSP,
       AVG(CTPN.giaNhap) AS GiaNhapTrungBinh,
       MAX(CTPN.giaNhap) AS GiaNhapCaoNhat,
       MIN(CTPN.giaNhap) AS GiaNhapThapNhat
FROM SanPham AS SP, ChiTietPhieuNhap AS CTPN
WHERE SP.maSP = CTPN.maSP
GROUP BY SP.maSP, tenSP

GO
-- thống kê số lần khách hàng mua hàng của từng khách hàng (sắp xếp giảm dần) 
SELECT K.maKH, tenKH, COUNT(D.maKH) AS SoLanMua
FROM KhachHang K, DonDatHang_HoaDon D
WHERE D.maKH = K.maKH
GROUP BY K.maKH, K.tenKH
ORDER BY SoLanMua DESC

GO
-- hiển thị thông tin chi tiết của các sản phẩm mà có số lần nhập hàng nhiều nhất  
SELECT TOP 1 WITH TIES maSP, COUNT(*) AS SoLanNhap  -- dùng để lấy dòng đứng đầu và tất cả các dòng đồng hạng với dòng đó theo điều kiện sắp xếp ORDER BY
FROM ChiTietPhieuNhap
GROUP BY maSP
ORDER BY COUNT(*) DESC

GO
-- hiển thị thông tin chi tiết của các nhà cung cấp mà có số lần nhập hàng lớn hơn 3 
SELECT *
FROM NhaCungCap
WHERE maNCC IN (
    SELECT maNCC
    FROM PhieuNhap
    GROUP BY maNCC
    HAVING COUNT(*) > 3
)

GO
--sửa hóa đơn thành null
alter table DonDatHang_HoaDon
    alter column maHoaDonDienTu varchar(10) NULL


GO
-- Hiển thị những đơn hàng không cần được xuất hóa đơn (nghĩa là cột Hóa đơn điện tử không có giá trị) 
SELECT *
FROM DonDatHang_HoaDon
WHERE maHoaDonDienTu IS NULL
GO

-- 1.a Hãy xuất dạng Text giá tiền của những sản phẩm có giá tiền lớn nhất 
SELECT FORMAT(MAX(donGiaBan), 'C0', 'vi-VN') AS GiaTienLonNhat
FROM SanPham

GO
-- 1.b Hãy viết đoạn lệnh để lấy giá trị id lớn nhất của mã sản phẩm (tách phần chữ và số riêng biệt); 
DECLARE @id int
select @id = right(max(maKH),8)
from KhachHang
GO
-- 1.c Hãy viết đoạn lệnh để tìm giá trị id tiếp theo của bảng sản phẩm 
-- bằng cách lấy mã lớn nhất và tăng thêm 1 đơn vị, và viết câu lệnh chèn dữ liệu vào bảng sản phẩm với id tiếp theo vừa tìm được đó; 
CREATE PROCEDURE prTimMaKH
        @khn char(10) output
AS
BEGIN
    DECLARE @so int
    select @so = right(max(maKH),8)
    from KhachHang

    set @khn  = concat('KH', format(@so+1,'D8'))
END
GO

DECLARE @khn char(10) 
exec prTimMaKH @khn output
print @khn
GO
-- 1.d Hãy viết đoạn lệnh để đếm số lần mua hàng của từng khách hàng, 
-- nếu số lần mua lớn hơn hoặc bằng 10 thì ghi ‘Khách hàng thân thiết’, ngược lại ghi ‘Khách hàng tiềm năng’ 
SELECT 
    K.maKH, tenKH,
    (SELECT COUNT(*)
     FROM DonDatHang_HoaDon D
     WHERE D.maKH = K.maKH) AS SoLanMua,

    CASE
        WHEN (SELECT COUNT(*)
              FROM DonDatHang_HoaDon D
              WHERE D.maKH = K.maKH) >= 10
        THEN N'Khách hàng thân thiết'
        ELSE N'Khách hàng tiềm năng'
    END AS LoaiKhachHang

FROM KhachHang K
GO

-- 1.e Hãy viết đoạn lệnh để tính tiền cho đơn hàng mới nhất (đơn hàng vừa được mua).  
DECLARE @MaDHMoiNhat CHAR(10)
DECLARE @TongTienHang MONEY
DECLARE @TongTienPhaiTra MONEY

-- Lấy mã đơn hàng mới nhất.
SELECT TOP 1 @MaDHMoiNhat = maDH
FROM DonDatHang_HoaDon
ORDER BY ngayTaoDH DESC, maDH DESC

-- Tính tổng tiền hàng.
SELECT @TongTienHang = ISNULL(SUM(soLuongDat * donGia), 0)
FROM ChiTietDonHang
WHERE maDH = @MaDHMoiNhat

-- điều kiện tính tiền.
-- 1.e.i Nếu tổng tiền lớn hơn 1.000.000 thì áp dụng giảm 10% và cập nhật lại tổng tiền mới cần trả; 
IF @TongTienHang > 1000000
    SET @TongTienPhaiTra = @TongTienHang * 0.90
-- 1.e.ii Nếu tổng tiền từ 400.000 đến dưới 1.000.000 thì tổng tiền không cần cộng phí ship; 
ELSE IF @TongTienHang >= 400000
    SET @TongTienPhaiTra = @TongTienHang
-- 1.e.iii Nếu tổng tiền nhỏ hơn 400.000 thì tổng tiền gồm tổng tiền hàng và phí ship (giả sử phí ship là 40.000) 
ELSE
    SET @TongTienPhaiTra = @TongTienHang + 40000

-- Cập nhật tổng tiền phải trả vào đơn hàng.
UPDATE DonDatHang_HoaDon
SET TongTien = @TongTienPhaiTra
WHERE maDH = @MaDHMoiNhat

-- Hiển thị kết quả.
SELECT @MaDHMoiNhat AS MaDonHangMoiNhat,
       @TongTienHang AS TongTienHang,
       @TongTienPhaiTra AS TongTienPhaiTra
GO
-- 1.f Hãy viết đoạn lệnh để thực hiện yêu cầu: kiểm tra xem có đơn hàng nào mà tồn tại số lượng mua lớn hơn số lượng hiện có 
--> nếu có thì cập nhật số lượng hiện còn của các sản phẩm nằm trong giỏ hàng mà có số lượng đặt lớn hơn số lượng hiện còn 
--bằng cách gán về số lượng đặt là 0 
IF EXISTS
(
    SELECT *
    FROM ChiTietDonHang CT
        JOIN SanPham SP 
            ON CT.maSP = SP.maSP
    WHERE CT.soLuongDat > SP.soLuongHienCon
)
BEGIN
    -- Cập nhật số lượng đặt về 0 nếu vượt tồn kho.
    UPDATE CT
    SET soLuongDat = 0
    FROM ChiTietDonHang CT
        JOIN SanPham SP 
            ON CT.maSP = SP.maSP
    WHERE CT.soLuongDat > SP.soLuongHienCon
    PRINT N'Đã cập nhật số lượng đặt về 0 đối với các sản phẩm đặt vượt tồn kho.'
END
ELSE
BEGIN
    PRINT N'Không có sản phẩm nào được đặt vượt số lượng hiện có.'
END

-- Hiển thị chi tiết đơn hàng sau khi cập nhật.
SELECT *
FROM ChiTietDonHang
GO

-- 1.g Viết đoạn lệnh để tính khuyến mãi theo điều kiện sau: 
-- nếu đơn hàng trên 1 triệu thì được giảm 10%, cứ tăng thêm 1 triệu nữa thì được giảm thêm 2% nữa (tối đa giảm 30%) 
SELECT 
    K.maKH,
    K.tenKH,

    (SELECT COUNT(*)
     FROM DonDatHang_HoaDon D
     WHERE D.maKH = K.maKH) AS SoLanMua,

    CASE
        WHEN (SELECT COUNT(*)
              FROM DonDatHang_HoaDon D
              WHERE D.maKH = K.maKH) > 5
        THEN N'Khách Vip'
        ELSE N'Khách tiềm năng'
    END AS PhanLoai

FROM KhachHang K
GO
-- 1.h Viết đoạn lệnh để đếm số lần mua của mỗi khách hàng, nếu số lần mua trên 5 thì hiển thị “Khách Vip”, ngược lại hiển thị “Khách tiềm năng” 
SELECT K.maKH, tenKH,
       (SELECT COUNT(D.maKH)
        FROM DonDatHang_HoaDon D
        WHERE D.maKH = K.maKH) AS SoLanMua,
       CASE
           WHEN (SELECT COUNT(*)
                 FROM DonDatHang_HoaDon D
                 WHERE D.maKH = K.maKH) > 5
           THEN N'Khách Vip'
           ELSE N'Khách tiềm năng'
       END AS PhanLoai
FROM KhachHang K
GO

-- Viết các thủ tục 
-- 2.a Tăng tự động các column ID cho tất cả các table được sinh từ thực thể mạnh 
--(viết cả hàm và thủ tục để thực hiện việc này) 
-- thủ tục
CREATE OR ALTER PROCEDURE prTimMaKH
    @MaKH CHAR(10) OUTPUT
AS
BEGIN
    DECLARE @So INT
    SELECT @So = RIGHT(MAX(maKH), 8)
    FROM KhachHang
    SET @MaKH = CONCAT('KH', FORMAT(@So + 1, 'D8'))
END
GO

-- Kiểm tra thủ tục
DECLARE @MaKH CHAR(10)
EXEC prTimMaKH @MaKH OUTPUT
PRINT @MaKH
GO

-- 2.a Viết hàm tăng tự động các column ID cho tất cả các table được sinh từ thực thể mạnh 
CREATE FUNCTION fn_TimMaKH()
RETURNS CHAR(10)
AS
BEGIN
    DECLARE @So INT
    DECLARE @MaKH CHAR(10)
    SELECT @So = RIGHT(MAX(maKH), 8)
    FROM KhachHang
    SET @MaKH = CONCAT('KH', FORMAT(@So + 1, 'D8'))
    RETURN @MaKH
END
GO

-- Kiểm tra hàm
SELECT dbo.fn_TimMaKH() AS MaKH_TiepTheo
GO

-- 2.b thống kê các sản phẩm bán chạy (có tham số) 
-- thủ tục
CREATE PROCEDURE pr_ThongKeSanPhamBanChay
    @SoLuong INT
AS
BEGIN
    SELECT TOP (@SoLuong)
        SP.maSP, tenSP, SUM(CT.soLuongDat) AS TongSoLuongBan
    FROM SanPham SP, ChiTietDonHang CT
    WHERE SP.maSP = CT.maSP
    GROUP BY SP.maSP, SP.tenSP
    ORDER BY SUM(CT.soLuongDat) DESC
END
GO

-- Chạy thử:
EXEC pr_ThongKeSanPhamBanChay 3
GO

-- 2.c những tháng có doanh thu trên 200000 (có tham số là định mức tiền) 
-- thủ tục
CREATE PROCEDURE pr_ThongKeDoanhThuTheoThang
    @DinhMucTien MONEY
AS
BEGIN
    SET NOCOUNT ON
    SELECT YEAR(D.ngayTaoDH) AS Nam,
           MONTH(D.ngayTaoDH) AS Thang,
           SUM(CT.soLuongDat * CT.donGia) AS DoanhThu
    FROM DonDatHang_HoaDon D
    JOIN ChiTietDonHang CT ON D.maDH = CT.maDH
    GROUP BY YEAR(D.ngayTaoDH), MONTH(D.ngayTaoDH)
    HAVING SUM(CT.soLuongDat * CT.donGia) > @DinhMucTien
    ORDER BY Nam, Thang
END
GO

-- Tìm các tháng có doanh thu trên 200.000 đồng.
EXEC pr_ThongKeDoanhThuTheoThang @DinhMucTien = 200000
GO

-- 2.d thống kê số lượng khách nhau theo từng tỉnh/thành phố (sắp xếp giảm dần) 
-- thủ tục
CREATE PROCEDURE pr_ThongKeKhachHangTheoTinhThanh
AS
BEGIN
    SELECT TinhThanh, COUNT(*) AS SoLuongKhachHang
    FROM KhachHang
    GROUP BY TinhThanh
    ORDER BY SoLuongKhachHang DESC
END
GO

-- Chạy thử.
EXEC pr_ThongKeKhachHangTheoTinhThanh
GO

-- 2.e thống kê giá trung bình, giá max, giá min ở các phiếu nhập hàng cho mỗi sản phẩm 
-- thủ tục
CREATE PROCEDURE pr_ThongKeGiaNhapSanPham
AS
BEGIN
    SELECT SP.maSP, tenSP,
           AVG(CT.giaNhap) AS GiaNhapTrungBinh,
           MAX(CT.giaNhap) AS GiaNhapCaoNhat,
           MIN(CT.giaNhap) AS GiaNhapThapNhat
    FROM SanPham SP
    JOIN ChiTietPhieuNhap CT ON SP.maSP = CT.maSP
    WHERE CT.giaNhap IS NOT NULL
    GROUP BY SP.maSP, SP.tenSP
    ORDER BY SP.maSP
END
GO

-- Chạy thử.
EXEC pr_ThongKeGiaNhapSanPham
GO

-- 2.f thống kê số lần khách hàng mua hàng (sắp xếp giảm dần) 
-- thủ tục
CREATE PROCEDURE pr_ThongKeSoLanMuaCuaKhachHang
AS
BEGIN
    SELECT K.maKH, tenKH,
           COUNT(D.maDH) AS SoLanMua
    FROM KhachHang K
    LEFT JOIN DonDatHang_HoaDon D ON K.maKH = D.maKH
    GROUP BY K.maKH, K.tenKH
    ORDER BY SoLanMua DESC
END
GO

-- Chạy thử.
EXEC pr_ThongKeSoLanMuaCuaKhachHang;
GO

-- 2.g thông kê năm có doanh thu lớn nhất (cả thông tin về năm và thông tin về doanh thu) è phải dùng thủ tục (vì có 2 giá trị đầu ra) 
-- thủ tục
CREATE PROCEDURE pr_ThongKeNamDoanhThuLonNhat
    @Nam INT OUTPUT,
    @DoanhThu MONEY OUTPUT
AS
BEGIN
    SELECT TOP 1
        @Nam = YEAR(D.ngayTaoDH),
        @DoanhThu = SUM(CT.soLuongDat * CT.donGia)
    FROM DonDatHang_HoaDon D, ChiTietDonHang CT
    WHERE D.maDH = CT.maDH
    GROUP BY YEAR(D.ngayTaoDH)
    ORDER BY SUM(CT.soLuongDat * CT.donGia) DESC
END
GO

-- Chạy thử thủ tục
DECLARE @NamLonNhat INT
DECLARE @DoanhThuLonNhat MONEY

EXEC pr_ThongKeNamDoanhThuLonNhat
    @NamLonNhat OUTPUT,
    @DoanhThuLonNhat OUTPUT

SELECT
    @NamLonNhat AS NamDoanhThuLonNhat,
    @DoanhThuLonNhat AS DoanhThuLonNhat
GO

-- 1. Thành tiền khi biết đơn giá và số lượng đặt 
-- tham số vào là đơn giá và số lượng đặt 
-- viết bằng 2 cách: hàm và thủ tục
-- hàm
CREATE FUNCTION fn_ThanhTien
(
    @DonGia MONEY,
    @SoLuongDat INT
)
RETURNS MONEY
AS
BEGIN
    DECLARE @ThanhTien MONEY
    SET @ThanhTien = @DonGia * @SoLuongDat
    RETURN @ThanhTien
END
GO

-- Chạy thử
SELECT dbo.fn_ThanhTien(250000, 2) AS ThanhTien
GO

-- 1. thủ tục: Thành tiền khi biết đơn giá và số lượng đặt
CREATE PROCEDURE pr_ThanhTien
    @DonGia MONEY,
    @SoLuongDat INT,
    @ThanhTien MONEY OUTPUT
AS
BEGIN
    SET @ThanhTien = @DonGia * @SoLuongDat
END
GO

-- Chạy thử
DECLARE @KetQua MONEY
EXEC pr_ThanhTien 250000, 2, @KetQua OUTPUT
PRINT @KetQua
GO

-- 2. tổng tiền cho mỗi đơn hàng 
-- viết thủ tục (không dùng hàm được)
-- không tham số vào và cũng không tham số ra
CREATE PROCEDURE pr_TongTienMoiDonHang
AS
BEGIN
    UPDATE DonDatHang_HoaDon
    SET TongTien =
    (
        SELECT ISNULL(SUM(CT.soLuongDat * CT.donGia), 0)
        FROM ChiTietDonHang CT
        WHERE CT.maDH = DonDatHang_HoaDon.maDH
    )
END
GO

-- chạy thử
EXEC pr_TongTienMoiDonHang
GO

-- kiểm tra kết quả
SELECT maDH, TongTien
FROM DonDatHang_HoaDon
GO

-- 3. tổng tiền khi biết mã đơn hàng 
-- viết hàm hoặc thủ tục với 1 tham số ra
-- tham số vào là mã đơn hàng 
CREATE PROCEDURE pr_TinhTongTienTheoMaDH
    @MaDH CHAR(10),
    @TongTien MONEY OUTPUT
AS
BEGIN
    SELECT @TongTien = ISNULL(SUM(soLuongDat * donGia), 0)
    FROM ChiTietDonHang
    WHERE maDH = @MaDH
END
GO

-- Chạy thử
DECLARE @KetQua MONEY
EXEC pr_TinhTongTienTheoMaDH 'DH00001TDL', @KetQua OUTPUT
PRINT @KetQua
GO

-- 4. tính thành tiền sau khi đã áp dụng khuyến mãi khi biết mã khuyến mãi, số lượng bán, đơn giá 
-- viết hàm hoặc thủ tục với 1 tham số ra
-- tham số vào mã km, slb, dg
CREATE FUNCTION fn_ThanhTienSauKhuyenMai
(
    @makm INT,
    @slb INT,
    @dg MONEY
)
RETURNS MONEY
AS
BEGIN
    DECLARE @PhanTramGiam DECIMAL(5,2)
    DECLARE @ThanhTien MONEY

    SELECT @PhanTramGiam = PhanTramGiam
    FROM KhuyenMai
    WHERE maKM = @makm

    SET @ThanhTien =
        @slb * @dg * (1 - @PhanTramGiam / 100.0)

    RETURN @ThanhTien
END
GO

-- Chạy thử: khuyến mãi mã 1, số lượng 2, đơn giá 250000
SELECT dbo.fn_ThanhTienSauKhuyenMai(1, 2, 250000)
       AS ThanhTienSauKhuyenMai
GO

-- 5. tổng tiền thu vào theo từng tháng – năm, hoặc từ ngày đến ngày (hoặc ngày bắt đầu và ngày kết thúc)  
-- viết hàm hoặc thủ tục với 1 tham số ra
-- 2 tham số vào: date1 và date2 (day/date )
-- 2 tham số vào: month và year
CREATE FUNCTION fn_TongTienTheoThangNam
(
    @month INT,
    @year INT
)
RETURNS MONEY
AS
BEGIN
    DECLARE @TongTien MONEY
    SELECT @TongTien = ISNULL(SUM(CT.soLuongDat * CT.donGia), 0)
    FROM DonDatHang_HoaDon D, ChiTietDonHang CT
    WHERE D.maDH = CT.maDH
          AND MONTH(D.ngayTaoDH) = @month
          AND YEAR(D.ngayTaoDH) = @year
    RETURN @TongTien
END
GO

-- Chạy thử: Tính doanh thu tháng 9 năm 2026
SELECT dbo.fn_TongTienTheoThangNam(9, 2026)
       AS TongTien
GO
-- Tuần 14: Hàm
-- 1. Thành tiền khi biết đơn giá và số lượng đặt 
-- tham số vào là đơn giá và số lượng đặt 
CREATE FUNCTION fn_tinhThanhTien
(
    @dg MONEY,
    @sld INT
)
RETURNS MONEY
AS
BEGIN
    RETURN (@dg * @sld)
END
GO

-- Chạy thử
SELECT dbo.fn_tinhThanhTien(soLuongDat, DonGia) AS ThanhTien
from ChiTietDonHang
GO

-- 2.tổng tiền cho mỗi đơn hàng khi biết mã đơn hàng 
-- tham số vào là mã đơn hàng 
CREATE FUNCTION fn_TongTien
(
    @MaDH CHAR(10)
)
RETURNS MONEY
AS
BEGIN
    DECLARE @TongTien MONEY
    SELECT @TongTien = SUM(soLuongDat * donGia)
    FROM ChiTietDonHang
    WHERE maDH = @MaDH
    RETURN ISNULL(@TongTien, 0)
END
GO

-- Chạy thử
SELECT dbo.fn_TongTien(maDH) AS TongTien
from ChiTietDonHang
GO

-- 3.tính thành tiền sau khi đã áp dụng khuyến mãi khi biết mã khuyến mãi, số lượng bán, đơn giá 
-- tham số vào là gì? tham số vào là mã khuyến mãi, số lượng bán, đơn giá
CREATE FUNCTION fn_ThanhTien_KhuyenMai
(
    @MaKM INT,
    @SoLuongBan INT,
    @DonGia MONEY
)
RETURNS MONEY
AS
BEGIN
    DECLARE @PhanTramGiam DECIMAL(5,2)
    DECLARE @ThanhTien MONEY

    -- Lấy phần trăm giảm giá theo mã khuyến mãi
    SELECT @PhanTramGiam = PhanTramGiam
    FROM KhuyenMai
    WHERE maKM = @MaKM

    -- Nếu mã khuyến mãi không tồn tại thì trả về NULL
    IF @PhanTramGiam IS NULL
        RETURN NULL

    -- Tính thành tiền sau khi giảm giá
    SET @ThanhTien =
        @SoLuongBan * @DonGia * (1 - @PhanTramGiam / 100.0)

    RETURN @ThanhTien
END
GO

-- Chạy thử
SELECT dbo.fn_ThanhTien_KhuyenMai(1, 2, 250000)
       AS ThanhTienSauKhuyenMai
GO

-- 4.tổng tiền thu vào theo từng tháng – năm, hoặc từ ngày đến ngày (hoặc ngày bắt đầu và ngày kết thúc) 
-- tham số vào là gì? -- tham số vào là tháng và năm
CREATE FUNCTION fn_TongTienTheoNamThang
(
    @Thang INT,
    @Nam INT
)
RETURNS MONEY
AS
BEGIN
    DECLARE @TongTien MONEY

    SELECT @TongTien = SUM(CT.soLuongDat * CT.donGia)
    FROM DonDatHang_HoaDon D, ChiTietDonHang CT
    WHERE D.maDH = CT.maDH
          AND MONTH(D.ngayThanhToan) = @Thang
          AND YEAR(D.ngayThanhToan) = @Nam

    RETURN ISNULL(@TongTien, 0)
END
GO

-- Chạy thử: Tính tổng tiền thu vào tháng 9 năm 2026
SELECT dbo.fn_TongTienTheoNamThang(9, 2026)
       AS TongTienThuVao
GO

-- TUẦN 15: Trigger
-- xem trước cập nhật
select *
from ChiTietDonHang
select *
from SanPham
GO
-- a. Khi insert ở bảng ChiTietDonHang 
CREATE TRIGGER tg_Insert_ChiTietDonHang
ON ChiTietDonHang
AFTER INSERT
AS
BEGIN
    -- a. giảm số lượng tương ứng đã mua trong bảng SanPham 
    UPDATE SanPham
    SET soLuongHienCon = soLuongHienCon - i.soLuongDat
    FROM Inserted AS i 
    WHERE SanPham.maSP = i.maSP

    -- b. cập nhật đơn giá bán ở bảng ChiTietDonHang theo giá bán hiện tại 
    -- (được lưu ở bảng SanPham)
    UPDATE ChiTietDonHang
    SET donGia = SP.donGiaBan
    FROM SanPham AS SP
        JOIN Inserted AS i 
            ON SP.maSP = i.maSP
    WHERE ChiTietDonHang.maDH = i.maDH 
        and ChiTietDonHang.maSP = i.maSP
END
GO

-- insert 
insert into ChiTietDonHang
values ('DH00008TDL', 'SP07211',9,0),
        ('DH00003TDL', 'SP02211',9,0)
GO
-- xem sau khi cập nhật
select *
from ChiTietDonHang
select *
from SanPham
GO
----------------------------------------------
-- xem trước khi xóa
select *
from ChiTietDonHang
select *
from SanPham
GO

-- b. Khi delete ở bảng ChiTietDonHang 
CREATE TRIGGER tg_Delete_ChiTietDonHang
ON ChiTietDonHang
AFTER DELETE
AS
BEGIN
    -- i. tăng số lượng tương ứng đã mua trong bảng SanPham
    UPDATE SanPham
    SET soLuongHienCon = soLuongHienCon + D.soLuongDat
    FROM deleted AS D 
    WHERE SanPham.maSP = D.maSP
END
GO

-- delete
DELETE FROM ChiTietDonHang
WHERE maDH = 'DH00008TDL'
  AND maSP = 'SP07211'
GO

-- xem sau khi xóa
select *
from ChiTietDonHang
select *
from SanPham
GO
------------------------------------------------
-- xem trước khi update
select *
from ChiTietDonHang
select *
from SanPham
GO

-- c. Khi update ở bảng ChiTietDonHang 
CREATE TRIGGER tg_Update_ChiTietDonHang
ON ChiTietDonHang
AFTER UPDATE
AS
BEGIN
    -- i. cập nhật số lượng còn tương ứng đã thay đổi ở bảng SanPham
    -- ii. lưu ý không có bảng Updated.
    UPDATE SanPham
    SET soLuongHienCon = soLuongHienCon + D.soLuongDat - I.soLuongDat
    FROM Inserted AS I
        JOIN Deleted AS D
            ON I.maDH = D.maDH
           AND I.maSP = D.maSP
    WHERE SanPham.maSP = I.maSP
END
GO

--update
UPDATE ChiTietDonHang
SET soLuongDat = 15
WHERE maDH = 'DH00003TDL'
  AND maSP = 'SP02211'
GO

-- xem sau khi update
select *
from ChiTietDonHang
select *
from SanPham
GO
-------------------------------------------------
-- xem trước insert 
select *
from ChiTietPhieuNhap
select *
from SanPham
GO

-- d. Khi insert ở bảng bảng ChiTietPhieuNhap 
CREATE TRIGGER tg_Insert_ChiTietPhieuNhap
ON ChiTietPhieuNhap
AFTER INSERT
AS
BEGIN
    -- a. tăng số lượng ở bảng SanPham  
    UPDATE SanPham
    SET soLuongHienCon = soLuongHienCon + i.soLuongNhap
    FROM inserted AS i 
    WHERE SanPham.maSP = i.maSP

    -- b. cập nhật giá bán ở bảng SanPham để đảm bảo lãi 30% khi bán một sản phẩm
    UPDATE SanPham
    SET donGiaBan = i.giaNhap * 1.3
    FROM inserted AS i 
    WHERE SanPham.maSP = i.maSP
END
GO

-- insert 
insert into ChiTietPhieuNhap
values ('PN01521', 'SP04211',5,250000),
        ('PN02521', 'SP05211',3,80000)
GO

-- xem sau khi insert 
select *
from ChiTietPhieuNhap
select *
from SanPham
GO
-----------------------------------------------
-- xem trước khi delete
select *
from ChiTietPhieuNhap
select *
from SanPham
GO

-- e. Khi delete ở bảng ChiTietPhieuNhap 
CREATE TRIGGER tg_Delete_ChiTietPhieuNhap
ON ChiTietPhieuNhap
AFTER DELETE
AS
BEGIN
    if exists (select *
				from SanPham as s
                    join Deleted AS d
                        on s.maSP = d.maSP
				where soLuongHienCon < 0)
	    begin
		    print N'Bạn đã xóa sản phẩm đã nhập --> số lượng còn bị âm!'
		    rollback transaction --giao tác
	    end
    else
    -- i. giảm số lượng tương ứng đã nhập trong bảng SanPham 
    UPDATE SanPham
    SET soLuongHienCon = soLuongHienCon - d.soLuongNhap
    FROM Deleted AS d
    WHERE SanPham.maSP = d.maSP
    
        commit
END
GO

-- delete 
DELETE FROM ChiTietPhieuNhap
WHERE maPN = 'PN04521'
  AND maSP = 'SP05211'
GO

-- xem sau khi delete
select *
from ChiTietPhieuNhap
select *
from SanPham
GO
------------------------------------------
-- xem trước khi update
select *
from ChiTietPhieuNhap
select *
from SanPham
GO

-- f. Khi update ở bảng ChiTietPhieuNhap 
CREATE TRIGGER tg_Update_ChiTietPhieuNhap
ON ChiTietPhieuNhap
AFTER UPDATE
AS
BEGIN
    -- i. cập nhật số lượng còn tương ứng đã thay đổi ở bảng SanPham
    -- ii. lưu ý không có bảng Updated.
    UPDATE SanPham
    SET soLuongHienCon = soLuongHienCon + i.soLuongNhap - d.soLuongNhap
    FROM Inserted AS i
        JOIN Deleted AS d
            ON i.maPN = d.maPN
            AND i.maSP = d.maSP
    WHERE SanPham.maSP = i.maSP
END
GO
--update
UPDATE ChiTietPhieuNhap
SET soLuongNhap = 15
WHERE maPN = 'PN01521'
  AND maSP = 'SP01211'
GO

-- xem sau khi update
select *
from ChiTietPhieuNhap
select *
from SanPham
GO

