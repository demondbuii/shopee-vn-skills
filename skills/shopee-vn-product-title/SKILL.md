---
name: shopee-vn-product-title
description: "Viết mới hoặc tối ưu tên sản phẩm Shopee Việt Nam bằng tiếng Việt có dấu, từ khóa phù hợp và thông số đã xác nhận; kiểm tra độ dài và claim. Dùng cho một SKU hoặc danh sách SKU."
---

# Tiêu đề sản phẩm Shopee Việt Nam

Đọc [dữ kiện và quy định](references/facts-and-rules.md) cho sản phẩm mới. Bản chính viết cho người mua Việt Nam, không kèm bản dịch Thái/Trung nếu không được yêu cầu.

## Đầu vào và cách viết
Cần xác định đúng loại sản phẩm, thương hiệu nếu có, SKU/model, phân loại bán, thông số chủ chốt và mục tiêu độ dài người dùng giao.
Không tự thêm thương hiệu, model, công dụng, dung tích, chứng nhận hoặc "chính hãng" từ phỏng đoán.

Chọn thứ tự theo cách người mua nhận diện hàng:
Tên loại sản phẩm + thương hiệu/model đã xác nhận + thông số hoặc đặc điểm phân biệt + ngữ cảnh dùng nếu còn cần.
Đây là khung biên tập, không phải công thức xếp hạng Shopee; điều chỉnh thứ tự theo brief/shop và ngành hàng. Nếu là bộ, nêu "Bộ" hoặc "Combo" và đúng số món.

- Tiếng Việt tự nhiên có dấu; giữ đúng thương hiệu, model và đơn vị tiêu chuẩn.
- Từ khóa chính xuất hiện sớm, tránh lặp đồng nghĩa chỉ để kéo dài. Không nhồi hashtag, emoji, chữ hoa cả câu hoặc ký tự trang trí.
- Không đưa giá, giảm giá, miễn phí vận chuyển, "bán chạy", "hot", "số 1" vào tên.
- Không sao chép thương hiệu đối thủ hoặc đánh tráo hàng bán bằng từ khóa phụ kiện/tương thích.
- Các thông số biến thể chỉ đưa vào tên chung nếu đúng với toàn bộ lựa chọn. Với SKU khác nhau, giữ từng hàng riêng.

## Từ khóa
Nếu người dùng yêu cầu khảo sát hiện hành, dùng nguồn Shopee VN công khai/nguồn kết nối phù hợp, ghi nguồn và ngày. Tách từ ngữ quan sát được khỏi đặc tính sản phẩm.
Nếu không khảo sát được, gọi là "từ khóa đề xuất theo ngữ nghĩa", không tự ghi search volume (lượng tìm kiếm), lượng truy cập hoặc cam kết lên top.
Có thể tham khảo cách gọi của đối thủ, nhưng mức độ lặp trong vài bài không phải số liệu nhu cầu thị trường.

## Độ dài
- Không đặt cứng 120 ký tự hoặc một dải mục tiêu cho tất cả yêu cầu.
- Nếu người dùng giao mục tiêu, áp dụng như ràng buộc biên tập. Giới hạn nền tảng cần có nguồn/biểu mẫu đúng thị trường hiện hành; nếu xung đột, đưa bản phù hợp và giải thích ngắn.
- Chuẩn hóa Unicode NFC (gom cách gõ dấu về cùng dạng), đếm cả khoảng trắng và dấu câu của chính chuỗi cuối; không đếm nhãn "Tiêu đề". Dùng [công cụ đếm](scripts/Measure-Copy.ps1) bằng PowerShell 7; có thể dùng công cụ tương đương đã kiểm chứng.
- Khi chưa xác minh giới hạn Shopee, vẫn giao bản đề xuất và số ký tự, ghi riêng "chưa đối chiếu giới hạn hiện hành"; không tuyên bố đã đạt giới hạn nền tảng.
- Nếu có giới hạn, kiểm lại sau mỗi lần sửa. Rút cụm dư trước, giữ đúng loại hàng, thông số phân biệt và cấu trúc bộ.

Ví dụ chạy từ thư mục skill:
    pwsh -NoProfile -File scripts/Measure-Copy.ps1 -Text 'Bình giữ nhiệt Shop B 500 ml' -MaxChars 100

100 ở ví dụ chỉ là yêu cầu biên tập giả định, không phải giới hạn Shopee.

## Giao kết quả
Mặc định một tên chính và một tên ngắn hơn, kèm số ký tự và ghi chú từ khóa/claim ngắn tách khỏi phần copy. Nếu chỉ yêu cầu một tên thì chỉ giao một.
Với nhiều SKU: bảng SKU | tên chính | số ký tự | tên ngắn | điểm cần xác nhận. Không cộng/trộn đặc điểm giữa các hàng.
Không cần báo cáo SEO dài nếu người dùng chỉ yêu cầu viết tên. SEO là tối ưu để người mua dễ tìm thấy sản phẩm; không có bảo đảm thứ hạng.
