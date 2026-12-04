# Instructions

- Following Playwright test failed.
- Explain why, be concise, respect Playwright best practices.
- Provide a snippet of code with the fix, if possible.

# Test info

- Name: asm7.spec.js >> Add-DeliveryAddress-7: SĐT sai định dạng - thừa số (11 số)
- Location: tests\asm7.spec.js:210:7

# Error details

```
Error: expect(locator).toBeVisible() failed

Locator: getByText(/sai định dạng|không đúng định dạng|không hợp lệ/i).first()
Expected: visible
Timeout: 5000ms
Error: element(s) not found

Call log:
  - Expect "toBeVisible" getByText(/sai định dạng|không đúng định dạng|không hợp lệ/i).first() with timeout 5000ms
  - waiting for getByText(/sai định dạng|không đúng định dạng|không hợp lệ/i).first()

```

```yaml
- list:
  - listitem:
    - strong: Phụ Kiện Công Nghệ
  - listitem:
    - text: "Kết nối với chúng tôi:"
    - link:
      - /url: ""
    - link:
      - /url: ""
- link "Hello, USER":
  - /url: /personal_info
  - paragraph: Hello, USER
- link:
  - /url: /
  - img
- searchbox "Tìm kiếm sản phẩm..."
- button
- link "0":
  - /url: /view-cart
- list:
  - listitem:
    - link "TRANG CHỦ":
      - /url: /
  - listitem:
    - link "GIỚI THIỆU":
      - /url: /view-introduce
  - listitem:
    - link "DANH MỤC SẢN PHẨM":
      - /url: /product-category?id=
  - listitem:
    - link "TIN TỨC":
      - /url: /news
  - listitem:
    - link "LIÊN HỆ VỚI CHÚNG TÔI":
      - /url: /view-contact-shop
- main:
  - img
  - strong: USER
  - list:
    - listitem:
      - link "Tài khoản":
        - /url: /personal_info
    - listitem:
      - link "Lịch sử đơn hàng":
        - /url: /order-history
    - listitem:
      - link "Địa chỉ":
        - /url: /address-user
    - listitem:
      - link "Quản lý khóa số":
        - /url: /user-key
    - listitem:
      - link "Đăng xuất":
        - /url: /logout
  - heading "Địa chỉ đã lưu" [level=3]
  - button "+ Thêm địa chỉ mới"
  - separator
  - paragraph: Địa chỉ
  - table:
    - rowgroup:
      - row "Thi mvuqgz80314 | (+84) 03788724033 KTX khu B mvuqgz80103 , TP.Hồ Chí Minh Mặc định Cập nhật Xóa":
        - cell "Thi mvuqgz80314 | (+84) 03788724033 KTX khu B mvuqgz80103 , TP.Hồ Chí Minh Mặc định":
          - paragraph: Thi mvuqgz80314
          - text: "| (+84)"
          - paragraph: "03788724033"
          - text: KTX khu B mvuqgz80103
          - paragraph
          - text: ","
          - paragraph: TP.Hồ Chí Minh
          - text: Mặc định
        - cell "Cập nhật Xóa":
          - button "Cập nhật"
          - button "Xóa":
            - link "Xóa":
              - /url: /delete-address?id=109
- list:
  - listitem: "Gọi: 0793189034"
  - listitem: "Hotline: 0232323889"
  - listitem: "Địa chỉ: Đại Học Nông Lâm, tp HCM, Linh Trung, Thủ Đức"
  - listitem: "Email: pkcn.sp@gmail.com"
- list:
  - listitem:
    - link "Phương thức thanh toán":
      - /url: /view-payment-method
  - listitem:
    - link "Phương thức giao hàng":
      - /url: /view-shipping-method
  - listitem:
    - link "Chính sách bảo hành":
      - /url: /view-warranty-policy
  - listitem:
    - link "Chính sách bảo mật":
      - /url: /view-privacy-policy
  - listitem:
    - link "Điều khoản dịch vụ":
      - /url: /view-term-service
- list:
  - listitem:
    - link "Facebook":
      - /url: ""
  - listitem:
    - link "Instagram":
      - /url: ""
- paragraph: Copyright © 2025 Phụ Kiện Công Nghệ
```

# Test source

```ts
  117 |       await rows.first().getByRole('link', { name: 'Xóa' }).click();
  118 |       await expect(rows).toHaveCount(n - 1);
  119 |     }
  120 |   }
  121 | });
  122 | 
  123 | 
  124 | // Thêm với nội dung đầy đủ
  125 | test('Add-DeliveryAddress-1: thêm với đầy đủ các trường', async ({ page }) => {
  126 |   const d = duLieuMoi();
  127 |   clear.push(d.sdt);
  128 |   await vaoTrangDiaChi(page);
  129 |   await themDiaChi(page, d);
  130 | 
  131 |   const dong = dongTheo(page, d.sdt);
  132 |   await expect(dong).toHaveCount(1);
  133 |   await kiemTraDong(dong, d);
  134 | });
  135 | 
  136 | //Để trống tất cả -> mong đợi thông báo bắt buộc
  137 | test('Add-DeliveryAddress-2: để trống tất cả các trường', async ({ page }) => {
  138 |   await vaoTrangDiaChi(page);
  139 |   const soTruoc = await demDong(page);
  140 | 
  141 |   await page.getByRole('button', { name: '+ Thêm địa chỉ mới' }).click();
  142 |   await nhanHoanThanh(page);
  143 | 
  144 |   await kiemTraThongBaoBatBuoc(page);
  145 | 
  146 |   await page.goto(TRANG_DIA_CHI);
  147 |   await expect(page.getByRole('row')).toHaveCount(soTruoc); // không được thêm dòng nào
  148 | });
  149 | 
  150 | // Chỉ nhập Họ và tên -> mong đợi thông báo bắt buộc
  151 | test('Add-DeliveryAddress-3: chỉ nhập Họ và tên', async ({ page }) => {
  152 |   const d = duLieuMoi();
  153 |   clear.push(d.hoTen);
  154 |   await vaoTrangDiaChi(page);
  155 |   await themDiaChi(page, { hoTen: d.hoTen });
  156 | 
  157 |   await kiemTraThongBaoBatBuoc(page);
  158 | 
  159 |   await page.goto(TRANG_DIA_CHI);
  160 |   await expect(dongTheo(page, d.hoTen)).toHaveCount(0);
  161 | });
  162 | 
  163 | // Đủ trường nhưng bỏ Họ và tên -> vẫn thêm được
  164 | test('Add-DeliveryAddress-4: đủ các trường, bỏ Họ và tên', async ({ page }) => {
  165 |   const d = duLieuMoi();
  166 |   clear.push(d.sdt);
  167 |   await vaoTrangDiaChi(page);
  168 |   await themDiaChi(page, { sdt: d.sdt, tinh: d.tinh, chiTiet: d.chiTiet });
  169 | 
  170 |   const dong = dongTheo(page, d.sdt);
  171 |   await expect(dong).toHaveCount(1);
  172 |   await kiemTraDong(dong, { sdt: d.sdt, tinh: d.tinh, chiTiet: d.chiTiet });
  173 | });
  174 | 
  175 | // Chỉ nhập Số điện thoại -> vẫn thêm được, chỉ hiện SĐT
  176 | test('Add-DeliveryAddress-5: chỉ nhập Số điện thoại', async ({ page }) => {
  177 |   const d = duLieuMoi();
  178 |   clear.push(d.sdt);
  179 |   await vaoTrangDiaChi(page);
  180 |   await themDiaChi(page, { sdt: d.sdt });
  181 | 
  182 |   const dong = dongTheo(page, d.sdt);
  183 |   await expect(dong).toHaveCount(1);
  184 |   await kiemTraDong(dong, { sdt: d.sdt });
  185 | });
  186 | 
  187 | // Đủ trường nhưng bỏ Số điện thoại -> thông báo bắt buộc
  188 | test('Add-DeliveryAddress-6: đủ các trường, bỏ Số điện thoại', async ({ page }) => {
  189 |   const d = duLieuMoi();
  190 |   clear.push(d.hoTen);
  191 |   await vaoTrangDiaChi(page);
  192 |   await themDiaChi(page, { hoTen: d.hoTen, tinh: d.tinh, chiTiet: d.chiTiet });
  193 | 
  194 |   await kiemTraThongBaoBatBuoc(page);
  195 | 
  196 |   await page.goto(TRANG_DIA_CHI);
  197 |   await expect(dongTheo(page, d.hoTen)).toHaveCount(0);
  198 | });
  199 | 
  200 | //  Số điện thoại sai định dạng (chạy từng trường hợp)
  201 | const sdtSaiDinhDang = [
  202 |   ['thiếu số (5 số)', '12345'],
  203 |   ['thiếu 1 số (9 số)', '037887240'],
  204 |   ['thừa số (11 số)', '03788724033'],
  205 |   ['có chữ cái', '03788abc03'],
  206 |   ['có ký tự đặc biệt', '0378@#$%03'],
  207 | ];
  208 | 
  209 | for (const [moTa, sdtSai] of sdtSaiDinhDang) {
  210 |   test(`Add-DeliveryAddress-7: SĐT sai định dạng - ${moTa}`, async ({ page }) => {
  211 |     const d = duLieuMoi();
  212 |     clear.push(d.chiTiet);
  213 |     await vaoTrangDiaChi(page);
  214 |     await themDiaChi(page, { ...d, sdt: sdtSai });
  215 | 
  216 |     // Bên dưới ô "Số điện thoại" hiện thông báo sai định dạng
> 217 |     await expect(page.getByText(THONG_BAO_SAI_DINH_DANG).first()).toBeVisible();
      |                                                                   ^ Error: expect(locator).toBeVisible() failed
  218 | 
  219 |     // Địa chỉ không được thêm
  220 |     await page.goto(TRANG_DIA_CHI);
  221 |     await expect(dongTheo(page, d.chiTiet)).toHaveCount(0);
  222 |   });
  223 | }
  224 | 
  225 | // Chỉ chọn Tỉnh/Thành -> thông báo bắt buộc
  226 | test('Add-DeliveryAddress-8: chỉ chọn Tỉnh/Thành phố', async ({ page }) => {
  227 |   await vaoTrangDiaChi(page);
  228 |   const soTruoc = await demDong(page);
  229 | 
  230 |   await themDiaChi(page, { tinh: 'TP.Hồ Chí Minh' });
  231 | 
  232 |   await kiemTraThongBaoBatBuoc(page);
  233 | 
  234 |   await page.goto(TRANG_DIA_CHI);
  235 |   await expect(page.getByRole('row')).toHaveCount(soTruoc);
  236 | });
  237 | 
  238 | // Đủ trường nhưng bỏ Tỉnh/Thành -> vẫn thêm được
  239 | test('Add-DeliveryAddress-9: đủ các trường, bỏ Tỉnh/Thành phố', async ({ page }) => {
  240 |   const d = duLieuMoi();
  241 |   clear.push(d.sdt);
  242 |   await vaoTrangDiaChi(page);
  243 |   await themDiaChi(page, { hoTen: d.hoTen, sdt: d.sdt, chiTiet: d.chiTiet });
  244 | 
  245 |   const dong = dongTheo(page, d.sdt);
  246 |   await expect(dong).toHaveCount(1);
  247 |   await kiemTraDong(dong, { hoTen: d.hoTen, sdt: d.sdt, chiTiet: d.chiTiet });
  248 | });
  249 | 
  250 | // Chỉ nhập Địa chỉ chi tiết -> thông báo bắt buộc
  251 | test('Add-DeliveryAddress-10: chỉ nhập Địa chỉ chi tiết', async ({ page }) => {
  252 |   const d = duLieuMoi();
  253 |   clear.push(d.chiTiet);
  254 |   await vaoTrangDiaChi(page);
  255 |   await themDiaChi(page, { chiTiet: d.chiTiet });
  256 | 
  257 |   await kiemTraThongBaoBatBuoc(page);
  258 | 
  259 |   await page.goto(TRANG_DIA_CHI);
  260 |   await expect(dongTheo(page, d.chiTiet)).toHaveCount(0);
  261 | });
  262 | 
  263 | // Đủ trường nhưng bỏ Địa chỉ chi tiết -> vẫn thêm được
  264 | test('Add-DeliveryAddress-11: đủ các trường, bỏ Địa chỉ chi tiết', async ({ page }) => {
  265 |   const d = duLieuMoi();
  266 |   clear.push(d.sdt);
  267 |   await vaoTrangDiaChi(page);
  268 |   await themDiaChi(page, { hoTen: d.hoTen, sdt: d.sdt, tinh: d.tinh });
  269 | 
  270 |   const dong = dongTheo(page, d.sdt);
  271 |   await expect(dong).toHaveCount(1);
  272 |   await kiemTraDong(dong, { hoTen: d.hoTen, sdt: d.sdt, tinh: d.tinh });
  273 | });
  274 | 
  275 | // Nhập đủ rồi nhấn "Trở lại" -> không thêm
  276 | test('Add-DeliveryAddress-12: nhập đủ rồi nhấn Trở lại', async ({ page }) => {
  277 |   const d = duLieuMoi();
  278 |   clear.push(d.sdt);
  279 |   await vaoTrangDiaChi(page);
  280 | 
  281 |   await page.getByRole('button', { name: '+ Thêm địa chỉ mới' }).click();
  282 |   await dienForm(page, d);
  283 | 
  284 |   // "Trở lại" có thể là button hoặc link, nên cho phép cả hai
  285 |   await page
  286 |     .getByRole('button', { name: 'Trở lại' })
  287 |     .or(page.getByRole('link', { name: 'Trở lại' }))
  288 |     .click();
  289 | 
  290 |   await page.goto(TRANG_DIA_CHI);
  291 |   await expect(dongTheo(page, d.sdt)).toHaveCount(0);
  292 | });
  293 | 
  294 | // Cập nhật tất cả các trường
  295 | test('Update-DeliveryAddress-1: cập nhật tất cả các trường', async ({ page }) => {
  296 |   const goc = await taoSanDiaChi(page);
  297 |   const moi = { ...duLieuMoi(), tinh: 'Quảng Trị' };
  298 |   clear.push(moi.sdt);
  299 | 
  300 |   await moFormCapNhat(page, goc.sdt);
  301 |   await dienForm(page, moi);
  302 |   await nhanHoanThanh(page);
  303 | 
  304 |   const dongMoi = dongTheo(page, moi.sdt);
  305 |   await expect(dongMoi).toHaveCount(1);
  306 |   await kiemTraDong(dongMoi, moi);
  307 |   await expect(dongTheo(page, goc.sdt)).toHaveCount(0); // dữ liệu cũ không còn
  308 | });
  309 | 
  310 | //Không đổi gì -> dữ liệu giữ nguyên
  311 | test('Update-DeliveryAddress-2: không thay đổi nội dung nào', async ({ page }) => {
  312 |   const goc = await taoSanDiaChi(page);
  313 |   const soTruoc = await demDong(page);
  314 | 
  315 |   await moFormCapNhat(page, goc.sdt);
  316 |   await nhanHoanThanh(page);
  317 | 
```