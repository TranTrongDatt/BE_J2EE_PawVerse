package J2EE.PawVerse.controller;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.UUID;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

import J2EE.PawVerse.dto.ApiResponse;
import J2EE.PawVerse.dto.review.CreateReviewRequest;
import J2EE.PawVerse.dto.review.ReviewDTO;
import J2EE.PawVerse.dto.review.StaffReplyRequest;
import J2EE.PawVerse.dto.review.UpdateReviewRequest;
import J2EE.PawVerse.entity.User;
import J2EE.PawVerse.repository.UserRepository;
import J2EE.PawVerse.service.ReviewService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;

@RestController
@RequestMapping("/api")
@RequiredArgsConstructor
@Slf4j
public class ReviewController {
    
    private final ReviewService reviewService;
    private final UserRepository userRepository;
    
    @PostMapping("/user/reviews")
    @PreAuthorize("hasAnyRole('USER', 'ADMIN', 'STAFF')")
    public ResponseEntity<ApiResponse<ReviewDTO>> createReview(
            @Valid @RequestBody CreateReviewRequest request,
            Authentication authentication) {
        try {
            Long userId = getUserIdFromAuth(authentication);
            ReviewDTO review = reviewService.createReview(userId, request);
            return ResponseEntity.ok(ApiResponse.success(review, "Đánh giá thành công"));
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(ApiResponse.error(e.getMessage()));
        }
    }

    @PutMapping("/user/reviews/{reviewId}")
    @PreAuthorize("hasAnyRole('USER', 'ADMIN', 'STAFF')")
    public ResponseEntity<ApiResponse<ReviewDTO>> updateReview(
            @PathVariable Long reviewId,
            @Valid @RequestBody UpdateReviewRequest request,
            Authentication authentication) {
        try {
            Long userId = getUserIdFromAuth(authentication);
            ReviewDTO review = reviewService.updateReview(reviewId, userId, request);
            return ResponseEntity.ok(ApiResponse.success(review, "Cập nhật đánh giá thành công"));
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(ApiResponse.error(e.getMessage()));
        }
    }

    @DeleteMapping("/user/reviews/{reviewId}")
    @PreAuthorize("hasAnyRole('USER', 'ADMIN', 'STAFF')")
    public ResponseEntity<ApiResponse<Void>> deleteReview(
            @PathVariable Long reviewId,
            Authentication authentication) {
        try {
            Long userId = getUserIdFromAuth(authentication);
            reviewService.deleteReview(reviewId, userId);
            return ResponseEntity.ok(ApiResponse.success(null, "Xóa đánh giá thành công"));
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(ApiResponse.error(e.getMessage()));
        }
    }

    @GetMapping("/public/products/{productId}/reviews")
    public ResponseEntity<ApiResponse<Page<ReviewDTO>>> getProductReviews(
            @PathVariable Long productId,
            @RequestParam(required = false) Integer rating,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "10") int size) {
        try {
            Pageable pageable = PageRequest.of(page, size);
            Page<ReviewDTO> reviews = reviewService.getProductReviews(productId, rating, pageable);
            return ResponseEntity.ok(ApiResponse.success(reviews));
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(ApiResponse.error(e.getMessage()));
        }
    }

    @GetMapping("/public/products/{productId}/reviews/stats")
    public ResponseEntity<ApiResponse<Map<String, Object>>> getRatingDistribution(
            @PathVariable Long productId) {
        try {
            Map<String, Object> stats = reviewService.getRatingDistribution(productId);
            return ResponseEntity.ok(ApiResponse.success(stats));
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(ApiResponse.error(e.getMessage()));
        }
    }

    @GetMapping("/user/reviews/can-review/{productId}")
    @PreAuthorize("hasAnyRole('USER', 'ADMIN', 'STAFF')")
    public ResponseEntity<ApiResponse<Boolean>> canUserReviewProduct(
            @PathVariable Long productId,
            Authentication authentication) {
        try {
            Long userId = getUserIdFromAuth(authentication);
            boolean canReview = reviewService.canUserReviewProduct(userId, productId);
            return ResponseEntity.ok(ApiResponse.success(canReview));
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(ApiResponse.error(e.getMessage()));
        }
    }

    @GetMapping("/user/reviews/reviewed-products/{orderId}")
    @PreAuthorize("hasAnyRole('USER', 'ADMIN', 'STAFF')")
    public ResponseEntity<ApiResponse<List<Long>>> getReviewedProductsForOrder(
            @PathVariable Long orderId,
            Authentication authentication) {
        try {
            Long userId = getUserIdFromAuth(authentication);
            List<Long> reviewedProductIds = reviewService.getReviewedProductIdsForOrder(userId, orderId);
            return ResponseEntity.ok(ApiResponse.success(reviewedProductIds));
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(ApiResponse.error(e.getMessage()));
        }
    }
    
    @GetMapping("/user/reviews")
    @PreAuthorize("hasAnyRole('USER', 'ADMIN', 'STAFF')")
    public ResponseEntity<ApiResponse<Page<ReviewDTO>>> getUserReviews(
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "10") int size,
            Authentication authentication) {
        try {
            Long userId = getUserIdFromAuth(authentication);
            Pageable pageable = PageRequest.of(page, size);
            Page<ReviewDTO> reviews = reviewService.getUserReviews(userId, pageable);
            return ResponseEntity.ok(ApiResponse.success(reviews));
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(ApiResponse.error(e.getMessage()));
        }
    }

    // Staff reply endpoint
    @PostMapping("/staff/reviews/{reviewId}/reply")
    @PreAuthorize("hasAnyRole('STAFF', 'ADMIN')")
    public ResponseEntity<ApiResponse<ReviewDTO>> addStaffReply(
            @PathVariable Long reviewId,
            @Valid @RequestBody StaffReplyRequest request,
            Authentication authentication) {
        try {
            Long staffUserId = getUserIdFromAuth(authentication);
            ReviewDTO review = reviewService.addStaffReply(reviewId, staffUserId, request);
            return ResponseEntity.ok(ApiResponse.success(review, "Phản hồi thành công"));
        } catch (Exception e) {
            return ResponseEntity.badRequest().body(ApiResponse.error(e.getMessage()));
        }
    }
    
    // Upload media for reviews (images/videos)
    @PostMapping("/user/reviews/upload-media")
    @PreAuthorize("hasAnyRole('USER', 'ADMIN', 'STAFF')")
    public ResponseEntity<ApiResponse<List<String>>> uploadReviewMedia(
            @RequestParam("files") MultipartFile[] files) {
        try {
            if (files.length > 5) {
                return ResponseEntity.badRequest().body(ApiResponse.error("Tối đa 5 file mỗi đánh giá"));
            }

            Set<String> ALLOWED_TYPES = Set.of(
                "image/jpeg", "image/png", "image/webp", "image/gif",
                "video/mp4", "video/webm"
            );
            long MAX_IMAGE_SIZE = 5L * 1024 * 1024;   // 5MB
            long MAX_VIDEO_SIZE = 30L * 1024 * 1024;   // 30MB

            Path uploadDir = Paths.get("uploads/reviews").toAbsolutePath();
            Files.createDirectories(uploadDir);

            List<String> urls = new ArrayList<>();
            for (MultipartFile file : files) {
                if (file.isEmpty()) continue;

                String contentType = file.getContentType();
                if (contentType == null || !ALLOWED_TYPES.contains(contentType.toLowerCase())) {
                    return ResponseEntity.badRequest().body(
                        ApiResponse.error("Định dạng không hợp lệ: " + file.getOriginalFilename() + ". Chỉ chấp nhận JPG, PNG, WebP, GIF, MP4, WebM"));
                }

                boolean isVideo = contentType.startsWith("video/");
                long maxSize = isVideo ? MAX_VIDEO_SIZE : MAX_IMAGE_SIZE;
                if (file.getSize() > maxSize) {
                    return ResponseEntity.badRequest().body(
                        ApiResponse.error("File " + file.getOriginalFilename() + " vượt quá " + (isVideo ? "30MB" : "5MB")));
                }

                String ext = "";
                String originalName = file.getOriginalFilename();
                if (originalName != null && originalName.contains(".")) {
                    ext = originalName.substring(originalName.lastIndexOf("."));
                }
                String filename = UUID.randomUUID() + ext;
                Path filePath = uploadDir.resolve(filename);
                file.transferTo(filePath.toFile());
                urls.add("/uploads/reviews/" + filename);
            }

            return ResponseEntity.ok(ApiResponse.success(urls, "Upload thành công"));
        } catch (IOException e) {
            log.error("Failed to upload review media", e);
            return ResponseEntity.badRequest().body(ApiResponse.error("Lỗi upload file"));
        }
    }

    private Long getUserIdFromAuth(Authentication authentication) {
        String username = authentication.getName();
        User user = userRepository.findByUsername(username)
                .orElseThrow(() -> new RuntimeException("Không tìm thấy người dùng"));
        return user.getIdUser();
    }
}
