package J2EE.PawVerse.entity;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.Set;

import jakarta.persistence.CascadeType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "products")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Product extends BaseEntity {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_product")
    private Long idProduct;
    
    @Column(name = "ten_product", nullable = false)
    private String tenProduct;
    
    @Column(name = "mo_ta", columnDefinition = "TEXT")
    private String moTa;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "id_category", nullable = false)
    private Category category;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "id_brand", nullable = false)
    private Brand brand;
    
    @Column(name = "gia_ban", nullable = false, precision = 18, scale = 2)
    private BigDecimal giaBan;
    
    @Column(name = "gia_goc", precision = 18, scale = 2)
    private BigDecimal giaGoc;
    
    @Column(name = "gia_khuyen_mai", precision = 18, scale = 2)
    private BigDecimal giaKhuyenMai;
    
    @Column(name = "so_luong_ton_kho", nullable = false)
    @Builder.Default
    private Integer soLuongTonKho = 0;
    
    @Column(name = "so_luong_da_ban", nullable = false)
    @Builder.Default
    private Integer soLuongDaBan = 0;
    
    @Column(name = "trong_luong")
    private String trongLuong;
    
    @Column(name = "mau_sac")
    private String mauSac;
    
    @Column(name = "xuat_xu")
    private String xuatXu;
    
    @Column(name = "ngay_san_xuat")
    private LocalDateTime ngaySanXuat;
    
    @Column(name = "han_su_dung")
    private LocalDateTime hanSuDung;
    
    @Column(name = "is_featured", nullable = false)
    @Builder.Default
    private Boolean isFeatured = false;
    
    @Column(name = "is_enabled", nullable = false)
    @Builder.Default
    private Boolean isEnabled = true;
    
    @Column(name = "so_lan_xem", nullable = false)
    @Builder.Default
    private Integer soLanXem = 0;
    
    @Column(name = "avg_rating")
    @Builder.Default
    private Double avgRating = 0.0;
    
    @Column(name = "total_reviews")
    @Builder.Default
    private Integer totalReviews = 0;
    
    @OneToMany(mappedBy = "product", cascade = CascadeType.ALL, orphanRemoval = true)
    private Set<ProductImage> productImages;
    
    @OneToMany(mappedBy = "product")
    private Set<Review> reviews;
    
    @OneToMany(mappedBy = "product")
    private Set<Wishlist> wishlists;
    
    @OneToMany(mappedBy = "product")
    private Set<CartItem> cartItems;
    
    @OneToMany(mappedBy = "product")
    private Set<OrderItem> orderItems;
}
