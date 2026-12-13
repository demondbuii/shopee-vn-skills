---
name: shopee-vn-product-imagegen
description: "Tạo hoặc chỉnh ảnh sản phẩm cho Shopee Việt Nam từ ảnh và thông số đúng SKU; giữ hình dáng, nhãn, biến thể và viết chữ tiếng Việt. Dùng khi cần ảnh bìa, ảnh tính năng, kích thước hoặc bộ ảnh đăng bán."
---

# Ảnh sản phẩm Shopee Việt Nam

Đọc [dữ kiện và quy định](references/facts-and-rules.md) khi bắt đầu một sản phẩm mới. Mặc định làm cho người mua tại Việt Nam. Tôn trọng số ảnh, phong cách, kích thước và thư mục giao mà người dùng đã yêu cầu.

## Chốt đầu vào
- Xem ảnh gốc trước khi chỉnh. Phân loại ảnh: ảnh cần sửa / ảnh neo sản phẩm / ảnh cấu tạo / ảnh tham khảo phong cách. Ghi rõ ảnh nào chứng minh thông tin nào.
- Chốt SKU, màu, bộ gồm bao nhiêu món, phụ kiện đi kèm và những gì chỉ là đạo cụ.
- Giữ tỷ lệ thân, nắp, quai, tay cầm, độ sâu, cấu trúc, logo và chữ in trên bao bì. Không đổi kiểu dáng để đẹp hơn.
- Ảnh đóng không đủ chứng minh bên trong. Với mặt cắt, mở nắp, tháo rời, cần ảnh cấu tạo liên quan; nếu thiếu thì chọn góc thể hiện được bằng chứng hiện có.
- Thiếu ảnh neo cần thiết: yêu cầu người dùng cung cấp; không dựng một sản phẩm khác thay thế.

## Lên bộ ảnh
Với bộ ảnh, lưu kế hoạch trước lượt tạo đầu: tên tệp, vai trò ảnh, thông điệp chính, chữ chính xác, SKU, ảnh tham chiếu, cảnh/góc máy và các chi tiết cần giữ. Có thể dùng bảng Markdown trong thư mục công việc; không bắt người dùng duyệt lại nếu họ đã giao làm.
Chỉ dừng duyệt prompt (câu lệnh tạo ảnh) khi người dùng đã yêu cầu xem trước.

Chọn vai trò theo dữ kiện và số ảnh được giao, không tự ép mọi SKU có đủ một bộ cố định:
- Bìa: nhận ra ngay đúng sản phẩm/bộ; nền sạch, sản phẩm nổi bật; ít chữ hoặc không chữ tùy brief.
- Biến thể: chỉ các màu/model có thật; không trình bày các lựa chọn như một bộ tất cả cùng được nhận.
- Tính năng: một ảnh một thông điệp có chứng cứ.
- Chi tiết/chất liệu: macro đúng bề mặt và cấu tạo thực tế.
- Kích thước: mũi tên chạm đúng hai đầu đo; phân biệt kích thước thân và tổng thể.
- Cách dùng/bối cảnh: hợp lý với sản phẩm; đạo cụ không làm khách hiểu là hàng tặng.
- Thành phần bộ/lưu ý: số món và phụ kiện khớp thông tin bán.

Nếu người dùng chỉ nói "bộ ảnh" mà chưa có số lượng, đề xuất số ảnh vừa đủ dựa trên dữ kiện; nêu giả định ngắn và tiến hành. Đối chiếu số ảnh được phép khi chuẩn bị đăng bán, không coi gợi ý này là yêu cầu của Shopee.

## Tạo và chỉnh
- Dùng công cụ tạo/chỉnh ảnh tích hợp được môi trường hỗ trợ; tuân thủ skill imagegen của môi trường khi có. Dùng ảnh neo thực tế theo cơ chế tham chiếu mà công cụ hỗ trợ. Không bắt buộc một API ngoài hay khóa API.
- Mặc định đề xuất bố cục vuông 1:1, kích thước theo brief và khả năng xuất của công cụ. Đây là lựa chọn thiết kế, không phải thông số bắt buộc Shopee. Không hứa xuất 2048 px nếu công cụ không đáp ứng.
- Tạo chữ mới bằng tiếng Việt có dấu, ngắn, đọc được trên điện thoại. Tên thương hiệu/model và chữ gốc trên nhãn giữ nguyên; không dịch hoặc vẽ lại sai.
- Ảnh phong cách chỉ đóng góp bố cục, màu và ánh sáng; không mang sản phẩm, claim, logo hay phụ kiện của ảnh tham khảo sang sản phẩm hiện tại.
- Bối cảnh có điểm tựa, tỷ lệ và tiếp xúc tay hợp lý. Không làm người, đạo cụ hoặc khung chữ lấn át hàng bán.
- Không tạo đối thủ giả để chứng minh ưu thế, nhãn kiểm định giả, kết quả test giả hay biểu tượng tạo cảm giác được Shopee chứng nhận.
- Với yêu cầu sửa nhỏ, chỉnh đúng vùng/chi tiết đó và giữ bản đã duyệt. Chỉ tái tạo ảnh lỗi, không làm lại cả bộ khi không cần.
- Chữ lỗi/nhãn méo không được chấp nhận vì tổng thể đẹp. Thử sửa có mục tiêu; sau hai lượt sửa cùng lỗi mà vẫn không đạt, báo rõ ảnh nào chưa đạt và đề xuất cách xử lý bằng ảnh gốc. Đây là điểm dừng chất lượng, không phải lý do giấu lỗi hoặc giao ảnh lỗi như thành phẩm.

## Kiểm tra và giao
Xem từng ảnh ở kích thước đầy đủ và thu nhỏ: đúng SKU/màu, hình dáng, nhãn, chữ/dấu tiếng Việt, số món, mũi tên, claim, bóng/điểm tựa, tỷ lệ và kích thước thực tế của tệp.
Đối chiếu tệp với kế hoạch. Dùng tên dễ nhận biết như 01-bia.png, 02-tinh-nang.png; không trộn bản lỗi vào thư mục thành phẩm.
Giao ảnh hiển thị được, đường dẫn tệp, số ảnh đạt và phần còn thiếu. Phân biệt ảnh đã kiểm tra với ảnh chỉ mới tạo.
Nhắc ngắn rằng bộ đăng bán cần ảnh thật tự chụp của người bán theo nguồn Shopee; ảnh AI không được mô tả là ảnh tự chụp. Nếu chỉ giao ảnh AI thì ghi rõ phần ảnh thật chưa được kiểm tra.
