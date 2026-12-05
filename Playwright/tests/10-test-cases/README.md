# Chạy nhóm 10 test case

Package này chỉ điều phối các test được chọn từ các spec thành viên; không sửa các spec/config gốc.

## Cấu hình

1. Cài Node.js và npm.
2. Tại thư mục dự án Playwright, cài dependencies nếu chưa có:

   ```powershell
   npm install
   ```

3. Tạo `.env` ở thư mục gốc từ `.env.example`, rồi điền cấu hình phù hợp với môi trường test. Không commit `.env` hoặc thông tin đăng nhập.
4. Chạy ứng dụng, MySQL và dữ liệu seed mà các spec tham chiếu yêu cầu. Kiểm tra đầu vào/dữ liệu cần thiết trong từng spec trước khi chạy.
5. Cấu hình trình duyệt Chrome theo [playwright.config.ts](../../playwright.config.ts). Cấu hình hiện tại dùng Chrome đã cài trên máy và `BASE_URL` là bắt buộc.

Các biến thường dùng gồm `BASE_URL`, `ADMIN_EMAIL`, `ADMIN_PASSWORD`, `USER_EMAIL`, `USER_PASSWORD`, `DB_HOST`, `DB_PORT`, `DB_USER`, `DB_PASSWORD` và `DB_NAME`. Một số case cần thêm biến `PW_*`; xem trực tiếp phần `requiredEnv` trong spec tương ứng và cấu hình các biến đó trong `.env`. Riêng các spec của TranQuangDuy còn đọc `.env` trong thư mục thành viên.

Một số test ghi/xóa dữ liệu hoặc chuẩn bị seed có điều kiện an toàn yêu cầu `ALLOW_DESTRUCTIVE_DB=true` và `DB_NAME=phu_kien_cong_nghe`. Chỉ bật trên cơ sở dữ liệu test đã chuẩn bị đúng seed và sau khi xác nhận tác động của các test. Nếu không thỏa điều kiện, một số test sẽ bị skip/Blocked thay vì được xem là Passed.

## Chạy riêng từng thành viên

Chạy tại thư mục dự án Playwright:

```powershell
npm --prefix tests/10-test-cases run run:vu
npm --prefix tests/10-test-cases run run:tin
npm --prefix tests/10-test-cases run run:thi
npm --prefix tests/10-test-cases run run:duy
npm --prefix tests/10-test-cases run run:toan
```

Hoặc chạy script của một thành viên trực tiếp:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tests/10-test-cases/Group06_23130390_NguyenTruongVu/run.ps1
```

## Chạy riêng theo ID test case

Dùng `-Case` để chọn một hoặc nhiều ID. Có thể chỉ định member tường minh, hoặc để runner tự nhận diện thành viên từ ID:

```powershell
# Chạy đúng một ID, runner tự suy ra thành viên
npm --prefix tests/10-test-cases run run:case -- -Case PROD_MGT_List-3

# Chỉ liệt kê test sẽ chạy, không thực thi
npm --prefix tests/10-test-cases run run:case -- -Case WISHLIST_Move-1 -List

# Chọn nhiều ID cho một thành viên
npm --prefix tests/10-test-cases run run:case -- -Member PhanVanThi -Case Filter-Price-1,Filter-Price-6

# Qua script riêng của thành viên
npm --prefix tests/10-test-cases run run:vu -- -Case ARTICLE_MGT_Comment-6 -List
```

Để chọn nhiều ID, truyền danh sách phân tách bằng dấu phẩy trong cùng tham số `-Case`. Nếu ID được yêu cầu phụ thuộc ID khác theo quan hệ đã khai báo, runner tự thêm các prerequisite theo chuỗi và chỉ chọn chúng, không chạy toàn bộ 10 case của thành viên. Ví dụ, chọn `WISHLIST_Move-1` sẽ chọn thêm `WISHLIST_View-4` và `WISHLIST_Add-4`; chọn `USER_MGT_Add-6` sẽ chọn thêm `USER_MGT_Add-1`.

Nếu muốn chọn cả nhóm 10 case của một thành viên thì dùng lệnh trong phần trước mà không truyền `-Case`. `-Member All` vẫn chọn bộ 50 case yêu cầu và các prerequisite của chúng.

## Chạy demo nhóm

```powershell
npm --prefix tests/10-test-cases run run:all
```

Script chung dùng Playwright `--grep` để chọn các ID trong yêu cầu và bổ sung prerequisite được khai báo trong spec. Các prerequisite được chạy trong cùng lượt để những case phụ thuộc có thể tự xác định Passed/Blocked. Bảng yêu cầu có 50 dòng/nhóm, nhưng `WISHLIST_Add-2/3` của NguyenTruongVu là hai test ID riêng; do đó runner chọn **51 test đích + 6 prerequisite = 57 test**. Đây là số test được chọn, không phải cam kết rằng tất cả sẽ Passed.

Có thể kiểm tra danh sách test được chọn mà không thực thi thao tác trên ứng dụng bằng `-List`, áp dụng cho cả chạy nhóm lẫn chọn ID riêng:

```powershell
npm --prefix tests/10-test-cases run list:all
npm --prefix tests/10-test-cases run run:case -- -Case USER_MGT_Add-6 -List
```

## Ghi chú ánh xạ và giới hạn

- `Filter-Price-1` đã được sinh bởi vòng lặp trong [cn2_TimKiemNangCao.spec.ts](../Group06_23130309_PhanVanThi/cn2_TimKiemNangCao.spec.ts); runner chọn nó cùng các case tìm kiếm khác, không tạo bản sao.
- Spec hiện tại `ADM_SHOP_CREATE-01` của NguyenTrongTin kiểm tra chặn submit khi thiếu trường bắt buộc. Yêu cầu mới mô tả thành công khi bỏ trống trường tùy chọn. Theo lựa chọn của người dùng, runner chạy spec hiện có nguyên trạng; đây là khác biệt nội dung cần lưu ý, không phải xác nhận case đã khớp expected mới.
- Yêu cầu `CART_AddToCart_VariantSelected_001` được ánh xạ theo lựa chọn của người dùng sang test hiện có `CART_AddToCart_SelectVariant_001`. Tên ID trong spec nguồn khác; test nguồn hiện còn TODO về assertion nên kết quả cần được xem xét theo đúng trạng thái thực tế của spec.
- Các test vẫn chạy theo thứ tự khai báo trong spec gốc, không theo thứ tự liệt kê trong file yêu cầu. Các prerequisite được thêm vào regex nhưng không chỉnh sửa dependency logic gốc.
- Các test được chọn có thể tạo/xóa dữ liệu, thay đổi tồn kho, khóa, đơn hàng hoặc wishlist. Chạy riêng hoặc chạy chung trên môi trường/seed được chỉ định; không reseed giữa lượt chạy.

Các script trong package này không thay đổi `playwright.config.ts`, `package.json` gốc hoặc spec thành viên. Bộ test toàn nhóm hiện có vẫn được chạy bằng `npx playwright test` theo cấu hình gốc.
