# assets/ – File dữ liệu SQL (CSDL `phu_kien_cong_nghe`)

Các file SQL có **cùng cấu trúc bảng và cùng dữ liệu** (gồm seed cho test, đơn hàng, voucher, shop…). Khác nhau duy nhất ở **URL ảnh**.

| File | URL ảnh | Dùng khi |
|---|---|---|
| `old.sql` | URL gốc lấy từ nhiều CDN bên ngoài (Shopee, phukiencongnghe.com.vn, cellphones, phukienpc, fptshop…). Một số link có thể chậm hoặc không còn truy cập được. | Chỉ để lưu bản gốc / đối chiếu. **Không dùng để chạy test.** |
| `pkcn_sau_gop.sql (Cũ)` | Mọi URL ảnh đã thay bằng **một URL duy nhất** (ảnh trên `cdn2.tuoitre.vn`). Mọi sản phẩm hiển thị cùng một hình. | Chỉ khi test không cần phân biệt ảnh giữa các sản phẩm. |
| `pkcn_sau_gop.sql (File hiện tại` | Giống `pkcn_sau_gop.sql (Cũ)`, nhưng mỗi dòng trong `product_images` có **một URL ảnh riêng, không trùng**, dạng `https://picsum.photos/seed/test-{N}/400/300`. | **Dùng để chạy Playwright / demo** (mặc định). |

## Vì sao có hai bước thay URL

1. **`pkcn_sau_gop.sql`:** trang web hiển thị ảnh từ hàng trăm CDN bên ngoài. Khi một số link lỗi hoặc chậm, trình duyệt phải chờ tải ảnh nên script Playwright bị timeout dù logic không đổi. Bản này gom tất cả về một URL để bỏ sự phụ thuộc đó.
2. **`pkcn_sau_gop_new_images.sql`:** gom về một URL lại làm test sai, vì mọi ảnh sản phẩm và biến thể trùng nhau nên không kiểm tra được dữ liệu ảnh khác nhau. Bản này giữ ưu điểm của bước 1 (chỉ một nguồn ảnh, ổn định) nhưng cho mỗi ảnh một URL khác nhau.

## Những chỗ URL ảnh khác nhau giữa các file

`pkcn_sau_gop_new_images.sql` chỉ thay đổi bảng **`product_images`** so với `pkcn_sau_gop.sql`:

- `product_images.url_image`: 588 dòng, mỗi dòng một URL riêng `picsum.photos/seed/test-0` đến `test-587`, gán theo thứ tự `id` của bảng.
  - 194 sản phẩm, mỗi sản phẩm có 2 đến 4 ảnh.
  - 202 ảnh gắn với biến thể (`product_variant_id` có giá trị) và 386 ảnh cấp sản phẩm (`product_variant_id = NULL`, gồm cả ảnh chính `is_main = 1`).
  - Các cột `id`, `product_variant_id`, `product_id`, `is_main` và khóa liên kết giữ nguyên.

Các chỗ sau **vẫn dùng URL duy nhất của `cdn2.tuoitre.vn`** (như `pkcn_sau_gop.sql`):

- `articles.content`: 43 thẻ `<img src>` trong nội dung bài viết.
- `slider_shows.url_image`: 4 dòng.
- `users.avatar`: 1 dòng (user ID 1).
- `contact_shops.img_url`: 1 dòng.

**Giữ nguyên:** `facebook_url`, `instagram_url` của cửa hàng (là link mạng xã hội, không phải ảnh) và toàn bộ dữ liệu khác.

## Lưu ý khi dùng

- **Quy ước seed:** URL có dạng `seed/test-{N}`, mỗi `N` cho ra một ảnh riêng và luôn ổn định giữa các lần tải. Bộ URL đã sinh gồm `test-0` đến `test-973`; file này dùng 588 URL đầu, còn dư `test-588` đến `test-973` cho dữ liệu thêm sau này. Dữ liệu ảnh mới phải dùng `N` chưa được dùng để không trùng.
- **Vẫn là link ngoài:** máy chạy test cần truy cập được `picsum.photos` (và `cdn2.tuoitre.vn` cho các bảng ở trên). Nếu mạng chậm hoặc bị giới hạn tốc độ, test vẫn có thể timeout. Khi đó nên chặn và trả ảnh giả bằng `page.route` của Playwright, ví dụ:

  ```python
  import base64
  PNG_1x1 = base64.b64decode(
      "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA60e6kgAAAABJRU5ErkJggg=="
  )
  page.route("**/picsum.photos/**", lambda route: route.fulfill(
      status=200, content_type="image/png", body=PNG_1x1))
  ```

  URL trong DB vẫn khác nhau (nên test kiểm tra dữ liệu vẫn đúng), nhưng ảnh được trả ngay, không đi ra mạng.
- Bản này vẫn **không** thay đổi `articles`, `slider_shows`, `users`, nên các ảnh ở những chỗ đó vẫn giống nhau. Nếu test cần ảnh khác nhau ở đó, hãy thay tiếp bằng các URL còn dư.

## Cách nạp CSDL

File có `DROP TABLE IF EXISTS` nên nạp lại là **ghi đè sạch toàn bộ DB**. Mỗi lần chạy lại test phải nạp lại file.

```bash
mysql -h <host> -u <user> -p phu_kien_cong_nghe < assets/pkcn_sau_gop_new_images.sql
```

Dữ liệu seed, đơn hàng, voucher và dữ liệu của các thành viên cùng nằm trong file này; ai thêm dữ liệu mới thì báo cả nhóm để cập nhật một file chung.
