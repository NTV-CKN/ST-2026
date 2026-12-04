# Instructions

- Following Playwright test failed.
- Explain why, be concise, respect Playwright best practices.
- Provide a snippet of code with the fix, if possible.

# Test info

- Name: asm7.spec.js >> Add-DeliveryAddress-6: đủ các trường, bỏ Số điện thoại
- Location: tests\asm7.spec.js:188:5

# Error details

```
Error: expect(locator).toBeVisible() failed

Locator: getByText(/bắt buộc|vui lòng nhập/i).first()
Expected: visible
Timeout: 5000ms
Error: element(s) not found

Call log:
  - Expect "toBeVisible" getByText(/bắt buộc|vui lòng nhập/i).first() with timeout 5000ms
  - waiting for getByText(/bắt buộc|vui lòng nhập/i).first()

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
      - row "Thi mvuqgd3q139 | (+84) KTX khu B mvuqgd3q612 , TP.Hồ Chí Minh Mặc định Cập nhật Xóa":
        - cell "Thi mvuqgd3q139 | (+84) KTX khu B mvuqgd3q612 , TP.Hồ Chí Minh Mặc định":
          - paragraph: Thi mvuqgd3q139
          - text: "| (+84)"
          - paragraph
          - text: KTX khu B mvuqgd3q612
          - paragraph
          - text: ","
          - paragraph: TP.Hồ Chí Minh
          - text: Mặc định
        - cell "Cập nhật Xóa":
          - button "Cập nhật"
          - button "Xóa":
            - link "Xóa":
              - /url: /delete-address?id=106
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
  1   | import { test, expect } from '@playwright/test';
  2   | 
  3   | const BASE = 'http://localhost:8080';
  4   | const TRANG_DIA_CHI = `${BASE}/address-user`;
  5   | 
  6   | // Thông báo mong đợi 
  7   | const THONG_BAO_BAT_BUOC = /bắt buộc|vui lòng nhập/i;
  8   | const THONG_BAO_SAI_DINH_DANG = /sai định dạng|không đúng định dạng|không hợp lệ/i;
  9   | 
  10  | // Các test dùng chung 1 tài khoản và đếm dòng trong bảng nên phải chạy lần lượt (không song song) để không lẫn dữ liệu của nhau.
  11  | test.describe.configure({ mode: 'default' });
  12  | 
  13  | // clear sau mỗi test
  14  | const clear = [];
  15  | 
  16  | // Tạo chuỗi duy nhất để biết chính xác dòng nào là của test này
  17  | function taoChuoi(tienTo) {
  18  |   return `${tienTo} ${Date.now().toString(36)}${Math.floor(Math.random() * 1000)}`;
  19  | }
  20  | 
  21  | // Số điện thoại hợp lệ ngẫu nhiên: 0 + 9 chữ số (10 số)
  22  | function taoSdt() {
  23  |   return '09' + String(Math.floor(Math.random() * 1e8)).padStart(8, '0');
  24  | }
  25  | 
  26  | // Bộ dữ liệu địa chỉ đầy đủ, không trùng với test khác
  27  | function duLieuMoi() {
  28  |   return {
  29  |     hoTen: taoChuoi('Thi'),
  30  |     sdt: taoSdt(),
  31  |     tinh: 'TP.Hồ Chí Minh',
  32  |     chiTiet: taoChuoi('KTX khu B'),
  33  |   };
  34  | }
  35  | 
  36  | // Tìm dòng (<tr>) trong bảng có chứa chuỗi key
  37  | const dongTheo = (page, key) => page.getByRole('row').filter({ hasText: key });
  38  | 
  39  | async function vaoTrangDiaChi(page) {
  40  |   await page.getByRole('link', { name: 'Hello, USER' }).click();
  41  |   await page.getByRole('link', { name: 'Địa chỉ' }).click();
  42  |   await expect(page.getByRole('button', { name: '+ Thêm địa chỉ mới' })).toBeVisible();
  43  | }
  44  | 
  45  | // Điền form, trường nào không truyền vào (undefined) thì bỏ qua
  46  | async function dienForm(page, { hoTen, sdt, tinh, chiTiet }) {
  47  |   if (hoTen !== undefined) await page.getByRole('textbox', { name: 'Họ và tên' }).fill(hoTen);
  48  |   if (sdt !== undefined) await page.getByRole('textbox', { name: 'Số điện thoại' }).fill(sdt);
  49  |   if (tinh !== undefined) await page.getByRole('combobox').selectOption(tinh);
  50  |   if (chiTiet !== undefined) await page.getByRole('textbox', { name: 'Địa chỉ chi tiết' }).fill(chiTiet);
  51  | }
  52  | 
  53  | const nhanHoanThanh = (page) => page.getByRole('button', { name: 'Hoàn thành' }).click();
  54  | 
  55  | // Mở form thêm, điền, bấm Hoàn thành
  56  | async function themDiaChi(page, duLieu) {
  57  |   await page.getByRole('button', { name: '+ Thêm địa chỉ mới' }).click();
  58  |   await dienForm(page, duLieu);
  59  |   await nhanHoanThanh(page);
  60  | }
  61  | 
  62  | // Pre-condition của Update/Delete: "Đã thêm địa chỉ giao hàng thành công"
  63  | // Mỗi test tự tạo dữ liệu của riêng mình nên không phụ thuộc test khác.
  64  | async function taoSanDiaChi(page) {
  65  |   const goc = duLieuMoi();
  66  |   clear.push(goc.sdt);
  67  |   await vaoTrangDiaChi(page);
  68  |   await themDiaChi(page, goc);
  69  |   await expect(dongTheo(page, goc.sdt)).toHaveCount(1);
  70  |   return goc;
  71  | }
  72  | 
  73  | // Bấm "Cập nhật" ở đúng dòng có chứa key
  74  | const moFormCapNhat = (page, key) =>
  75  |   dongTheo(page, key).getByRole('button', { name: 'Cập nhật' }).click();
  76  | 
  77  | // Kiểm tra 1 dòng chứa đủ các trường (trường nào undefined thì bỏ qua)
  78  | async function kiemTraDong(dong, { hoTen, sdt, tinh, chiTiet }) {
  79  |   for (const giaTri of [hoTen, sdt, tinh, chiTiet]) {
  80  |     if (giaTri !== undefined) await expect(dong).toContainText(giaTri);
  81  |   }
  82  | }
  83  | 
  84  | // Thông báo "cần nhập các trường bắt buộc" phải hiện
  85  | async function kiemTraThongBaoBatBuoc(page) {
> 86  |   await expect(page.getByText(THONG_BAO_BAT_BUOC).first()).toBeVisible();
      |                                                            ^ Error: expect(locator).toBeVisible() failed
  87  | }
  88  | 
  89  | // Số dòng hiện tại trong bảng
  90  | async function demDong(page) {
  91  |   const rows = page.getByRole('row');
  92  |   await expect(rows.first()).toBeVisible();
  93  |   return rows.count();
  94  | }
  95  | 
  96  | 
  97  | 
  98  | test.beforeEach(async ({ page }) => {
  99  |   clear.length = 0;
  100 |   await page.goto(`${BASE}/`);
  101 |   await page.getByRole('link', { name: 'Đăng nhập' }).click();
  102 |   await page.getByRole('textbox', { name: 'Tên đăng nhập hoặc email' }).fill('user@gmail.com');
  103 |   await page.getByRole('textbox', { name: 'Mật khẩu' }).fill(process.env.TEST_PASSWORD ?? 'vudeptrai2k5');
  104 |   await page.getByRole('button', { name: 'Đăng Nhập' }).click();
  105 |   await expect(page.getByRole('link', { name: 'Hello, USER' })).toBeVisible();
  106 | });
  107 | 
  108 | // Dọn dữ liệu test (kể cả khi test FAILED) để lần chạy sau không bị trùng
  109 | test.afterEach(async ({ page }) => {
  110 |   page.on('dialog', (d) => d.accept());
  111 |   await page.goto(TRANG_DIA_CHI);
  112 |   for (const key of clear) {
  113 |     const rows = dongTheo(page, key);
  114 |     for (let i = 0; i < 5; i++) {
  115 |       const n = await rows.count();
  116 |       if (n === 0) break;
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
```