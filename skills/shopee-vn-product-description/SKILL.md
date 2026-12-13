---
name: shopee-vn-product-description
description: "Viết mới hoặc chỉnh mô tả sản phẩm Shopee Việt Nam từ thông số và ảnh đúng SKU; chuyển tính năng thành lợi ích có căn cứ, kiểm tra biến thể và thông tin còn thiếu. Dùng cho mô tả đăng bán đơn lẻ hoặc hàng loạt."
---

# Mô tả sản phẩm Shopee Việt Nam

Đọc [dữ kiện và quy định](references/facts-and-rules.md) cho sản phẩm mới. Viết bản copy dùng ngay cho người mua Việt Nam, không kèm bản dịch Thái/Trung trừ khi được yêu cầu.

## Hai cách làm
- Viết mới: nhận ảnh, thông số, SKU, thương hiệu, bộ gồm gì và chính sách liên quan được xác nhận.
- Chỉnh bài cũ: đối chiếu bài cũ với nguồn sản phẩm; sửa claim sai, nội dung lặp và điểm dễ hiểu nhầm. Chỉ trình bày trước/sau nếu người dùng muốn hoặc cần giải thích thay đổi lớn.

Không lấy mẫu mô tả cũ làm chứng cứ cho thông số chưa rõ. Không tự thêm xuất xứ, năm bảo hành, quà tặng, chính sách đổi trả hoặc công dụng an toàn.

## Khung nội dung mặc định
Ưu tiên đúng mẫu shop/người dùng đã giao. Nếu chưa có mẫu, dùng các phần sau theo dữ kiện thực tế; bỏ mục không liên quan, không kéo dài bằng câu rỗng:
1. Giới thiệu: sản phẩm là gì, dành cho nhu cầu nào, một đến hai câu.
2. Điểm nổi bật: tối đa năm lợi ích thực tế có căn cứ, mỗi ý gắn một đặc tính cụ thể. Không cố đủ năm nếu dữ liệu ít.
3. Thông số: thương hiệu, model/SKU, vật liệu, kích thước/dung tích, màu và xuất xứ chỉ khi đã có.
4. Quy cách và phân loại: khách nhận bao nhiêu món, phụ kiện gì, các lựa chọn khác nhau ở điểm nào.
5. Hướng dẫn dùng, vệ sinh và bảo quản: theo tài liệu; không đoán dùng được với bếp từ, lò vi sóng, máy rửa chén hoặc nhiệt độ chưa xác nhận.
6. Lưu ý mua hàng và chính sách: chỉ thông tin đã được shop cung cấp; lời mời chọn phân loại hoặc đặt hàng ngắn, tự nhiên.

Hashtag chỉ thêm khi người dùng/mẫu shop yêu cầu; đúng ngành hàng và thương hiệu, không cố đủ số lượng bằng từ không liên quan. Đây không phải trường backend keywords (từ khóa ẩn) của Shopee.
Không mặc định biến mô tả thành bản có HTML, bảng Markdown phức tạp, meta description hay bộ keyword kiểu Amazon.

## Viết đúng lợi ích
Viết "đặc tính đã xác nhận → thuận tiện cụ thể". Không suy lợi ích rộng hơn dữ kiện.
Ví dụ: nếu tài liệu xác nhận dung tích 500 ml và nắp vặn, có thể nêu dung tích và cách đóng nắp; chưa có test thì không tự nói giữ lạnh 24 giờ hay chống rò tuyệt đối.
Không suy inox thành an toàn tuyệt đối, nhựa thành BPA-free, xuất xứ thương hiệu thành nơi sản xuất.
Không gắn điểm số, cam kết "tốt nhất", lợi ích y tế, kết quả test hay so sánh trực tiếp với sản phẩm doanh nghiệp khác.
Đừng đưa ví dụ sản phẩm trong skill vào bài của SKU hiện tại.

## Từ khóa và độ dài
Từ khóa chính dùng tự nhiên ở phần đầu và thông số liên quan; không lặp máy móc mọi mục. Chỉ báo số liệu tìm kiếm/xếp hạng nếu có nguồn phù hợp, kèm thời điểm và giới hạn.
Ưu tiên độ dài/định dạng người dùng đã giao. Không kế thừa mức trần của thị trường khác; kiểm tra giới hạn hiện hành qua nguồn chính thức hoặc biểu mẫu trước khi khẳng định đạt chuẩn.
Đếm toàn bộ copy cuối bằng [công cụ đếm](scripts/Measure-Copy.ps1): gồm tiêu đề mục, xuống dòng và hashtag nếu thuộc phần đăng. Không tính ghi chú nội bộ.
Ghi rõ chuẩn đếm NFC; biểu mẫu Shopee là đối chiếu cuối nếu khác cách đếm. Khi chưa rõ giới hạn, vẫn giao bản nháp và số ký tự, không tuyên bố đã kiểm tra hết điều kiện đăng bán.

Ví dụ đếm tệp UTF-8 từ thư mục skill:
    pwsh -NoProfile -File scripts/Measure-Copy.ps1 -InputFile './mo-ta.txt'

## Kiểm tra và bàn giao
- Đối chiếu tên, ảnh, mô tả, phân loại và số món cùng SKU. Chưa được cung cấp phần nào thì ghi phần đó chưa kiểm tra.
- Không lẫn kích thước hộp với sản phẩm, gram với kilogram, số chiếc với số bộ, đường kính với chiều cao.
- Không dùng "màu ngẫu nhiên" nếu bán lựa chọn màu cụ thể.
- Với dữ kiện mâu thuẫn ảnh hưởng quyết định mua, bỏ claim đó khỏi copy và nêu riêng cần xác nhận.
- Bản copy sạch, xuống dòng dễ đọc trên điện thoại; các nguồn, giả định và thông tin thiếu nằm sau bản copy, không lẫn vào nội dung khách đọc.
- Giao mô tả hoàn chỉnh, số ký tự, và ghi chú ngắn nếu có thiếu/xung đột. Nếu thiếu trường bắt buộc ngành hàng, đánh dấu "bản nháp cần bổ sung" và chỉ rõ trường thiếu.
- Nếu yêu cầu kèm tiêu đề/ảnh, dùng skill Shopee VN tương ứng khi có; không tự tạo ảnh nếu người dùng chỉ giao viết chữ.
