CREATE DATABASE Doan1;
GO

USE Doan1;
GO
CREATE TABLE tb_Role (
    RoleId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    RoleName NVARCHAR(50) NULL,       -- Tên vai trò (Admin, Bác sĩ, Bệnh nhân, Lễ tân)
    Description NVARCHAR(100) NULL
);

  --- BẢNG TÀI KHOẢN NGƯỜI DÙNG
CREATE TABLE tb_Account (
    AccountId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Username NVARCHAR(50) NULL,
    Password NVARCHAR(50) NULL,
    FullName NVARCHAR(100) NULL,
    Phone NVARCHAR(50) NULL,
    Email NVARCHAR(100) NULL,
    RoleId INT NULL,
    LastLogin DATETIME NULL,
    IsActive BIT NOT NULL DEFAULT 1,
    FOREIGN KEY (RoleId) REFERENCES tb_Role(RoleId)
);


   ---BẢNG CHUYÊN KHOA (tb_Category)
CREATE TABLE tb_Category (
    CategoryId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Title NVARCHAR(150) NULL,
    Alias NVARCHAR(150) NULL,
    Description NVARCHAR(500) NULL,
    Position INT NULL,
    SeoTitle NVARCHAR(250) NULL,
    SeoDescription NVARCHAR(500) NULL,
    SeoKeywords NVARCHAR(250) NULL,
    CreatedDate DATETIME NULL,
    CreatedBy NVARCHAR(150) NULL,
    ModifiedDate DATETIME NULL,
    ModifiedBy NVARCHAR(150) NULL
);

   ---BẢNG BÁC SĨ
CREATE TABLE tb_Doctor (
    DoctorId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    FullName NVARCHAR(150) NOT NULL,
    Gender NVARCHAR(10) NULL,
    DateOfBirth DATE NULL,
    Phone NVARCHAR(50) NULL,
    Email NVARCHAR(150) NULL,
    Address NVARCHAR(250) NULL,
    CategoryId INT NULL,                    -- Liên kết với khoa
    Position NVARCHAR(100) NULL,
    Qualification NVARCHAR(200) NULL,
    ExperienceYears INT NULL,
    Description NVARCHAR(MAX) NULL,
    Image NVARCHAR(500) NULL,
    AccountId INT NULL,                     -- Nếu bác sĩ có tài khoản đăng nhập
    CreatedDate DATETIME NULL,
    CreatedBy NVARCHAR(150) NULL,
    ModifiedDate DATETIME NULL,
    ModifiedBy NVARCHAR(150) NULL,
    IsActive BIT NOT NULL DEFAULT 1,
    FOREIGN KEY (CategoryId) REFERENCES tb_Category(CategoryId),
    FOREIGN KEY (AccountId) REFERENCES tb_Account(AccountId)
);
ALTER TABLE tb_Doctor
ADD IsNew BIT NOT NULL DEFAULT 0;
-- Tạo lại bảng dịch vụ
CREATE TABLE tb_Service (
    ServiceId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Title NVARCHAR(250) NULL,                 -- Tên dịch vụ (ví dụ: Cardiology Care)
    Alias NVARCHAR(250) NULL,                 -- Đường dẫn thân thiện (ví dụ: cardiology-care)
    Icon NVARCHAR(500) NULL,                  -- Biểu tượng / icon dịch vụ
    Image NVARCHAR(500) NULL,                 -- Hình ảnh đại diện
    ShortDescription NVARCHAR(500) NULL,      -- Mô tả ngắn
    Detail NVARCHAR(MAX) NULL,                -- Nội dung chi tiết dịch vụ
    DoctorId INT NULL,                        -- Bác sĩ phụ trách (nếu có)
    CategoryId INT NULL,                      -- Chuyên khoa liên quan
    Position INT NULL,                        -- Thứ tự hiển thị
    SeoTitle NVARCHAR(250) NULL,
    SeoDescription NVARCHAR(500) NULL,
    SeoKeywords NVARCHAR(250) NULL,
    CreatedDate DATETIME NULL,
    CreatedBy NVARCHAR(150) NULL,
    ModifiedDate DATETIME NULL,
    ModifiedBy NVARCHAR(150) NULL,
    IsNew BIT NOT NULL DEFAULT 0,             -- Đánh dấu dịch vụ mới
    IsFeatured BIT NOT NULL DEFAULT 0,        -- Hiển thị ở mục "Featured Services"
    IsActive BIT NOT NULL DEFAULT 1,          -- Trạng thái hoạt động
    FOREIGN KEY (DoctorId) REFERENCES tb_Doctor(DoctorId),
    FOREIGN KEY (CategoryId) REFERENCES tb_Category(CategoryId)
);
ALTER TABLE tb_Service
ADD Price INT NULL;
ALTER TABLE tb_Service
ADD PriceSale INT NULL;


   ---BẢNG NHÓM DỊCH VỤ (tb_ProductCategory)
   -- Nhóm loại dịch vụ
CREATE TABLE tb_ProductCategory (
    ProductCategoryId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Title NVARCHAR(150) NULL,
    Alias NVARCHAR(150) NULL,
    Description NVARCHAR(500) NULL,
    Icon NVARCHAR(500) NULL,
    Position INT NULL,
    CreatedDate DATETIME NULL,
    CreatedBy NVARCHAR(150) NULL,
    ModifiedDate DATETIME NULL,
    ModifiedBy NVARCHAR(150) NULL,
    IsActive BIT NOT NULL DEFAULT 1
);


  --- BẢNG DỊCH VỤ Y TẾ (tb_Product)
   -- Danh mục dịch vụ y tế (khám, xét nghiệm, v.v.
CREATE TABLE tb_Product (
    ProductId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Title NVARCHAR(250) NULL,
    Alias NVARCHAR(250) NULL,
    ProductCategoryId INT NULL,
    Description NVARCHAR(4000) NULL,
    Detail NVARCHAR(MAX) NULL,
    Image NVARCHAR(500) NULL,
    Price INT NULL,
    PriceSale INT NULL,
    Duration NVARCHAR(50) NULL,
    DoctorId INT NULL,
    CreatedDate DATETIME NULL,
    CreatedBy NVARCHAR(150) NULL,
    ModifiedDate DATETIME NULL,
    ModifiedBy NVARCHAR(150) NULL,
    IsNew BIT NOT NULL DEFAULT 0,
    IsPopular BIT NOT NULL DEFAULT 0,
    SlotsAvailable INT NULL,
    IsActive BIT NOT NULL DEFAULT 1,
    Star INT NULL,
    FOREIGN KEY (ProductCategoryId) REFERENCES tb_ProductCategory(ProductCategoryId),
    FOREIGN KEY (DoctorId) REFERENCES tb_Doctor(DoctorId)
);




   --BẢNG ĐÁNH GIÁ DỊCH VỤ HOẶC BÁC SĨ (tb_ProductReview)
CREATE TABLE tb_ProductReview (
    ProductReviewId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Name NVARCHAR(50) NULL,
    Phone NVARCHAR(50) NULL,
    Email NVARCHAR(50) NULL,
    CreatedDate DATETIME NULL,
    Detail NVARCHAR(500) NULL,
    Star INT NULL,
    ProductId INT NULL,
    DoctorId INT NULL,
    IsActive BIT NOT NULL DEFAULT 1,
    FOREIGN KEY (ProductId) REFERENCES tb_Product(ProductId),
    FOREIGN KEY (DoctorId) REFERENCES tb_Doctor(DoctorId)
);

   ----BẢNG TIN TỨC Y TẾ (tb_News)
CREATE TABLE tb_News (
    NewsId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Title NVARCHAR(250) NULL,
    Alias NVARCHAR(250) NULL,
    CategoryId INT NULL,
    Description NVARCHAR(4000) NULL,
    Detail NVARCHAR(MAX) NULL,
    Image NVARCHAR(500) NULL,
    SeoTitle NVARCHAR(250) NULL,
    SeoDescription NVARCHAR(500) NULL,
    SeoKeywords NVARCHAR(250) NULL,
    CreatedDate DATETIME NULL,
    CreatedBy NVARCHAR(150) NULL,
    ModifiedDate DATETIME NULL,
    ModifiedBy NVARCHAR(150) NULL,
    IsActive BIT NOT NULL DEFAULT 1,
    FOREIGN KEY (CategoryId) REFERENCES tb_Category(CategoryId)
);


  --- BẢNG LIÊN HỆ / PHẢN HỒI
CREATE TABLE tb_Contact (
    ContactId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Name NVARCHAR(150) NULL,
    Phone NVARCHAR(50) NULL,
    Email NVARCHAR(150) NULL,
    Message NVARCHAR(MAX) NULL,
    IsRead BIT NOT NULL DEFAULT 0,
    CreatedDate DATETIME NULL,
    CreatedBy NVARCHAR(150) NULL,
    ModifiedDate DATETIME NULL,
    ModifiedBy NVARCHAR(150) NULL
);

  --- BẢNG MENU WEBSITE
CREATE TABLE tb_Menu (
    MenuId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Title NVARCHAR(150) NULL,
    Alias NVARCHAR(150) NULL,
    Description NVARCHAR(500) NULL,
    Levels INT NULL,
    ParentId INT NULL,
    Position INT NULL,
    CreatedDate DATETIME NULL,
    CreatedBy NVARCHAR(150) NULL,
    ModifiedDate DATETIME NULL,
    ModifiedBy NVARCHAR(150) NULL,
    IsActive BIT NOT NULL DEFAULT 1
);
---- bảng đặt lịch 
CREATE TABLE tb_Appointment (
    AppointmentId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    FullName NVARCHAR(150) NOT NULL,
    Email NVARCHAR(150) NULL,
    Phone NVARCHAR(50) NULL,
    AppointmentDate DATE NOT NULL,
    Message NVARCHAR(1000) NULL,
    CategoryId INT NULL,
    CategoryName NVARCHAR(150) NULL, 
    DoctorId INT NULL,
    DoctorName NVARCHAR(150) NULL,     
    AccountId INT NULL,
    Status NVARCHAR(50) NOT NULL DEFAULT N'Pending',
    Price INT NULL,
    PaymentStatus BIT NOT NULL DEFAULT 0,
    CreatedDate DATETIME NOT NULL DEFAULT GETDATE(),
    CreatedBy NVARCHAR(150) NULL,
    ModifiedDate DATETIME NULL,
    ModifiedBy NVARCHAR(150) NULL,
    IsActive BIT NOT NULL DEFAULT 1,
    CONSTRAINT FK_Appointment_Category
        FOREIGN KEY (CategoryId) REFERENCES tb_Category(CategoryId),

    CONSTRAINT FK_Appointment_Doctor
        FOREIGN KEY (DoctorId) REFERENCES tb_Doctor(DoctorId),

    CONSTRAINT FK_Appointment_Account
        FOREIGN KEY (AccountId) REFERENCES tb_Account(AccountId)
);

---bảng giới thiệu
CREATE TABLE tb_About (
    AboutId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Title NVARCHAR(250) NULL,               
    Alias NVARCHAR(250) NULL,                
    ShortDescription NVARCHAR(1000) NULL,     
    Detail NVARCHAR(MAX) NULL,                
    Image NVARCHAR(500) NULL,                
    SeoTitle NVARCHAR(250) NULL,
    SeoDescription NVARCHAR(500) NULL,
    SeoKeywords NVARCHAR(250) NULL,
    CreatedDate DATETIME NULL,
    CreatedBy NVARCHAR(150) NULL,
    ModifiedDate DATETIME NULL,
    ModifiedBy NVARCHAR(150) NULL,
    IsActive BIT NOT NULL DEFAULT 1
);
ALTER TABLE tb_About
ADD CategoryId INT NULL;
ALTER TABLE tb_About
ADD CONSTRAINT FK_tb_About_tb_Category
FOREIGN KEY (CategoryId) REFERENCES tb_Category(CategoryId);
ALTER TABLE tb_About
ADD IsNew BIT NOT NULL DEFAULT 0; 

CREATE TABLE tb_AboutDetails (
    AboutDetailsId INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    AboutId INT NOT NULL,                        
    Address NVARCHAR(500) NULL,                 
    PhoneNumber NVARCHAR(50) NULL,               
    Email NVARCHAR(100) NULL,                    
    MapLink NVARCHAR(500) NULL,                 
    SocialLinks NVARCHAR(1000) NULL,             
    ContactFormText NVARCHAR(1000) NULL,        
    CreatedDate DATETIME NULL,                   
    CreatedBy NVARCHAR(150) NULL,                
    ModifiedDate DATETIME NULL,                 
    ModifiedBy NVARCHAR(150) NULL,               
    IsActive BIT NOT NULL DEFAULT 1,              
    FOREIGN KEY (AboutId) REFERENCES tb_About(AboutId)  
);

----- bảng giỏ hàng 
CREATE TABLE tb_Cart (
    CartId INT IDENTITY(1,1) PRIMARY KEY,  
    AccountId INT NOT NULL,                
    IsActive BIT NOT NULL DEFAULT 1,       
    CreatedDate DATETIME NOT NULL,          
    ModifiedDate DATETIME,                  
    FOREIGN KEY (AccountId) REFERENCES tb_Account(AccountId) 
);
---- bảng mục trong giỏ hàng 
CREATE TABLE tb_CartItem (
    CartItemId INT IDENTITY(1,1) PRIMARY KEY, 
    CartId INT NOT NULL,                        
    ServiceId INT NOT NULL,                     
    Quantity INT NOT NULL DEFAULT 1,             
    Price INT NOT NULL,                         
    CategoryName NVARCHAR(150) NULL,            
    DoctorName NVARCHAR(150) NULL,              
    FOREIGN KEY (CartId) REFERENCES tb_Cart(CartId),    
    FOREIGN KEY (ServiceId) REFERENCES tb_Service(ServiceId) 
);
-----bảng đơn hàng 
CREATE TABLE tb_Order (
    OrderId INT IDENTITY(1,1) PRIMARY KEY,  
    AccountId INT NOT NULL,                  
    TotalAmount INT NOT NULL,               
    PaymentStatus BIT NOT NULL DEFAULT 0,    
    OrderStatus NVARCHAR(50) NOT NULL DEFAULT 'Pending', 
    CreatedDate DATETIME NOT NULL,          
    ModifiedDate DATETIME,                   
    FOREIGN KEY (AccountId) REFERENCES tb_Account(AccountId)  
);
--- bảng chi tiết đơn hàng 
CREATE TABLE tb_OrderItem (
    OrderItemId INT IDENTITY(1,1) PRIMARY KEY, 
    OrderId INT NOT NULL,                         
    ServiceId INT NOT NULL,                       
    Quantity INT NOT NULL DEFAULT 1,              
    Price INT NOT NULL,                           
    CategoryName NVARCHAR(150) NULL,              
    DoctorName NVARCHAR(150) NULL,               
    FOREIGN KEY (OrderId) REFERENCES tb_Order(OrderId),   
    FOREIGN KEY (ServiceId) REFERENCES tb_Service(ServiceId) 
);

INSERT INTO tb_Role (RoleName, Description)
VALUES
(N'Quản trị viên', N'Tài khoản quản trị hệ thống'),
(N'Khách hàng', N'Tài khoản người bệnh'),
(N'Biên tập viên', N'Người viết nội dung'),
(N'Kế toán', N'Xử lý đơn hàng'),
(N'Nhân viên kho', N'Quản lý kho'),
(N'Quản lí sản phẩm ', N'Thuốc tồn'),
(N'Quản lí web', N'Web');
INSERT INTO tb_Account (Username, Password, FullName, Phone, Email, RoleId, LastLogin, IsActive)
VALUES
(N'admin1', N'123456', N'Nguyễn Văn A', N'0988112233', N'admin1@example.com', 1, GETDATE(), 1),
(N'huong', N'123456', N'Nguyễn Thị B', N'0911223344', N'user1@example.com', 2, GETDATE(), 1),
(N'thi', N'123456', N'Trần Văn C', N'0933445566', N'editor1@example.com', 3, GETDATE(), 1),
(N'phuong', N'123456', N'Lê Thị D', N'0977554433', N'accountant1@example.com', 4, GETDATE(), 1),
(N'bao', N'123456', N'Phạm Văn E', N'0966332211', N'warehouse1@example.com', 5, GETDATE(), 1),
(N'ngan1', N'123456', N'Nguyễn Thị C', N'0595387376', N'ngan1@gmail.com', 6, GETDATE(), 1),
(N'thao', N'123456', N'Phạm Văn E', N'0040453922', N'hang12@gmail.com', 7, GETDATE(), 1),
(N'hai', N'123456', N'Nguyễn Phương Thúy', N'0598457383', N'thuy23@gmail.com', 8, GETDATE(), 1);
INSERT INTO tb_Category (Title, Alias, Description, Position, CreatedDate, CreatedBy)
VALUES
(N'Tim mạch', N'tim-mach', N'Khám và điều trị bệnh tim mạch', 1, GETDATE(), N'admin1'),
(N'Thần kinh', N'than-kinh', N'Chuyên khoa thần kinh', 2, GETDATE(), N'admin1'),
(N'Tiêu hóa', N'tieu-hoa', N'Chuyên khoa tiêu hóa', 3, GETDATE(), N'admin1'),
(N'Nhi khoa', N'nhi-khoa', N'Chuyên khoa nhi', 4, GETDATE(), N'admin1'),
(N'Da liễu', N'da-lieu', N'Chuyên khoa da liễu', 5, GETDATE(), N'admin1'),
(N'Nha khoa', N'nha-khoa', N'Chuyên khoa nha khoa', 6, GETDATE(), N'admin1'),
(N'Ngoại khoa', N'ngoai-khoa', N'Chuyên khoa ngoại khoa ', 7, GETDATE(), N'admin1')
;
INSERT INTO tb_Doctor (FullName, Gender, DateOfBirth, Phone, Email, Address, CategoryId, Position, Qualification, ExperienceYears, Description, Image, AccountId, CreatedDate, CreatedBy)
VALUES
(N'Nguyễn Văn An', N'Nam', '1980-05-12', N'0911223344', N'dr.nguyenvana@example.com', N'123 Đường A, Hà Nội', 1, N'Bác sĩ trưởng khoa', N'Thuộc tim mạch', 15, N'Kinh nghiệm khám và điều trị bệnh tim', N'/assets/img/200x100/1-1-200x100.jpg', 1, GETDATE(), N'admin1'),
(N'Lê Thị Bình', N'Nữ', '1985-08-20', N'0922334455', N'dr.lethib@example.com', N'234 Đường B, Hà Nội', 2, N'Bác sĩ chuyên khoa', N'Thần kinh', 12, N'Chuyên điều trị các bệnh về thần kinh', N'/assets/img/200x100/1-2-200x100.jpg', 2, GETDATE(), N'admin1'),
(N'Nguyễn Thị Liên', N'Nữ', '1978-02-15', N'0933445566', N'dr.phamvanc@example.com', N'345 Đường C, Hà Nội', 3, N'Bác sĩ chuyên khoa', N'Tiêu hóa', 18, N'Khám và điều trị bệnh tiêu hóa', N'/assets/img/200x100/1-3-200x100.jpg', 3, GETDATE(), N'admin1'),
(N'Trần Thị Duyên', N'Nữ', '1982-11-30', N'0944556677', N'dr.tranthid@example.com', N'456 Đường D, Hà Nội', 4, N'Bác sĩ nhi khoa', N'Nhi khoa', 14, N'Chăm sóc sức khỏe trẻ em', N'/assets/img/200x100/1-4-200x100.jpg', 4, GETDATE(), N'admin1'),
(N'Nguyễn Thị Phương', N'Nữ', '1975-06-18', N'0489438821', N'dr.hoangvane@example.com', N'567 Đường E, Hà Nội', 5, N'Bác sĩ da liễu', N'Da liễu', 20, N'Chuyên điều trị các bệnh da liễu', N'/assets/img/200x100/1-10-200x100.jpg', 5, GETDATE(), N'admin1'),
(N'Trần Thị Hải', N'Nữ', '1999-01-21', N'0093892221', N'dr.hai123@gmail.com', N'11 Nguyễn Phong Sắc', 6, N'Bác sĩ Cấp cứu', N'Cấp cứu', 20, N'Chuyên điều trị các bệnh da liễu', N'/assets/img/200x100/1-11-200x100.jpg', 7, GETDATE(), N'admin1'),
(N'Nguyễn Thị Huyền', N'Nữ', '1970-04-21', N'0489438821', N'dr.huyen12@gmail.com', N'23 Đường Hà Huy Tập', 6, N'Bác sĩ Hô Hấp', N'Hô hấp', 20, N'Chuyên điều trị các bệnh da liễu', N'/assets/img/200x100/1-10-200x100.jpg', 7, GETDATE(), N'admin1'),
(N'Nguyễn Văn Quân', N'Nam', '2000-10-20', N'0499384732', N'dr.quan12@gmail.com', N'10 Đường phạm Hằng', 7, N'Bác sĩ ngoại chấn thương', N'ngoại khoa', 20, N'Chuyên điều trị các bệnh da liễu', N'/assets/img/200x100/1-8-200x100.jpg', 10, GETDATE(), N'admin1');
INSERT INTO tb_ProductCategory (Title, Alias, Description, Icon, Position, CreatedDate, CreatedBy)
VALUES
(N'Dịch vụ Tim mạch Chất lượng Cao', N'tim-mach', N'Khám tim mạch', N'icon1.png', 1, GETDATE(), N'admin1'),
(N'Dịch vụ đo huyết áp', N'huyet-ap', N'Đo huyết áp', N'icon2.png', 2, GETDATE(), N'admin1'),
(N'Phẫu thuật Chỉnh hình', N'phau-thuat-chinh-hinh', N'Phẫu thuật Chỉnh hình', N'icon3.png', 3, GETDATE(), N'admin1'),
(N'Khám tim mạch chuyên sâu', N'kham-tim-mach-chuyen-sau', N'Khám chuyên khoa tim, thần kinh...', N'icon4.png', 4, GETDATE(), N'admin1'),
(N'Vắc xin', N'vac-xin', N'Tiêm vắc xin phòng bệnh', N'icon5.png', 5, GETDATE(), N'admin1');
INSERT INTO tb_Product (Title, Alias, ProductCategoryId, Description, Detail, Image, Price, PriceSale, Duration, DoctorId, CreatedDate, CreatedBy)
VALUES
(N'Dịch vụ Tim mạch Chất lượng Cao', N'tim-mach', 1, N'Khám tim mạch', N'Bao gồm đo huyết áp, tim mạch, xét nghiệm cơ bản', N'/assets/img/200x120/1-12-200x120.jpg', 500000, 450000, N'60 phút', 1, GETDATE(), N'admin1'),
(N'Dịch vụ đo huyết áp', N'huyet-ap', 2, N'Đo huyết áp', N'Đo nồng độ hồng cầu, bạch cầu...', N'/assets/img/200x120/1-4-200x120.jpg', 200000, 180000, N'30 phút', 2, GETDATE(), N'admin1'),
(N'Phẫu thuật Chỉnh hình', N'phau-thuat-chinh-hinh', 3, N'Phẫu thuật Chỉnh hình', N'Kiểm tra gan, thận, dạ dày...', N'/assets/img/200x120/1-10-200x120.jpg', 350000, 300000, N'40 phút', 3, GETDATE(), N'admin1'),
(N'Khám tim mạch chuyên sâu', N'kham-tim-mach-chuyen-sau', 4, N'Khám và chẩn đoán bệnh tim', N'Đo điện tâm đồ, siêu âm tim...', N'/assets/img/200x120/1-11-200x120.jpg', 600000, 550000, N'50 phút', 1, GETDATE(), N'admin1'),
(N'Tiêm vắc xin phòng cúm', N'tiem-vac-xin-phong-cum', 5, N'Tiêm vắc xin phòng cúm', N'Dành cho trẻ em và người lớn', N'/assets/img/200x120/1-6-200x120.jpg', 150000, 150000, N'15 phút', NULL, GETDATE(), N'admin1'),
(N'Dịch vụ xét nghiệm ', N'dich-vu-xet-nghiem', 6, N'Cung cấp các dịch vụ xét nghiệm đa dạng, chính xác và nhanh chóng, hỗ trợ chẩn đoán hiệu quả cho bác sĩ và bệnh nhân.', N'Dành cho trẻ em và người lớn', N'/assets/img/200x120/1-8-200x120.jpg', 136666, 144433, N'20 phút', 3, GETDATE(), N'admin1');
INSERT INTO tb_ProductReview (Name, Phone, Email, CreatedDate, Detail, Star, ProductId, DoctorId)
VALUES
(N'Nguyễn Thị H', N'0981122334', N'nguyenthih@example.com', GETDATE(), N'Dịch vụ rất tốt', 5, 1, 1),
(N'Lê Văn K', N'0912233445', N'levank@example.com', GETDATE(), N'Rất hài lòng', 4, 2, 2),
(N'Phạm Thị L', N'0963344556', N'phamthil@example.com', GETDATE(), N'Dịch vụ ổn', 4, 3, 3),
(N'Trần Văn M', N'0934455667', N'tranvanm@example.com', GETDATE(), N'Bác sĩ tận tình', 5, 4, 1),
(N'Hoàng Thị N', N'0975566778', N'hoangthin@example.com', GETDATE(), N'Nhân viên nhiệt tình', 4, 5, NULL);
INSERT INTO tb_News (Title, Alias, CategoryId, Description, Detail, Image, CreatedDate, CreatedBy)
VALUES
(N'Tin tức y tế 1', N'tin-tuc-y-te-1', 1, N'Tin tức y tế tổng hợp', N'Chi tiết tin tức...', N'news1.jpg', GETDATE(), N'editor1'),
(N'Tin tức y tế 2', N'tin-tuc-y-te-2', 2, N'Tin tức thần kinh', N'Chi tiết tin tức...', N'news2.jpg', GETDATE(), N'editor1'),
(N'Tin tức y tế 3', N'tin-tuc-y-te-3', 3, N'Tin tức tiêu hóa', N'Chi tiết tin tức...', N'news3.jpg', GETDATE(), N'editor1'),
(N'Tin tức y tế 4', N'tin-tuc-y-te-4', 4, N'Tin tức nhi khoa', N'Chi tiết tin tức...', N'news4.jpg', GETDATE(), N'editor1'),
(N'Tin tức y tế 5', N'tin-tuc-y-te-5', 5, N'Tin tức da liễu', N'Chi tiết tin tức...', N'news5.jpg', GETDATE(), N'editor1');
INSERT INTO tb_Contact (Name, Phone, Email, Message, IsRead, CreatedDate, CreatedBy)
VALUES
(N'Nguyễn Văn F', N'0988776655', N'contact1@example.com', N'Tôi muốn đặt lịch khám', 0, GETDATE(), N'user1'),
(N'Lê Thị G', N'0911445566', N'contact2@example.com', N'Tôi cần tư vấn vắc xin', 0, GETDATE(), N'user1'),
(N'Phạm Văn H', N'0933556677', N'contact3@example.com', N'Tôi muốn phản hồi dịch vụ', 0, GETDATE(), N'user1'),
(N'Trần Thị I', N'0944667788', N'contact4@example.com', N'Tôi muốn đăng ký nhận tin', 0, GETDATE(), N'user1'),
(N'Hoàng Văn J', N'0955778899', N'contact5@example.com', N'Tôi có thắc mắc về giá dịch vụ', 0, GETDATE(), N'user1');
INSERT INTO tb_Menu (Title, Alias, Description, Levels, ParentId, Position, CreatedDate, CreatedBy)
VALUES
(N'Trang chủ', N'home', N'Menu trang chủ', 1, NULL, 1, GETDATE(), N'admin1'),
(N'Giới thiệu', N'gioi-thieu', N'Menu giới thiệu', 1, NULL, 2, GETDATE(), N'admin1'),
(N'Bác sĩ', N'bac-si', N'Menu bác sĩ', 1, NULL, 4, GETDATE(), N'admin1'),
(N'Dịch vụ', N'dich-vu', N'Menu dịch vụ', 1, NULL, 3, GETDATE(), N'admin1'),
(N'Liên hệ', N'Contact', N'Menu liên hệ', 1, NULL, 5, GETDATE(), N'admin1');
INSERT INTO tb_Service 
(
    Title, Alias, Icon, Image, ShortDescription, Detail,
    DoctorId, CategoryId, Position,
    SeoTitle, SeoDescription, SeoKeywords,
    CreatedDate, CreatedBy,
    IsNew, IsFeatured, IsActive
)
VALUES
-- 1. Dịch vụ Tim mạch
(N' Dịch vụ tim mạch ', N'kham-tim-mach-tong-quat', N'icon-tim-mach.png', N'/assets/img/dvu/1-1.jpg',
 N'Gói khám giúp phát hiện sớm tăng huyết áp, rối loạn nhịp, bệnh mạch vành, suy tim… phù hợp cho người có triệu chứng tim mạch, người trên 40 tuổi hoặc có yếu tố nguy cơ. Đây là bước quan trọng để theo dõi, phòng ngừa và điều trị hiệu quả các bệnh lý về tim.',
 N'Khám tim mạch tổng quát thường bao gồm việc bác sĩ khai thác triệu chứng và tiền sử để xác định các yếu tố nguy cơ như đau ngực, khó thở, thói quen sinh hoạt hay tiền sử gia đình. Sau đó bác sĩ khám lâm sàng bằng cách đo huyết áp, nghe tim, kiểm tra mạch và phù. Tiếp theo là điện tâm đồ (ECG) để ghi hoạt động điện của tim và siêu âm tim để đánh giá cấu trúc cũng như chức năng bơm máu. Cuối cùng, một số xét nghiệm máu như mỡ máu và đường huyết được thực hiện để hỗ trợ đánh giá tình trạng tim mạch tổng quát.',
 1, 1, 1,
 N'Khám tim mạch tổng quát', N'Dịch vụ tim mạch ', N'tim mạch, khám tim',
 GETDATE(), N'admin1', 1, 1, 1),

-- 2. Dịch vụ Thần kinh
(N' Dịch vụ thần kinh ', N'tu-van-than-kinh', N'icon-than-kinh.png', N'/assets/img/dvu/1-2.jpg',
 N'Dịch vụ phù hợp cho người bị đau đầu kéo dài, chóng mặt, tê bì tay chân, rối loạn giấc ngủ, suy giảm trí nhớ hoặc nghi ngờ bệnh lý thần kinh. Khám sớm giúp phát hiện kịp thời các bệnh như đau dây thần kinh, tai biến, rối loạn tiền đình, Parkinson,…',
 N'Khám chuyên sâu các bệnh lý thần kinh như đau đầu, mất ngủ hay rối loạn thần kinh thực vật thường bắt đầu bằng việc bác sĩ khai thác triệu chứng và tiền sử để hiểu kiểu đau đầu, chất lượng giấc ngủ, mức độ căng thẳng và các biểu hiện như hồi hộp hay chóng mặt. Sau đó, bác sĩ tiến hành khám thần kinh lâm sàng như kiểm tra dây thần kinh sọ, phản xạ, sức cơ, cảm giác và thăng bằng để tìm dấu hiệu bất thường. Khi cần thiết, các xét nghiệm cận lâm sàng như chụp MRI/CT, điện não đồ hoặc xét nghiệm máu sẽ được thực hiện để đánh giá sâu hơn. Ngoài ra, bệnh nhân có thể được đánh giá về giấc ngủ và tâm lý nhằm xác định yếu tố stress hay lo âu. Cuối cùng, bác sĩ đưa ra kế hoạch điều trị phù hợp, bao gồm thuốc, thay đổi lối sống, hỗ trợ giấc ngủ, hoặc các liệu pháp thư giãn và tâm lý.',
 2, 2, 2,
 N'Tư vấn thần kinh', N'dịch vụ thần kinh', N'thần kinh, đau đầu, mất ngủ',
 GETDATE(), N'admin1', 1, 0, 1),

-- 3. Dịch vụ Tiêu hóa
(N'Dịch vụ tiêu hóa', N'kham-tieu-hoa-chuyen-sau', N'icon-tieu-hoa.png', N'/assets/img/dvu/1-3.jpg',
 N'Dịch vụ phù hợp cho người thường xuyên đau bụng, đầy hơi, khó tiêu, ợ nóng, rối loạn đại tiện hoặc có bệnh lý gan – mật. Khám sớm giúp chẩn đoán chính xác và điều trị hiệu quả, hạn chế biến chứng nguy hiểm.',
 N'Khám chuyên sâu tiêu hóa thường bao gồm các bước như nội soi để quan sát trực tiếp niêm mạc dạ dày – thực quản – đại tràng, giúp phát hiện viêm loét, polyp hay các tổn thương khác. Song song, siêu âm ổ bụng được thực hiện nhằm đánh giá gan, mật, tụy và các cơ quan trong ổ bụng một cách an toàn và không xâm lấn. Sau khi có kết quả, bác sĩ sẽ tư vấn chế độ ăn uống lành mạnh, hướng dẫn cách lựa chọn thực phẩm, thói quen ăn uống và lối sống phù hợp để hỗ trợ điều trị cũng như phòng ngừa các bệnh lý tiêu hóa.',
 3, 3, 3,
 N'Khám tiêu hóa chuyên sâu', N'Khám và điều trị bệnh tiêu hóa', N'tiêu hóa, nội soi, dạ dày',
 GETDATE(), N'admin1', 0, 1, 1),
-- 4. Dịch vụ Nhi khoa
(N'Dịch vụ Nhi khoa', N'kham-suc-khoe-tre-em', N'icon-nhi-khoa.png', N'/assets/img/dvu/1-6.jpg',
 N'Dịch vụ theo dõi toàn diện sự phát triển của trẻ, bao gồm kiểm tra thể chất, dinh dưỡng, giấc ngủ, khả năng vận động – ngôn ngữ và sàng lọc các bệnh lý thường gặp. Bác sĩ sẽ đánh giá chiều cao, cân nặng,..',
 N'Dịch vụ chăm sóc sức khỏe cho trẻ nhỏ thường bao gồm tư vấn dinh dưỡng nhằm hướng dẫn cha mẹ xây dựng chế độ ăn phù hợp theo từng độ tuổi, đảm bảo trẻ phát triển toàn diện. Bên cạnh đó, trẻ được tiêm chủng theo đúng lịch để phòng ngừa các bệnh truyền nhiễm quan trọng. Cuối cùng, kiểm tra sức khỏe tổng quát giúp theo dõi chiều cao, cân nặng, giấc ngủ, hệ tiêu hóa và các chỉ số phát triển khác, từ đó phát hiện sớm những vấn đề có thể ảnh hưởng đến quá trình lớn lên của trẻ.',
 4, 4, 4,
 N'Khám sức khỏe trẻ em', N'Dịch vụ khám sức khỏe cho trẻ', N'nhi khoa, trẻ em, tiêm chủng',
 GETDATE(), N'admin1', 0, 0, 1),

-- 2. Dịch vụ da liễu 
(N'  Dịch vụ Da liễu ', N'dieu-tri-da-lieu', N'icon-than-kinh.png', N'/assets/img/dvu/1-4.jpg',
 N'Dịch vụ phù hợp cho người gặp các biểu hiện ngứa, nổi mẩn, bong tróc da, thâm sạm, sẹo hoặc rối loạn sắc tố. Khám sớm giúp tìm đúng nguyên nhân, điều trị hiệu quả và tư vấn chăm sóc da an toàn, lâu dài.',
 N'Khám chuyên sâu các bệnh lý thần kinh như đau đầu, mất ngủ hay rối loạn thần kinh thực vật thường bắt đầu bằng việc bác sĩ khai thác triệu chứng và tiền sử để hiểu kiểu đau đầu, chất lượng giấc ngủ, mức độ căng thẳng và các biểu hiện như hồi hộp hay chóng mặt. Sau đó, bác sĩ tiến hành khám thần kinh lâm sàng như kiểm tra dây thần kinh sọ, phản xạ, sức cơ, cảm giác và thăng bằng để tìm dấu hiệu bất thường. Khi cần thiết, các xét nghiệm cận lâm sàng như chụp MRI/CT, điện não đồ hoặc xét nghiệm máu sẽ được thực hiện để đánh giá sâu hơn. Ngoài ra, bệnh nhân có thể được đánh giá về giấc ngủ và tâm lý nhằm xác định yếu tố stress hay lo âu. Cuối cùng, bác sĩ đưa ra kế hoạch điều trị phù hợp, bao gồm thuốc, thay đổi lối sống, hỗ trợ giấc ngủ, hoặc các liệu pháp thư giãn và tâm lý.',
 5, 5, 5,
 N'Tư vấn thần kinh', N'dịch vụ thần kinh', N'thần kinh, đau đầu, mất ngủ',
 GETDATE(), N'admin1', 1, 0, 1),
 -- 2. Dịch vụ hô hấp 
(N'  Dịch vụ Hô hấp', N'ho-hap', N'icon-than-kinh.png', N'/assets/img/dvu/1-5.jpg',
 N'Dịch vụ phù hợp cho người ho kéo dài, khò khè, tức ngực, khó thở hoặc có bệnh phổi mãn tính. Điều trị đúng và sớm giúp cải thiện hô hấp, ngăn ngừa biến chứng và hỗ trợ phục hồi sức khỏe đường thở hiệu quả.',
 N'Dịch vụ khám và điều trị về đường hô hấp bao gồm thăm khám các triệu chứng như ho, khó thở, đau họng, viêm mũi hay các vấn đề về phổi. Bác sĩ sẽ đánh giá tình trạng hô hấp, chỉ định xét nghiệm hoặc chẩn đoán hình ảnh khi cần thiết, từ đó đưa ra phương pháp điều trị phù hợp như dùng thuốc, phục hồi chức năng hô hấp hoặc hướng dẫn thay đổi lối sống để cải thiện sức khỏe đường hô hấp và phòng ngừa các bệnh tái phát.',
 8, 6, 6,
 N'điều trị hô hấp', N'dịch vụ chuyên khoa hô hấp.', N'hô hấp',
 GETDATE(), N'admin1', 1, 0, 1),
 -- 2. Dịch vụ nha khoa 
(N'Dịch vụ Nha khoa ', N'nha-khoa', N'icon-than-kinh.png', N'/assets/img/dvu/1-7.jpg',
 N'Dịch vụ nha khoa phù hợp với những người có nhu cầu chăm sóc và bảo vệ sức khỏe răng miệng định kỳ, người đang gặp các vấn đề như sâu răng, viêm nướu, mất răng hoặc sai lệch răng – khớp cắn, cũng như những người mong muốn cải thiện thẩm mỹ nụ cười thông qua tẩy trắng, bọc răng sứ hay niềng răng để tự tin hơn trong sinh hoạt và giao tiếp.',
 N'Dịch vụ nha khoa bao gồm khám và tư vấn răng miệng nhằm phát hiện sớm bệnh lý, điều trị các vấn đề như sâu răng, viêm nướu, chữa tủy, lấy cao răng; chỉnh nha bằng niềng răng để sắp xếp răng và cải thiện khớp cắn; phục hình răng bằng bọc sứ, cầu răng hoặc trồng răng implant; cùng các dịch vụ thẩm mỹ như tẩy trắng, dán sứ và chăm sóc răng miệng cho trẻ em, giúp duy trì sức khỏe và thẩm mỹ nụ cười.',
 11, 7, 7,
 N'Điều trị nha khoa ', N'Dịch vụ khám nha khoa ', N'Nha khoa ',
 GETDATE(), N'admin1', 0, 1, 0),
  -- 2. Dịch vụ ngoại khoa 
(N'Dịch vụ Ngoại Khoa ', N'ngoai-khoa', N'icon-than-kinh.png', N'/assets/img/dvu/1-8.png',
 N'Dịch vụ Ngoại khoa phù hợp với những người mắc các bệnh lý hoặc chấn thương cần can thiệp bằng phẫu thuật, như u bướu, thoát vị, sỏi, tai nạn gây tổn thương mô – xương – khớp, cũng như các trường hợp cần tiểu phẫu, phẫu thuật điều trị hoặc phẫu thuật theo chỉ định của bác sĩ để phục hồi chức năng và sức khỏe.',
 N'dịch vụ Ngoại khoa, bác sĩ sẽ khám lâm sàng để đánh giá vùng tổn thương, khối u, vết thương, thoát vị, đau bụng, đau xương khớp hoặc các bất thường bên ngoài cơ thể. Khi cần thiết, người bệnh được chỉ định cận lâm sàng như siêu âm, X-quang, CT, MRI, xét nghiệm máu nhằm xác định chính xác nguyên nhân và mức độ bệnh.
Về điều trị, tùy tình trạng cụ thể, bác sĩ có thể điều trị bảo tồn bằng thuốc và theo dõi, tiểu phẫu (xử lý áp-xe, u nhỏ, khâu vết thương, cắt nang…), hoặc phẫu thuật để loại bỏ tổn thương, sửa chữa cấu trúc bị hư hại và phục hồi chức năng. Sau điều trị, người bệnh được theo dõi hậu phẫu, chăm sóc vết mổ và tái khám để đảm bảo hồi phục an toàn.',
 12, 8, 8,
 N'Điều trị ngoại khoa  ', N'Dịch vụ khám ngoại khoa và các bệnh về ung thư', N'Ngoại khoa ',
 GETDATE(), N'admin1', 0, 1, 0)
 ;

-- Thêm 5 thông tin vào bảng tb_About (giới thiệu về bệnh viện)
INSERT INTO tb_About (Title, Alias, ShortDescription, Detail, Image, SeoTitle, SeoDescription, SeoKeywords, CategoryId, IsNew, CreatedDate, CreatedBy, IsActive)
VALUES
(N'Giới thiệu Bệnh viện MediNest', N'gioi-thieu-benh-vien', 
 N'Chúng tôi là một bệnh viện chuyên cung cấp dịch vụ chăm sóc sức khỏe chất lượng cao.', 
 N'Bệnh viện MediNest cam kết mang đến dịch vụ y tế chất lượng và chăm sóc sức khỏe toàn diện. Với đội ngũ bác sĩ giàu kinh nghiệm và các dịch vụ y tế tiên tiến, chúng tôi luôn sẵn sàng đồng hành cùng bạn trên hành trình chăm sóc sức khỏe.', 
 N'/assets/img/300x100/3-1.jpg',
 N'Giới thiệu Bệnh viện MediNest', N'Giới thiệu về bệnh viện, đội ngũ bác sĩ và các dịch vụ y tế.', 
 N'Giới thiệu, Bệnh viện, Y tế, MediNest', 1, 1, GETDATE(), N'admin1', 1),  -- CategoryId = 1 (Bệnh viện), IsNew = 1

(N'Giới thiệu Khoa Tim mạch', N'gioi-thieu-khoa-tim-mach', 
 N'Chuyên khoa Tim mạch cung cấp dịch vụ chẩn đoán và điều trị bệnh tim mạch.', 
 N'Khoa Tim mạch tại MediNest chuyên cung cấp các dịch vụ khám và điều trị bệnh tim mạch, bao gồm siêu âm tim, điện tâm đồ và các phương pháp chẩn đoán tiên tiến.', 
 N'/assets/img/200x100/1-11-200x120.jpg', 
 N'Giới thiệu Khoa Tim mạch', N'Khám và điều trị bệnh tim mạch tại MediNest.', 
 N'Tim mạch, siêu âm tim, điện tâm đồ, bệnh tim', 2, 1, GETDATE(), N'admin1', 1),  -- CategoryId = 2 (Khoa Tim mạch), IsNew = 1

(N'Giới thiệu Khoa Thần kinh', N'gioi-thieu-khoa-than-kinh', 
 N'Khoa Thần kinh chuyên điều trị các bệnh lý thần kinh.', 
 N'Khoa Thần kinh tại MediNest cung cấp các dịch vụ điều trị bệnh lý thần kinh như đau đầu, mất ngủ, rối loạn thần kinh thực vật và nhiều vấn đề liên quan khác.', 
 N'/assets/img/200x100/1-5-200x120.jpg', 
 N'Giới thiệu Khoa Thần kinh', N'Khám và điều trị bệnh lý thần kinh tại MediNest.', 
 N'Thần kinh, đau đầu, mất ngủ, rối loạn thần kinh', 3, 1, GETDATE(), N'admin1', 1); 
 -- Thêm 5 thông tin vào bảng tb_AboutDetails (chi tiết liên hệ)
INSERT INTO tb_AboutDetails (AboutId, Address, PhoneNumber, Email, MapLink, SocialLinks, ContactFormText, CreatedDate, CreatedBy, IsActive)
VALUES
(1, N'4582 Magnolia Avenue, Riverside, CA 92506', N'+1 (951) 684-9123', N'contact@medinest.com', 
 N'https://www.google.com/maps/place/4582+Magnolia+Avenue,+Riverside,+CA+92506', 
 N'Facebook: /MediNest, Twitter: @MediNest, LinkedIn: /MediNest', 
 N'Điền vào form này để liên hệ với chúng tôi về các dịch vụ và đặt lịch khám.', 
 GETDATE(), N'admin1', 1);
 
 ----dịch vụ vào giỏ hàng 
 -- Thêm giỏ hàng mới cho người dùng (nếu chưa có giỏ hàng)
INSERT INTO tb_Cart (AccountId, CreatedDate)
VALUES (1, GETDATE());  -- Giả sử AccountId là 1

-- Thêm dịch vụ vào giỏ hàng
INSERT INTO tb_CartItem (CartId, ServiceId, Quantity, Price, CategoryName, DoctorName)
VALUES (1, 6, 1, 200000, 'Cardiology', 'Dr. John Doe');  -- Giả sử CartId là 1 và dịch vụ có ServiceId = 10

-- Cập nhật số lượng dịch vụ trong giỏ hàng
UPDATE tb_CartItem
SET Quantity = 2
WHERE CartId = 1 AND ServiceId = 10;  -- Giả sử CartId là 1 và ServiceId là 10

-- Xóa dịch vụ khỏi giỏ hàng
DELETE FROM tb_CartItem
WHERE CartId = 1 AND ServiceId = 10;  -- Giả sử CartId là 1 và ServiceId là 10

-- Khai báo biến để tính tổng giá trị
DECLARE @TotalAmount INT;

-- Tính tổng giá trị từ bảng giỏ hàng tb_CartItem
SELECT @TotalAmount = SUM(Price * Quantity)
FROM tb_CartItem
WHERE CartId = 1;  -- Thay đổi CartId nếu cần
