# Shopee VN Skills

**Từ ảnh thật và thông số sản phẩm đến bộ nội dung Shopee rõ ràng, nhất quán.**
**Turn real product photos and verified specifications into clear, consistent Shopee listings.**

[Tiếng Việt](#tiếng-việt) · [English](#english)

## Tiếng Việt

### Dành cho người làm nội dung và vận hành Shopee Việt Nam

Một SKU mới thường kéo theo ba việc: chuẩn bị ảnh, đặt tên và viết mô tả. **Shopee VN Skills** giúp bạn giao từng việc cho Codex theo quy trình rõ ràng, với dữ liệu cần cung cấp và đầu ra có thể kiểm tra.

Skill là bộ hướng dẫn để AI biết cần hỏi gì, xử lý thế nào và trả kết quả ra sao. Bạn có thể cài riêng từng skill và giao việc bằng tiếng Việt.

### Phần tôi phát triển cho Việt Nam

Bản Việt Nam do **demondbuii** phát triển và điều chỉnh trên nền tảng mã nguồn mở. Tôi tập trung vào hướng dẫn tiếng Việt, kiểm tra dữ kiện theo từng SKU/biến thể, chỉ rõ thông tin thiếu hoặc mâu thuẫn, bổ sung công cụ đếm ký tự Unicode và ví dụ giao việc phù hợp với vận hành Shopee Việt Nam.

### 1. Ảnh sản phẩm — giúp khách nhìn đúng món hàng

[shopee-vn-product-imagegen](skills/shopee-vn-product-imagegen/SKILL.md)

- **Bạn cung cấp:** ảnh thật, SKU/biến thể, kích thước, chất liệu, quy cách bộ và thông điệp cần thể hiện.
- **Bạn nhận:** hỗ trợ chuẩn bị ảnh bìa, ảnh tính năng, kích thước, phân loại và bối cảnh sử dụng; hình dáng, màu, nhãn và số món phải bám đúng sản phẩm.
- **Dùng khi:** ra mắt SKU mới hoặc làm lại bộ ảnh đang thiếu nhất quán. Công cụ tạo ảnh và khả năng xuất phụ thuộc môi trường Codex đang dùng.

```text
Dùng $shopee-vn-product-imagegen chuẩn bị bộ ảnh cho SKU này từ ảnh thật và thông số đính kèm. Giữ đúng nhãn, màu và số món; chỉ rõ thông tin cần xác nhận.
```

### 2. Tiêu đề — rõ sản phẩm, rõ điểm khác biệt

[shopee-vn-product-title](skills/shopee-vn-product-title/SKILL.md)

- **Bạn cung cấp:** tên hàng, thương hiệu, thông số chính, biến thể, điểm khác biệt có căn cứ và giới hạn của biểu mẫu đăng bán.
- **Bạn nhận:** tiêu đề tiếng Việt, cách sắp xếp từ khóa phù hợp, số ký tự và những thông tin còn thiếu trước khi đăng.
- **Dùng khi:** đặt tên SKU mới hoặc chuẩn hóa tên trong danh mục. Không bịa lượng tìm kiếm hay hứa hẹn thứ hạng.

```text
Dùng $shopee-vn-product-title viết một tiêu đề chính và một bản ngắn cho sản phẩm này. Ghi số ký tự, kiểm tra thông tin sản phẩm và không thêm công dụng chưa có căn cứ.
```

### 3. Mô tả — trả lời những điều khách cần biết trước khi mua

[shopee-vn-product-description](skills/shopee-vn-product-description/SKILL.md)

- **Bạn cung cấp:** thông số đã xác nhận, lợi ích có căn cứ, quy cách bộ, phân loại, hướng dẫn sử dụng và chính sách shop được phép công bố.
- **Bạn nhận:** bản mô tả có cấu trúc, kết nối tính năng với nhu cầu sử dụng, làm rõ thông số, phân loại và lưu ý mua hàng.
- **Dùng khi:** viết listing mới hoặc xử lý bài mô tả đang dài, thiếu ý hay dễ nhầm giữa các biến thể.

```text
Dùng $shopee-vn-product-description viết lại mô tả theo dữ liệu và mẫu shop đính kèm. Tách rõ phân loại, thông số và lưu ý mua; đánh dấu phần chưa đủ dữ liệu.
```

### Bắt đầu với một SKU

Chuẩn bị ảnh đúng hàng, mã SKU/biến thể, thông số, quy cách bộ và mẫu nội dung mong muốn. Sau đó giao việc theo thứ tự **ảnh → tiêu đề → mô tả**, rồi đối chiếu cả ba phần trước khi đăng.

### Cài trong Codex

```text
git clone https://github.com/demondbuii/shopee-vn-skills.git
```

Chép thư mục skill cần dùng bên trong `skills/` vào thư mục skill cá nhân:

- Windows: `$env:USERPROFILE\.codex\skills`
- macOS/Linux: `~/.codex/skills`

Sao lưu và đối chiếu trước khi thay skill trùng tên. Mở chat mới nếu Codex chưa nhận danh sách cập nhật. Gọi skill bằng tên có dấu `$` ở đầu.

### Nguyên tắc nội dung và phạm vi

- Tách dữ kiện đã xác nhận, chưa rõ và mâu thuẫn; không tự thêm chứng nhận, xuất xứ, công dụng hoặc chính sách.
- Đối chiếu giới hạn tiêu đề và yêu cầu đăng bán hiện hành; không áp một giới hạn cố định cho mọi trường hợp.
- Hai công cụ PowerShell chỉ đếm ký tự Unicode NFC, không gọi mạng. Viết nội dung không cần mật khẩu hoặc API key.
- Công cụ tạo ảnh có thể có chi phí hoặc quota riêng. Kiểm tra lại ảnh và nội dung trước khi đăng.
- Kho chỉ đóng gói ba skill sản phẩm; không gồm mô-đun WeChat hoặc dữ liệu kinh doanh nội bộ.

Kiểm thử công cụ đếm ký tự trên PowerShell 7, từ thư mục kho:

```text
pwsh -NoProfile -File tests/measure-copy.Tests.ps1
```

Kiểm tra Unicode NFC, ký tự ngoài BMP và giới hạn độ dài; không tạo ảnh hoặc gọi mạng.

Cần xử lý dữ liệu, phí, giá, quảng cáo, video, mua hàng và báo cáo? Xem [E-commerce VN Agent Skills](https://github.com/demondbuii/ecom-vn-agent-skills).

### Ghi nhận và giấy phép

Xem [NOTICE](NOTICE.md), [LICENSE](LICENSE) và LICENSE trong từng skill. Thông báo bản quyền và giấy phép MIT của phần kế thừa được giữ nguyên; phần phát triển và tài liệu bổ sung của bản Việt Nam cũng được phân phối theo MIT. Phát triển và duy trì: [demondbuii](https://github.com/demondbuii).

Dự án cộng đồng độc lập, không phải sản phẩm chính thức của Shopee hoặc OpenAI. Skill hỗ trợ chuẩn bị nội dung, không bảo đảm kết quả kinh doanh hoặc tự cấp quyền đăng bán.

---

## English

### Built for product content teams and Shopee operators in Vietnam

A new SKU usually means three jobs: preparing images, writing a title and building a description. **Shopee VN Skills** helps you brief Codex for each job with clear inputs and outputs you can review.

A skill is a set of instructions that guides AI on what to ask, how to work and what to deliver. Install only the skills you need. The workflows are designed for Vietnamese product content.

### What I developed for Vietnam

**demondbuii** developed and adapted this Vietnam edition on an open-source foundation. My contributions focus on Vietnamese instructions, SKU and variant fact checks, missing or conflicting information, Unicode character-count helpers and practical briefs for Shopee Vietnam operations.

### 1. Product images — show customers the actual product

[shopee-vn-product-imagegen](skills/shopee-vn-product-imagegen/SKILL.md)

- **Provide:** real photos, SKU/variant, dimensions, materials, set contents and the message to communicate.
- **Receive:** assistance preparing cover, feature, dimension, variant and usage-scene images while preserving product shape, color, labels and item count.
- **Use it for:** new SKU launches or inconsistent image sets. Image generation and export depend on the tools available in your Codex environment.

```text
Use $shopee-vn-product-imagegen to prepare an image set from these real photos and verified specifications. Preserve labels, colors and item count; flag anything that needs confirmation.
```

### 2. Product titles — make the product and its differences clear

[shopee-vn-product-title](skills/shopee-vn-product-title/SKILL.md)

- **Provide:** product name, brand, key specifications, variants, supported differentiators and the limits shown in your listing form.
- **Receive:** Vietnamese title options, relevant keyword arrangement, character counts and missing information to resolve before publishing.
- **Use it for:** new SKU naming or catalog consistency. Search volumes and ranking guarantees are not invented.

```text
Use $shopee-vn-product-title to write one main title and one short version. Report character counts, check product facts and avoid unsupported claims.
```

### 3. Product descriptions — answer questions before customers buy

[shopee-vn-product-description](skills/shopee-vn-product-description/SKILL.md)

- **Provide:** verified specifications, supported benefits, set contents, variants, usage instructions and approved shop policies.
- **Receive:** a structured description connecting features to practical needs, with clear specifications, variant differences and purchase notes.
- **Use it for:** new listings or descriptions that are long, incomplete or confusing across variants.

```text
Use $shopee-vn-product-description to rewrite this description from the attached facts and shop template. Separate variants, specifications and purchase notes; flag missing information.
```

### Start with one SKU

Prepare real product photos, SKU/variant IDs, specifications, set contents and your preferred content format. Work through **images → title → description**, then check that all three match before publishing.

### Install in Codex

```text
git clone https://github.com/demondbuii/shopee-vn-skills.git
```

Copy the skill folders you need from `skills/` into your personal Codex skills directory:

- Windows: `$env:USERPROFILE\.codex\skills`
- macOS/Linux: `~/.codex/skills`

Back up and compare any existing skill with the same name before replacing it. Start a new chat if Codex has not refreshed its skill list. Invoke a skill using `$` followed by its name.

### Content principles and scope

- Separate confirmed, missing and conflicting facts. Do not invent certifications, origin, benefits or shop policies.
- Check current title limits and listing requirements rather than applying one fixed limit everywhere.
- The two PowerShell helpers count Unicode NFC characters locally and make no network calls. Writing content requires no password or API key.
- Image tools may have their own costs or quotas. Review images and copy before publishing.
- This repository packages only three product skills, excluding WeChat modules and internal business data.

Run the character-count checks from the repository directory in PowerShell 7:

```text
pwsh -NoProfile -File tests/measure-copy.Tests.ps1
```

The checks cover Unicode NFC, non-BMP characters and length limits without generating images or calling the network.

For data, fees, pricing, ads, video, purchasing and reporting, see [E-commerce VN Agent Skills](https://github.com/demondbuii/ecom-vn-agent-skills).

### Attribution and license

See [NOTICE](NOTICE.md), [LICENSE](LICENSE) and each skill’s LICENSE file. Inherited copyright notices and MIT license terms are preserved. Vietnam-edition additions and documentation are also distributed under MIT. Developed and maintained by [demondbuii](https://github.com/demondbuii).

This is an independent community project, not an official Shopee or OpenAI product. It assists content preparation; it does not guarantee business results or grant publishing access.
