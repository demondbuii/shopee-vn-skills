# Shopee VN Skills

**Ba skill cho Codex giúp chuẩn bị ảnh, tiêu đề và mô tả sản phẩm Shopee Việt Nam.**

Dành cho người làm nội dung sản phẩm và vận hành gian hàng: bám đúng SKU, thông số có căn cứ, tiếng Việt tự nhiên và đầu ra dùng được trong công việc.

## Phát triển và điều chỉnh cho Việt Nam

Bản Việt Nam do **demondbuii** phát triển và điều chỉnh từ nền tảng mã nguồn mở, tập trung vào công việc nội dung sản phẩm trên Shopee Việt Nam: hướng dẫn bằng tiếng Việt, kiểm tra dữ kiện và thông tin còn thiếu, kiểm soát nội dung theo SKU, phụ trợ đếm ký tự Unicode và ví dụ giao việc thực tế.

## Các skill

| Skill | Làm gì |
|---|---|
| [shopee-vn-product-imagegen](skills/shopee-vn-product-imagegen/SKILL.md) | Ảnh bìa, tính năng, kích thước, biến thể và bối cảnh sử dụng từ ảnh thật |
| [shopee-vn-product-title](skills/shopee-vn-product-title/SKILL.md) | Tiêu đề tiếng Việt, từ khóa phù hợp, số ký tự và kiểm tra claim |
| [shopee-vn-product-description](skills/shopee-vn-product-description/SKILL.md) | Mô tả, lợi ích có căn cứ, thông số, phân loại và lưu ý mua |

## Cài trong Codex

Tải hoặc clone kho này:

    git clone https://github.com/demondbuii/shopee-vn-skills.git

Chép thư mục của skill cần dùng từ skills/ vào thư mục skill cá nhân của Codex:

- Windows: `$env:USERPROFILE\.codex\skills`
- macOS/Linux: `~/.codex/skills`

Nếu đã có skill trùng tên, sao lưu và đối chiếu trước khi thay thế. Có thể cần mở cuộc trò chuyện mới để Codex nhận danh sách cập nhật. Skill gọi được bằng tên có dấu $ ở đầu.

## Dùng nhanh

    Dùng $shopee-vn-product-imagegen chuẩn bị bộ ảnh cho SKU này từ ảnh và thông số đính kèm. Giữ hình dáng, nhãn, màu và số món.

    Dùng $shopee-vn-product-title viết một tên chính và một tên ngắn cho sản phẩm này, ghi số ký tự và thông tin còn thiếu.

    Dùng $shopee-vn-product-description chỉnh bài mô tả theo thông số và mẫu shop đính kèm; không tự thêm công dụng hoặc chính sách.

Cung cấp: SKU/biến thể, ảnh đúng hàng, thông số đã xác nhận, quy cách bộ và đầu ra mong muốn. Không cần mật khẩu hay API key để viết nội dung.

## Cách làm việc

- Tách thông tin đã xác nhận, chưa rõ và mâu thuẫn.
- Giữ đúng hình dáng, nhãn, màu và cấu tạo trong ảnh.
- Không suy quốc gia thương hiệu thành nơi sản xuất hoặc chất liệu chung thành chứng nhận cụ thể.
- Không bịa lượng tìm kiếm hoặc bảo đảm lên top.
- Không đặt cứng một giới hạn tiêu đề cho mọi trường hợp; đối chiếu biểu mẫu/chính sách hiện hành khi chuẩn bị đăng.
- Hai helper PowerShell chỉ đếm ký tự Unicode NFC; không gọi mạng hoặc gửi dữ liệu.
- Công cụ tạo ảnh do môi trường cung cấp; chi phí/quota và khả năng xuất phụ thuộc công cụ đó.

## Kiểm thử helper

Từ thư mục kho, trên PowerShell 7:

    pwsh -NoProfile -File tests/measure-copy.Tests.ps1

Kiểm tra Unicode NFC, ký tự ngoài BMP và giới hạn độ dài; không tạo ảnh hoặc gọi mạng.

## Phạm vi

Đây là bản điều chỉnh từ bộ gốc, chỉ đóng gói ba skill sản phẩm. Không gồm hai mô-đun WeChat. Không có dữ liệu đơn hàng, ảnh sản phẩm thực tế, tài khoản hoặc báo cáo nội bộ trong kho.

Tham khảo thêm [bộ vận hành e-commerce Việt Nam](https://github.com/demondbuii/ecom-vn-agent-skills) cho dữ liệu, phí, giá, quảng cáo, video, mua hàng và báo cáo.

Dự án cộng đồng độc lập; không phải sản phẩm chính thức của Shopee hoặc OpenAI. Skill hỗ trợ chuẩn bị nội dung, không bảo đảm kết quả kinh doanh hoặc tự cấp quyền đăng bán.

## Ghi nhận và giấy phép

Thông tin ghi nhận nằm trong [NOTICE](NOTICE.md). Thông báo bản quyền và giấy phép MIT của phần kế thừa được giữ trong tệp LICENSE của từng skill. Phần phát triển và tài liệu bổ sung của bản Việt Nam được phân phối theo [MIT](LICENSE).

Phát triển và duy trì bản Việt Nam: [demondbuii](https://github.com/demondbuii).
