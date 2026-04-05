-- ============================================================
-- PawVerse - Full Schema Import Script
-- Target: sql12.freesqldatabase.com / sql12822250
-- Usage: Import via phpMyAdmin > Database sql12822250 > Import
-- ============================================================

SET FOREIGN_KEY_CHECKS = 0;

-- Drop all tables (safe to run even if they don't exist)
DROP TABLE IF EXISTS activity_logs;
DROP TABLE IF EXISTS cart_items;
DROP TABLE IF EXISTS product_images;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS wishlists;
DROP TABLE IF EXISTS notifications;
DROP TABLE IF EXISTS pet_profiles;
DROP TABLE IF EXISTS service_bookings;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS carts;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS roles;
DROP TABLE IF EXISTS vouchers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS brands;

SET FOREIGN_KEY_CHECKS = 1;

-- ============================================================
-- CREATE TABLES
-- ============================================================

CREATE TABLE roles (
    id_role BIGINT NOT NULL AUTO_INCREMENT,
    mo_ta VARCHAR(255),
    ten_role VARCHAR(255) NOT NULL,
    PRIMARY KEY (id_role)
) ENGINE=InnoDB;

CREATE TABLE brands (
    id_brand BIGINT NOT NULL AUTO_INCREMENT,
    ngay_cap_nhat DATETIME NOT NULL,
    ngay_tao DATETIME NOT NULL,
    logo VARCHAR(255),
    mo_ta TEXT,
    ten_brand VARCHAR(255) NOT NULL,
    trang_thai VARCHAR(255) NOT NULL,
    PRIMARY KEY (id_brand)
) ENGINE=InnoDB;

CREATE TABLE categories (
    id_category BIGINT NOT NULL AUTO_INCREMENT,
    ngay_cap_nhat DATETIME NOT NULL,
    ngay_tao DATETIME NOT NULL,
    hinh_anh VARCHAR(255),
    mo_ta TEXT,
    ten_category VARCHAR(255) NOT NULL,
    trang_thai VARCHAR(255) NOT NULL,
    PRIMARY KEY (id_category)
) ENGINE=InnoDB;

CREATE TABLE users (
    id_user BIGINT NOT NULL AUTO_INCREMENT,
    id_role BIGINT NOT NULL,
    email_verified BIT NOT NULL,
    failed_login_attempts INT,
    is_locked BIT NOT NULL,
    lock_time_hours INT,
    ngay_sinh DATE,
    locked_until DATETIME,
    ngay_cap_nhat DATETIME NOT NULL,
    ngay_tao DATETIME NOT NULL,
    refresh_token_expiry DATETIME,
    avatar VARCHAR(255),
    dia_chi VARCHAR(255),
    email VARCHAR(255) NOT NULL,
    full_name VARCHAR(255) NOT NULL,
    gioi_tinh VARCHAR(255),
    oauth_provider VARCHAR(255),
    oauth_provider_id VARCHAR(255),
    password_hash VARCHAR(255),
    phuong_xa VARCHAR(255),
    quan_huyen VARCHAR(255),
    refresh_token VARCHAR(255),
    so_dien_thoai VARCHAR(255),
    tinh_thanh_pho VARCHAR(255),
    username VARCHAR(255) NOT NULL,
    PRIMARY KEY (id_user)
) ENGINE=InnoDB;

CREATE TABLE products (
    id_product BIGINT NOT NULL AUTO_INCREMENT,
    id_brand BIGINT NOT NULL,
    id_category BIGINT NOT NULL,
    avg_rating DOUBLE,
    gia_ban DECIMAL(18,2) NOT NULL,
    gia_goc DECIMAL(18,2),
    gia_khuyen_mai DECIMAL(18,2),
    is_enabled BIT NOT NULL,
    is_featured BIT NOT NULL,
    so_lan_xem INT NOT NULL,
    so_luong_da_ban INT NOT NULL,
    so_luong_ton_kho INT NOT NULL,
    total_reviews INT,
    han_su_dung DATETIME,
    ngay_cap_nhat DATETIME NOT NULL,
    ngay_san_xuat DATETIME,
    ngay_tao DATETIME NOT NULL,
    mau_sac VARCHAR(255),
    mo_ta TEXT,
    ten_product VARCHAR(255) NOT NULL,
    trong_luong VARCHAR(255),
    xuat_xu VARCHAR(255),
    PRIMARY KEY (id_product)
) ENGINE=InnoDB;

CREATE TABLE vouchers (
    id_voucher BIGINT NOT NULL AUTO_INCREMENT,
    id_brand BIGINT,
    id_category BIGINT,
    discount_percentage INT,
    discount_value DECIMAL(18,2),
    is_active BIT NOT NULL,
    is_first_time_only BIT NOT NULL,
    max_discount_amount DECIMAL(18,2),
    max_usage INT,
    min_order_amount DECIMAL(18,2),
    ngay_bat_dau DATE NOT NULL,
    ngay_ket_thuc DATE NOT NULL,
    used_count INT NOT NULL,
    ngay_cap_nhat DATETIME NOT NULL,
    ngay_tao DATETIME NOT NULL,
    ma_voucher VARCHAR(255) NOT NULL,
    mo_ta TEXT,
    ten_voucher VARCHAR(255) NOT NULL,
    voucher_type ENUM('FIXED_AMOUNT','FREE_SHIPPING','PERCENTAGE') NOT NULL,
    PRIMARY KEY (id_voucher)
) ENGINE=InnoDB;

CREATE TABLE carts (
    id_cart BIGINT NOT NULL AUTO_INCREMENT,
    id_user BIGINT NOT NULL,
    ngay_cap_nhat DATETIME NOT NULL,
    ngay_tao DATETIME NOT NULL,
    PRIMARY KEY (id_cart)
) ENGINE=InnoDB;

CREATE TABLE cart_items (
    id_cart_item BIGINT NOT NULL AUTO_INCREMENT,
    id_cart BIGINT NOT NULL,
    id_product BIGINT NOT NULL,
    so_luong INT NOT NULL,
    PRIMARY KEY (id_cart_item)
) ENGINE=InnoDB;

CREATE TABLE orders (
    id_order BIGINT NOT NULL AUTO_INCREMENT,
    id_user BIGINT NOT NULL,
    id_voucher BIGINT,
    latitude DOUBLE,
    longitude DOUBLE,
    phi_van_chuyen DECIMAL(18,2) NOT NULL,
    tien_giam_gia DECIMAL(18,2),
    tong_tien DECIMAL(18,2) NOT NULL,
    tong_tien_cuoi_cung DECIMAL(18,2),
    tong_tien_san_pham DECIMAL(18,2) NOT NULL,
    ngay_cap_nhat DATETIME NOT NULL,
    ngay_dat_hang DATETIME,
    ngay_giao_hang_du_kien DATETIME,
    ngay_giao_hang_thuc_te DATETIME,
    ngay_huy DATETIME,
    ngay_tao DATETIME NOT NULL,
    dia_chi_giao_hang VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    ghi_chu TEXT,
    ho_ten VARCHAR(255) NOT NULL,
    ma_order VARCHAR(255),
    phuong_thuc_thanh_toan VARCHAR(255),
    phuong_xa VARCHAR(255),
    quan_huyen VARCHAR(255),
    so_dien_thoai VARCHAR(255) NOT NULL,
    ten_khach_hang VARCHAR(255) NOT NULL,
    tinh_thanh_pho VARCHAR(255),
    tracking_number VARCHAR(255),
    trang_thai_order VARCHAR(255),
    trang_thai_thanh_toan VARCHAR(255),
    PRIMARY KEY (id_order)
) ENGINE=InnoDB;

CREATE TABLE order_items (
    id_order_item BIGINT NOT NULL AUTO_INCREMENT,
    id_order BIGINT NOT NULL,
    id_product BIGINT,
    don_gia DECIMAL(18,2) NOT NULL,
    so_luong INT NOT NULL,
    thanh_tien DECIMAL(18,2) NOT NULL,
    hinh_anh VARCHAR(255),
    ten_product VARCHAR(255) NOT NULL,
    PRIMARY KEY (id_order_item)
) ENGINE=InnoDB;

CREATE TABLE product_images (
    id_image BIGINT NOT NULL AUTO_INCREMENT,
    id_product BIGINT NOT NULL,
    display_order INT,
    is_thumbnail BIT NOT NULL,
    image_url VARCHAR(255) NOT NULL,
    PRIMARY KEY (id_image)
) ENGINE=InnoDB;

CREATE TABLE reviews (
    id_review BIGINT NOT NULL AUTO_INCREMENT,
    id_order BIGINT NOT NULL,
    id_product BIGINT NOT NULL,
    id_user BIGINT NOT NULL,
    id_staff_reply_user BIGINT,
    edit_count INT NOT NULL,
    is_deleted BIT NOT NULL,
    is_hidden BIT NOT NULL,
    is_verified_purchase BIT,
    rating INT NOT NULL,
    ngay_cap_nhat DATETIME NOT NULL,
    ngay_tao DATETIME NOT NULL,
    staff_reply_date DATETIME,
    comment TEXT,
    content_warning_level VARCHAR(255),
    media_urls TEXT,
    staff_reply TEXT,
    PRIMARY KEY (id_review)
) ENGINE=InnoDB;

CREATE TABLE notifications (
    id_notification BIGINT NOT NULL AUTO_INCREMENT,
    id_user BIGINT,
    is_read BIT NOT NULL,
    is_sent BIT NOT NULL,
    created_at DATETIME NOT NULL,
    sent_at DATETIME,
    content TEXT NOT NULL,
    email VARCHAR(255) NOT NULL,
    subject VARCHAR(255) NOT NULL,
    notification_type ENUM(
        'ACCOUNT_LOCKED','ORDER_CONFIRMATION','ORDER_STATUS_UPDATE',
        'PASSWORD_RESET','REGISTRATION','REVIEW_REPLY',
        'SERVICE_BOOKING_CONFIRMATION','SERVICE_REMINDER','VOUCHER_NEW'
    ) NOT NULL,
    PRIMARY KEY (id_notification)
) ENGINE=InnoDB;

CREATE TABLE pet_profiles (
    id_pet BIGINT NOT NULL AUTO_INCREMENT,
    id_user BIGINT NOT NULL,
    can_nang DECIMAL(5,2),
    tuoi INT,
    ngay_cap_nhat DATETIME NOT NULL,
    ngay_tao DATETIME NOT NULL,
    anh_pet VARCHAR(255),
    gioi_tinh VARCHAR(255),
    giong VARCHAR(255),
    loai_pet VARCHAR(255) NOT NULL,
    ten_pet VARCHAR(255) NOT NULL,
    PRIMARY KEY (id_pet)
) ENGINE=InnoDB;

CREATE TABLE service_bookings (
    id_booking BIGINT NOT NULL AUTO_INCREMENT,
    id_user BIGINT,
    contact_fail_count INT NOT NULL,
    gia_dich_vu DECIMAL(18,2),
    is_verified BIT NOT NULL,
    pet_id_snapshot BIGINT,
    ngay_cap_nhat DATETIME NOT NULL,
    ngay_gio_dat DATETIME NOT NULL,
    ngay_tao DATETIME NOT NULL,
    dia_chi VARCHAR(255),
    email VARCHAR(255) NOT NULL,
    ghi_chu TEXT,
    ho_ten VARCHAR(255) NOT NULL,
    location VARCHAR(255) NOT NULL,
    pet_name VARCHAR(255),
    so_dien_thoai VARCHAR(255) NOT NULL,
    verification_token VARCHAR(255),
    booking_status VARCHAR(50) NOT NULL,
    payment_status VARCHAR(50) NOT NULL,
    service_type VARCHAR(50) NOT NULL,
    PRIMARY KEY (id_booking)
) ENGINE=InnoDB;

CREATE TABLE wishlists (
    id_wishlist BIGINT NOT NULL AUTO_INCREMENT,
    id_product BIGINT NOT NULL,
    id_user BIGINT NOT NULL,
    ngay_cap_nhat DATETIME NOT NULL,
    ngay_tao DATETIME NOT NULL,
    PRIMARY KEY (id_wishlist)
) ENGINE=InnoDB;

CREATE TABLE activity_logs (
    id_log BIGINT NOT NULL AUTO_INCREMENT,
    id_user BIGINT NOT NULL,
    entity_id BIGINT NOT NULL,
    timestamp DATETIME NOT NULL,
    entity_type VARCHAR(255) NOT NULL,
    new_value TEXT,
    old_value TEXT,
    action ENUM('CREATE','DELETE','UPDATE') NOT NULL,
    PRIMARY KEY (id_log)
) ENGINE=InnoDB;

-- ============================================================
-- UNIQUE CONSTRAINTS
-- ============================================================

ALTER TABLE carts
    ADD CONSTRAINT UKbulnemd3odh8gyhmg80tj7d6o UNIQUE (id_user);

ALTER TABLE orders
    ADD CONSTRAINT UK6ka89ge0n13o6ol4rm515k6d5 UNIQUE (ma_order);

ALTER TABLE reviews
    ADD CONSTRAINT uq_review_user_product_order UNIQUE (id_user, id_product, id_order);

ALTER TABLE roles
    ADD CONSTRAINT UK6lmfhn7u0u2sfqiodknieknu1 UNIQUE (ten_role);

ALTER TABLE users
    ADD CONSTRAINT UK6dotkott2kjsp8vw4d0m25fb7 UNIQUE (email);

ALTER TABLE users
    ADD CONSTRAINT UKr43af9ap4edm43mmtq01oddj6 UNIQUE (username);

ALTER TABLE vouchers
    ADD CONSTRAINT UK5mm09tcdn38s2m21c2uwglpmr UNIQUE (ma_voucher);

-- ============================================================
-- FOREIGN KEY CONSTRAINTS
-- ============================================================

ALTER TABLE users
    ADD CONSTRAINT FKt92dgi4412ywy3u8tm9jwdya5
    FOREIGN KEY (id_role) REFERENCES roles (id_role);

ALTER TABLE products
    ADD CONSTRAINT FK2bhwoop8hfnjmvqv8qa0dpbn0
    FOREIGN KEY (id_brand) REFERENCES brands (id_brand);

ALTER TABLE products
    ADD CONSTRAINT FKip7b0y8ja7fsm5wl7mhmseh5n
    FOREIGN KEY (id_category) REFERENCES categories (id_category);

ALTER TABLE vouchers
    ADD CONSTRAINT FKi6amgx4hx5c54oprpk8d4vktk
    FOREIGN KEY (id_brand) REFERENCES brands (id_brand);

ALTER TABLE vouchers
    ADD CONSTRAINT FK26te5t3elwuap1wfpfsygyp8
    FOREIGN KEY (id_category) REFERENCES categories (id_category);

ALTER TABLE carts
    ADD CONSTRAINT FK4t6kgtbfl3plhbd36c3qre097
    FOREIGN KEY (id_user) REFERENCES users (id_user);

ALTER TABLE cart_items
    ADD CONSTRAINT FKp3m3a38fr52d9reuijxa959w5
    FOREIGN KEY (id_cart) REFERENCES carts (id_cart);

ALTER TABLE cart_items
    ADD CONSTRAINT FK1xclgrqh1vh4y8rtwnsxlotkh
    FOREIGN KEY (id_product) REFERENCES products (id_product);

ALTER TABLE orders
    ADD CONSTRAINT FKtb6jdc061vu6ydv1445lrigtb
    FOREIGN KEY (id_user) REFERENCES users (id_user);

ALTER TABLE orders
    ADD CONSTRAINT FKk2a9incs212uvouc7oh3g4782
    FOREIGN KEY (id_voucher) REFERENCES vouchers (id_voucher);

ALTER TABLE order_items
    ADD CONSTRAINT FKj18ef1agdhkb3f8rmgrrgdbvu
    FOREIGN KEY (id_order) REFERENCES orders (id_order);

ALTER TABLE order_items
    ADD CONSTRAINT FK2eoo5mp3khsag7l93o41u1w7g
    FOREIGN KEY (id_product) REFERENCES products (id_product);

ALTER TABLE product_images
    ADD CONSTRAINT FKpbcjehp1361qtyyilvx87d26d
    FOREIGN KEY (id_product) REFERENCES products (id_product);

ALTER TABLE reviews
    ADD CONSTRAINT FKgryyrfy0wo18oi1eraw3tl23a
    FOREIGN KEY (id_order) REFERENCES orders (id_order);

ALTER TABLE reviews
    ADD CONSTRAINT FK9ii9xm0ccev9f7wjv0kw13w4p
    FOREIGN KEY (id_product) REFERENCES products (id_product);

ALTER TABLE reviews
    ADD CONSTRAINT FKtqdv7jtb7iwdvsx3d5qlpvnsf
    FOREIGN KEY (id_staff_reply_user) REFERENCES users (id_user);

ALTER TABLE reviews
    ADD CONSTRAINT FK2ep6x0b0wotn5ik1djjfxblk5
    FOREIGN KEY (id_user) REFERENCES users (id_user);

ALTER TABLE notifications
    ADD CONSTRAINT FKhrebgqe9mgp6x2erxipscbxpi
    FOREIGN KEY (id_user) REFERENCES users (id_user);

ALTER TABLE pet_profiles
    ADD CONSTRAINT FKm1hckeymkiy4pogkcj9oadgl4
    FOREIGN KEY (id_user) REFERENCES users (id_user);

ALTER TABLE service_bookings
    ADD CONSTRAINT FK8bpmh653mnw9mllg5b77l2e72
    FOREIGN KEY (id_user) REFERENCES users (id_user);

ALTER TABLE wishlists
    ADD CONSTRAINT FKfqb4yni7rxmxpkt4hl9htphsf
    FOREIGN KEY (id_product) REFERENCES products (id_product);

ALTER TABLE wishlists
    ADD CONSTRAINT FK1j8crm85xqdbdd8n95g1o9ve
    FOREIGN KEY (id_user) REFERENCES users (id_user);

ALTER TABLE activity_logs
    ADD CONSTRAINT FKbghlgj851ts7ge1t6bt01ket8
    FOREIGN KEY (id_user) REFERENCES users (id_user);
