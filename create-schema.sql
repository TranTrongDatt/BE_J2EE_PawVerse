
    create table activity_logs (
        entity_id bigint not null,
        id_log bigint not null auto_increment,
        id_user bigint not null,
        timestamp datetime(6) not null,
        entity_type varchar(255) not null,
        new_value TEXT,
        old_value TEXT,
        action enum ('CREATE','DELETE','UPDATE') not null,
        primary key (id_log)
    ) engine=InnoDB;

    create table brands (
        id_brand bigint not null auto_increment,
        ngay_cap_nhat datetime(6) not null,
        ngay_tao datetime(6) not null,
        logo varchar(255),
        mo_ta TEXT,
        ten_brand varchar(255) not null,
        trang_thai varchar(255) not null,
        primary key (id_brand)
    ) engine=InnoDB;

    create table cart_items (
        so_luong integer not null,
        id_cart bigint not null,
        id_cart_item bigint not null auto_increment,
        id_product bigint not null,
        primary key (id_cart_item)
    ) engine=InnoDB;

    create table carts (
        id_cart bigint not null auto_increment,
        id_user bigint not null,
        ngay_cap_nhat datetime(6) not null,
        ngay_tao datetime(6) not null,
        primary key (id_cart)
    ) engine=InnoDB;

    create table categories (
        id_category bigint not null auto_increment,
        ngay_cap_nhat datetime(6) not null,
        ngay_tao datetime(6) not null,
        hinh_anh varchar(255),
        mo_ta TEXT,
        ten_category varchar(255) not null,
        trang_thai varchar(255) not null,
        primary key (id_category)
    ) engine=InnoDB;

    create table notifications (
        is_read bit not null,
        is_sent bit not null,
        created_at datetime(6) not null,
        id_notification bigint not null auto_increment,
        id_user bigint,
        sent_at datetime(6),
        content TEXT not null,
        email varchar(255) not null,
        subject varchar(255) not null,
        notification_type enum ('ACCOUNT_LOCKED','ORDER_CONFIRMATION','ORDER_STATUS_UPDATE','PASSWORD_RESET','REGISTRATION','REVIEW_REPLY','SERVICE_BOOKING_CONFIRMATION','SERVICE_REMINDER','VOUCHER_NEW') not null,
        primary key (id_notification)
    ) engine=InnoDB;

    create table order_items (
        don_gia decimal(18,2) not null,
        so_luong integer not null,
        thanh_tien decimal(18,2) not null,
        id_order bigint not null,
        id_order_item bigint not null auto_increment,
        id_product bigint,
        hinh_anh varchar(255),
        ten_product varchar(255) not null,
        primary key (id_order_item)
    ) engine=InnoDB;

    create table orders (
        latitude float(53),
        longitude float(53),
        phi_van_chuyen decimal(18,2) not null,
        tien_giam_gia decimal(18,2),
        tong_tien decimal(18,2) not null,
        tong_tien_cuoi_cung decimal(18,2),
        tong_tien_san_pham decimal(18,2) not null,
        id_order bigint not null auto_increment,
        id_user bigint not null,
        id_voucher bigint,
        ngay_cap_nhat datetime(6) not null,
        ngay_dat_hang datetime(6),
        ngay_giao_hang_du_kien datetime(6),
        ngay_giao_hang_thuc_te datetime(6),
        ngay_huy datetime(6),
        ngay_tao datetime(6) not null,
        dia_chi_giao_hang varchar(255) not null,
        email varchar(255) not null,
        ghi_chu TEXT,
        ho_ten varchar(255) not null,
        ma_order varchar(255),
        phuong_thuc_thanh_toan varchar(255),
        phuong_xa varchar(255),
        quan_huyen varchar(255),
        so_dien_thoai varchar(255) not null,
        ten_khach_hang varchar(255) not null,
        tinh_thanh_pho varchar(255),
        tracking_number varchar(255),
        trang_thai_order varchar(255),
        trang_thai_thanh_toan varchar(255),
        primary key (id_order)
    ) engine=InnoDB;

    create table pet_profiles (
        can_nang decimal(5,2),
        tuoi integer,
        id_pet bigint not null auto_increment,
        id_user bigint not null,
        ngay_cap_nhat datetime(6) not null,
        ngay_tao datetime(6) not null,
        anh_pet varchar(255),
        gioi_tinh varchar(255),
        giong varchar(255),
        loai_pet varchar(255) not null,
        ten_pet varchar(255) not null,
        primary key (id_pet)
    ) engine=InnoDB;

    create table product_images (
        display_order integer,
        is_thumbnail bit not null,
        id_image bigint not null auto_increment,
        id_product bigint not null,
        image_url varchar(255) not null,
        primary key (id_image)
    ) engine=InnoDB;

    create table products (
        avg_rating float(53),
        gia_ban decimal(18,2) not null,
        gia_goc decimal(18,2),
        gia_khuyen_mai decimal(18,2),
        is_enabled bit not null,
        is_featured bit not null,
        so_lan_xem integer not null,
        so_luong_da_ban integer not null,
        so_luong_ton_kho integer not null,
        total_reviews integer,
        han_su_dung datetime(6),
        id_brand bigint not null,
        id_category bigint not null,
        id_product bigint not null auto_increment,
        ngay_cap_nhat datetime(6) not null,
        ngay_san_xuat datetime(6),
        ngay_tao datetime(6) not null,
        mau_sac varchar(255),
        mo_ta TEXT,
        ten_product varchar(255) not null,
        trong_luong varchar(255),
        xuat_xu varchar(255),
        primary key (id_product)
    ) engine=InnoDB;

    create table reviews (
        edit_count integer not null,
        is_deleted bit not null,
        is_hidden bit not null,
        is_verified_purchase bit,
        rating integer not null,
        id_order bigint not null,
        id_product bigint not null,
        id_review bigint not null auto_increment,
        id_staff_reply_user bigint,
        id_user bigint not null,
        ngay_cap_nhat datetime(6) not null,
        ngay_tao datetime(6) not null,
        staff_reply_date datetime(6),
        comment TEXT,
        content_warning_level varchar(255),
        media_urls TEXT,
        staff_reply TEXT,
        primary key (id_review)
    ) engine=InnoDB;

    create table roles (
        id_role bigint not null auto_increment,
        mo_ta varchar(255),
        ten_role varchar(255) not null,
        primary key (id_role)
    ) engine=InnoDB;

    create table service_bookings (
        contact_fail_count integer not null,
        gia_dich_vu decimal(18,2),
        is_verified bit not null,
        id_booking bigint not null auto_increment,
        id_user bigint,
        ngay_cap_nhat datetime(6) not null,
        ngay_gio_dat datetime(6) not null,
        ngay_tao datetime(6) not null,
        pet_id_snapshot bigint,
        dia_chi varchar(255),
        email varchar(255) not null,
        ghi_chu TEXT,
        ho_ten varchar(255) not null,
        location varchar(255) not null,
        pet_name varchar(255),
        so_dien_thoai varchar(255) not null,
        verification_token varchar(255),
        booking_status VARCHAR(50) not null,
        payment_status VARCHAR(50) not null,
        service_type VARCHAR(50) not null,
        primary key (id_booking)
    ) engine=InnoDB;

    create table users (
        email_verified bit not null,
        failed_login_attempts integer,
        is_locked bit not null,
        lock_time_hours integer,
        ngay_sinh date,
        id_role bigint not null,
        id_user bigint not null auto_increment,
        locked_until datetime(6),
        ngay_cap_nhat datetime(6) not null,
        ngay_tao datetime(6) not null,
        refresh_token_expiry datetime(6),
        avatar varchar(255),
        dia_chi varchar(255),
        email varchar(255) not null,
        full_name varchar(255) not null,
        gioi_tinh varchar(255),
        oauth_provider varchar(255),
        oauth_provider_id varchar(255),
        password_hash varchar(255),
        phuong_xa varchar(255),
        quan_huyen varchar(255),
        refresh_token varchar(255),
        so_dien_thoai varchar(255),
        tinh_thanh_pho varchar(255),
        username varchar(255) not null,
        primary key (id_user)
    ) engine=InnoDB;

    create table vouchers (
        discount_percentage integer,
        discount_value decimal(18,2),
        is_active bit not null,
        is_first_time_only bit not null,
        max_discount_amount decimal(18,2),
        max_usage integer,
        min_order_amount decimal(18,2),
        ngay_bat_dau date not null,
        ngay_ket_thuc date not null,
        used_count integer not null,
        id_brand bigint,
        id_category bigint,
        id_voucher bigint not null auto_increment,
        ngay_cap_nhat datetime(6) not null,
        ngay_tao datetime(6) not null,
        ma_voucher varchar(255) not null,
        mo_ta TEXT,
        ten_voucher varchar(255) not null,
        voucher_type enum ('FIXED_AMOUNT','FREE_SHIPPING','PERCENTAGE') not null,
        primary key (id_voucher)
    ) engine=InnoDB;

    create table wishlists (
        id_product bigint not null,
        id_user bigint not null,
        id_wishlist bigint not null auto_increment,
        ngay_cap_nhat datetime(6) not null,
        ngay_tao datetime(6) not null,
        primary key (id_wishlist)
    ) engine=InnoDB;

    alter table carts 
       add constraint UKbulnemd3odh8gyhmg80tj7d6o unique (id_user);

    alter table orders 
       add constraint UK6ka89ge0n13o6ol4rm515k6d5 unique (ma_order);

    alter table reviews 
       add constraint uq_review_user_product_order unique (id_user, id_product, id_order);

    alter table roles 
       add constraint UK6lmfhn7u0u2sfqiodknieknu1 unique (ten_role);

    alter table users 
       add constraint UK6dotkott2kjsp8vw4d0m25fb7 unique (email);

    alter table users 
       add constraint UKr43af9ap4edm43mmtq01oddj6 unique (username);

    alter table vouchers 
       add constraint UK5mm09tcdn38s2m21c2uwglpmr unique (ma_voucher);

    alter table activity_logs 
       add constraint FKbghlgj851ts7ge1t6bt01ket8 
       foreign key (id_user) 
       references users (id_user);

    alter table cart_items 
       add constraint FKp3m3a38fr52d9reuijxa959w5 
       foreign key (id_cart) 
       references carts (id_cart);

    alter table cart_items 
       add constraint FK1xclgrqh1vh4y8rtwnsxlotkh 
       foreign key (id_product) 
       references products (id_product);

    alter table carts 
       add constraint FK4t6kgtbfl3plhbd36c3qre097 
       foreign key (id_user) 
       references users (id_user);

    alter table notifications 
       add constraint FKhrebgqe9mgp6x2erxipscbxpi 
       foreign key (id_user) 
       references users (id_user);

    alter table order_items 
       add constraint FKj18ef1agdhkb3f8rmgrrgdbvu 
       foreign key (id_order) 
       references orders (id_order);

    alter table order_items 
       add constraint FK2eoo5mp3khsag7l93o41u1w7g 
       foreign key (id_product) 
       references products (id_product);

    alter table orders 
       add constraint FKtb6jdc061vu6ydv1445lrigtb 
       foreign key (id_user) 
       references users (id_user);

    alter table orders 
       add constraint FKk2a9incs212uvouc7oh3g4782 
       foreign key (id_voucher) 
       references vouchers (id_voucher);

    alter table pet_profiles 
       add constraint FKm1hckeymkiy4pogkcj9oadgl4 
       foreign key (id_user) 
       references users (id_user);

    alter table product_images 
       add constraint FKpbcjehp1361qtyyilvx87d26d 
       foreign key (id_product) 
       references products (id_product);

    alter table products 
       add constraint FK2bhwoop8hfnjmvqv8qa0dpbn0 
       foreign key (id_brand) 
       references brands (id_brand);

    alter table products 
       add constraint FKip7b0y8ja7fsm5wl7mhmseh5n 
       foreign key (id_category) 
       references categories (id_category);

    alter table reviews 
       add constraint FKgryyrfy0wo18oi1eraw3tl23a 
       foreign key (id_order) 
       references orders (id_order);

    alter table reviews 
       add constraint FK9ii9xm0ccev9f7wjv0kw13w4p 
       foreign key (id_product) 
       references products (id_product);

    alter table reviews 
       add constraint FKtqdv7jtb7iwdvsx3d5qlpvnsf 
       foreign key (id_staff_reply_user) 
       references users (id_user);

    alter table reviews 
       add constraint FK2ep6x0b0wotn5ik1djjfxblk5 
       foreign key (id_user) 
       references users (id_user);

    alter table service_bookings 
       add constraint FK8bpmh653mnw9mllg5b77l2e72 
       foreign key (id_user) 
       references users (id_user);

    alter table users 
       add constraint FKt92dgi4412ywy3u8tm9jwdya5 
       foreign key (id_role) 
       references roles (id_role);

    alter table vouchers 
       add constraint FKi6amgx4hx5c54oprpk8d4vktk 
       foreign key (id_brand) 
       references brands (id_brand);

    alter table vouchers 
       add constraint FK26te5t3elwuap1wfpfsygyp8 
       foreign key (id_category) 
       references categories (id_category);

    alter table wishlists 
       add constraint FKfqb4yni7rxmxpkt4hl9htphsf 
       foreign key (id_product) 
       references products (id_product);

    alter table wishlists 
       add constraint FK1j8crm85xqdbdd8n95g1o9ve 
       foreign key (id_user) 
       references users (id_user);
