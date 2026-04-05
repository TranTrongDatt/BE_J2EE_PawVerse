package J2EE.PawVerse.dto.product;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ProductSearchRequest {
    
    private String keyword;
    private Long categoryId;
    private Long brandId;
    private BigDecimal minPrice;
    private BigDecimal maxPrice;
    private Double minRating;
    @Builder.Default
    private Boolean isEnabled = true;
    private Boolean isFeatured;
    @Builder.Default
    private String sortBy = "ngayTao";
    @Builder.Default
    private String sortDirection = "DESC";
    @Builder.Default
    private Integer page = 0;
    @Builder.Default
    private Integer size = 20;
}
