# Instructions

- Following Playwright test failed.
- Explain why, be concise, respect Playwright best practices.
- Provide a snippet of code with the fix, if possible.

# Test info

- Name: Group06_23130309_PhanVanThi\cn1_DeliveryAddressManagement.spec.ts >> Add-DeliveryAddress-6: đủ các trường, bỏ Số điện thoại
- Location: tests\Group06_23130309_PhanVanThi\cn1_DeliveryAddressManagement.spec.ts:211:5

# Error details

```
Error: expect(locator).toBeVisible() failed

Locator: getByText(/bắt buộc|vui lòng nhập/i).first()
Expected: visible
Timeout: 10000ms
Error: element(s) not found

Call log:
  - Expect "toBeVisible" getByText(/bắt buộc|vui lòng nhập/i).first() with timeout 10000ms
  - waiting for getByText(/bắt buộc|vui lòng nhập/i).first()

```

```yaml
- list:
  - listitem:
    - strong: Phụ Kiện Công Nghệ - Trụ Sở Chính
  - listitem:
    - text: "Kết nối với chúng tôi:"
    - link:
      - /url: https://facebook.com/phukiencongnghe
    - link:
      - /url: https://instagram.com/phukiencongnghe
- link "Hello, USER":
  - /url: /pkcn/personal_info
  - paragraph: Hello, USER
- link:
  - /url: /pkcn/
  - img
- searchbox "Tìm kiếm sản phẩm..."
- button
- link "Sản phẩm yêu thích":
  - /url: /pkcn/wishlist
  - text: Yêu thích
- link "Giỏ hàng":
  - /url: /pkcn/view-cart
  - text: "0"
- list:
  - listitem:
    - link "TRANG CHỦ":
      - /url: /pkcn/
  - listitem:
    - link "GIỚI THIỆU":
      - /url: /pkcn/view-introduce
  - listitem:
    - link "DANH MỤC SẢN PHẨM":
      - /url: /pkcn/product-category?id=
  - listitem:
    - link "TIN TỨC":
      - /url: /pkcn/news
  - listitem:
    - link "LIÊN HỆ VỚI CHÚNG TÔI":
      - /url: /pkcn/view-contact-shop
  - listitem:
    - link "KHO VOUCHER":
      - /url: /pkcn/voucher-store
- main:
  - img
  - strong: USER
  - list:
    - listitem:
      - link "Tài khoản":
        - /url: /pkcn/personal_info
    - listitem:
      - link "Lịch sử đơn hàng":
        - /url: /pkcn/order-history
    - listitem:
      - link "Địa chỉ":
        - /url: /pkcn/address-user
    - listitem:
      - link "Quản lý khóa số":
        - /url: /pkcn/user-key
    - listitem:
      - link "Đăng xuất":
        - /url: /pkcn/logout
  - heading "Địa chỉ đã lưu" [level=3]
  - button "+ Thêm địa chỉ mới"
  - separator
  - paragraph: Địa chỉ
  - table:
    - rowgroup:
      - row "Ten | (+84) 0353334530 măng đen , Đắk Lắk Mặc định Cập nhật Xóa":
        - cell "Ten | (+84) 0353334530 măng đen , Đắk Lắk Mặc định":
          - paragraph: Ten
          - text: "| (+84)"
          - paragraph: "0353334530"
          - text: măng đen
          - paragraph
          - text: ","
          - paragraph: Đắk Lắk
          - text: Mặc định
        - cell "Cập nhật Xóa":
          - button "Cập nhật"
          - button "Xóa":
            - link "Xóa":
              - /url: /pkcn/delete-address?id=24
      - row "| (+84) , Cập nhật Xóa Thiết lập mặc định":
        - cell "| (+84) ,":
          - paragraph
          - text: "| (+84)"
          - paragraph
          - paragraph
          - text: ","
          - paragraph
        - cell "Cập nhật Xóa Thiết lập mặc định":
          - button "Cập nhật"
          - button "Xóa":
            - link "Xóa":
              - /url: /pkcn/delete-address?id=26
          - button "Thiết lập mặc định":
            - link "Thiết lập mặc định":
              - /url: /pkcn/set-address-default?id=26
      - row "| (+84) , Cập nhật Xóa Thiết lập mặc định":
        - cell "| (+84) ,":
          - paragraph
          - text: "| (+84)"
          - paragraph
          - paragraph
          - text: ","
          - paragraph
        - cell "Cập nhật Xóa Thiết lập mặc định":
          - button "Cập nhật"
          - button "Xóa":
            - link "Xóa":
              - /url: /pkcn/delete-address?id=48
          - button "Thiết lập mặc định":
            - link "Thiết lập mặc định":
              - /url: /pkcn/set-address-default?id=48
      - row "Thi mx06szvt99 | (+84) KTX khu B mx06szvt742 , TP.Hồ Chí Minh Cập nhật Xóa Thiết lập mặc định":
        - cell "Thi mx06szvt99 | (+84) KTX khu B mx06szvt742 , TP.Hồ Chí Minh":
          - paragraph: Thi mx06szvt99
          - text: "| (+84)"
          - paragraph
          - text: KTX khu B mx06szvt742
          - paragraph
          - text: ","
          - paragraph: TP.Hồ Chí Minh
        - cell "Cập nhật Xóa Thiết lập mặc định":
          - button "Cập nhật"
          - button "Xóa":
            - link "Xóa":
              - /url: /pkcn/delete-address?id=52
          - button "Thiết lập mặc định":
            - link "Thiết lập mặc định":
              - /url: /pkcn/set-address-default?id=52
- list:
  - listitem: "Gọi: 0793189034"
  - listitem: "Hotline: 0232323889"
  - listitem: "Địa chỉ: Đại Học Nông Lâm, TP.HCM"
  - listitem: "Email: pkcn.sp@gmail.com"
- list:
  - listitem:
    - link "Phương thức thanh toán":
      - /url: /pkcn/view-payment-method
  - listitem:
    - link "Phương thức giao hàng":
      - /url: /pkcn/view-shipping-method
  - listitem:
    - link "Chính sách bảo hành":
      - /url: /pkcn/view-warranty-policy
  - listitem:
    - link "Chính sách bảo mật":
      - /url: /pkcn/view-privacy-policy
  - listitem:
    - link "Điều khoản dịch vụ":
      - /url: /pkcn/view-term-service
- list:
  - listitem:
    - link "Facebook":
      - /url: https://facebook.com/phukiencongnghe
  - listitem:
    - link "Instagram":
      - /url: https://instagram.com/phukiencongnghe
- paragraph: Copyright © 2025 Phụ Kiện Công Nghệ
```

# Test source

```ts
  13  | }
  14  | 
  15  | function appUrl(path: string): string {
  16  |   const base = new URL(BASE_URL);
  17  |   base.pathname = `${base.pathname.replace(/\/+$/, '')}/`;
  18  |   return new URL(path.replace(/^\/+/, ''), base).toString();
  19  | }
  20  | 
  21  | const TRANG_DIA_CHI = appUrl('address-user');
  22  | 
  23  | // Thông báo
  24  | const THONG_BAO_BAT_BUOC = /bắt buộc|vui lòng nhập/i;
  25  | const THONG_BAO_SAI_DINH_DANG = /sai định dạng|không đúng định dạng|không hợp lệ/i;
  26  | 
  27  | interface DiaChi {
  28  |   hoTen?: string;
  29  |   sdt?: string;
  30  |   tinh?: string;
  31  |   chiTiet?: string;
  32  | }
  33  | type DiaChiDayDu = Required<DiaChi>;
  34  | 
  35  | // Các test dùng chung 1 tài khoản và đếm dòng trong bảng nên phải chạy lần lượt (không song song) để không lẫn dữ liệu của nhau.
  36  | test.describe.configure({ mode: 'default' });
  37  | 
  38  | // clear sau mỗi test
  39  | const clear: string[] = [];
  40  | 
  41  | // Tạo chuỗi duy nhất để biết chính xác dòng nào là của test này
  42  | function taoChuoi(tienTo: string): string {
  43  |   return `${tienTo} ${Date.now().toString(36)}${Math.floor(Math.random() * 1000)}`;
  44  | }
  45  | 
  46  | // Số điện thoại hợp lệ ngẫu nhiên: 0 + 9 chữ số (10 số)
  47  | function taoSdt(): string {
  48  |   return '09' + String(Math.floor(Math.random() * 1e8)).padStart(8, '0');
  49  | }
  50  | 
  51  | // Bộ dữ liệu địa chỉ đầy đủ, không trùng với test khác
  52  | function duLieuMoi(): DiaChiDayDu {
  53  |   return {
  54  |     hoTen: taoChuoi('Thi'),
  55  |     sdt: taoSdt(),
  56  |     tinh: 'TP.Hồ Chí Minh',
  57  |     chiTiet: taoChuoi('KTX khu B'),
  58  |   };
  59  | }
  60  | 
  61  | // Tìm dòng (<tr>) trong bảng có chứa chuỗi key
  62  | const dongTheo = (page: Page, key: string): Locator =>
  63  |   page.getByRole('row').filter({ hasText: key });
  64  | 
  65  | async function vaoTrangDiaChi(page: Page): Promise<void> {
  66  |   await page.getByRole('link', { name: 'Hello, USER' }).click();
  67  |   await page.getByRole('link', { name: 'Địa chỉ' }).click();
  68  |   await expect(page.getByRole('button', { name: '+ Thêm địa chỉ mới' })).toBeVisible();
  69  | }
  70  | 
  71  | // Điền form, trường nào không truyền vào (undefined) thì bỏ qua
  72  | async function dienForm(page: Page, { hoTen, sdt, tinh, chiTiet }: DiaChi): Promise<void> {
  73  |   if (hoTen !== undefined) await page.getByRole('textbox', { name: 'Họ và tên' }).fill(hoTen);
  74  |   if (sdt !== undefined) await page.getByRole('textbox', { name: 'Số điện thoại' }).fill(sdt);
  75  |   if (tinh !== undefined) await page.getByRole('combobox').selectOption(tinh);
  76  |   if (chiTiet !== undefined) await page.getByRole('textbox', { name: 'Địa chỉ chi tiết' }).fill(chiTiet);
  77  | }
  78  | 
  79  | const nhanHoanThanh = (page: Page): Promise<void> =>
  80  |   page.getByRole('button', { name: 'Hoàn thành' }).click();
  81  | 
  82  | // Mở form thêm, điền, bấm Hoàn thành
  83  | async function themDiaChi(page: Page, duLieu: DiaChi): Promise<void> {
  84  |   await page.getByRole('button', { name: '+ Thêm địa chỉ mới' }).click();
  85  |   await dienForm(page, duLieu);
  86  |   await nhanHoanThanh(page);
  87  | }
  88  | 
  89  | // Pre-condition của Update/Delete: "Đã thêm địa chỉ giao hàng thành công"
  90  | // Mỗi test tự tạo dữ liệu của riêng mình nên không phụ thuộc test khác.
  91  | async function taoSanDiaChi(page: Page): Promise<DiaChiDayDu> {
  92  |   const goc = duLieuMoi();
  93  |   clear.push(goc.sdt);
  94  |   await vaoTrangDiaChi(page);
  95  |   await themDiaChi(page, goc);
  96  |   await expect(dongTheo(page, goc.sdt)).toHaveCount(1);
  97  |   return goc;
  98  | }
  99  | 
  100 | // Bấm "Cập nhật" ở đúng dòng có chứa key
  101 | const moFormCapNhat = (page: Page, key: string): Promise<void> =>
  102 |   dongTheo(page, key).getByRole('button', { name: 'Cập nhật' }).click();
  103 | 
  104 | // Kiểm tra 1 dòng chứa đủ các trường (trường nào undefined thì bỏ qua)
  105 | async function kiemTraDong(dong: Locator, { hoTen, sdt, tinh, chiTiet }: DiaChi): Promise<void> {
  106 |   for (const giaTri of [hoTen, sdt, tinh, chiTiet]) {
  107 |     if (giaTri !== undefined) await expect(dong).toContainText(giaTri);
  108 |   }
  109 | }
  110 | 
  111 | // Thông báo "cần nhập các trường bắt buộc" phải hiện
  112 | async function kiemTraThongBaoBatBuoc(page: Page): Promise<void> {
> 113 |   await expect(page.getByText(THONG_BAO_BAT_BUOC).first()).toBeVisible();
      |                                                            ^ Error: expect(locator).toBeVisible() failed
  114 | }
  115 | 
  116 | // Số dòng hiện tại trong bảng
  117 | async function demDong(page: Page): Promise<number> {
  118 |   await page.waitForLoadState('networkidle');
  119 |   return page.getByRole('row').count();
  120 | }
  121 | 
  122 | test.beforeEach(async ({ page }) => {
  123 |   clear.length = 0;
  124 |   await page.goto(appUrl(''));
  125 |   await page.getByRole('link', { name: 'Đăng nhập' }).click();
  126 |   await page.getByRole('textbox', { name: 'Tên đăng nhập hoặc email' }).fill(USER_EMAIL);
  127 |   await page.getByRole('textbox', { name: 'Mật khẩu' }).fill(USER_PASSWORD);
  128 |   await page.getByRole('button', { name: 'Đăng Nhập' }).click();
  129 |   await expect(page.getByRole('link', { name: 'Hello, USER' })).toBeVisible();
  130 | });
  131 | 
  132 | // Dọn dữ liệu test (kể cả khi test FAILED) để lần chạy sau không bị trùng
  133 | test.afterEach(async ({ page }) => {
  134 |   page.on('dialog', (d) => d.accept());
  135 |   await page.goto(TRANG_DIA_CHI);
  136 |   for (const key of clear) {
  137 |     const rows = dongTheo(page, key);
  138 |     for (let i = 0; i < 5; i++) {
  139 |       const n = await rows.count();
  140 |       if (n === 0) break;
  141 |       await rows.first().getByRole('link', { name: 'Xóa' }).click();
  142 |       await expect(rows).toHaveCount(n - 1);
  143 |     }
  144 |   }
  145 | });
  146 | 
  147 | // Thêm với nội dung đầy đủ
  148 | test('Add-DeliveryAddress-1: thêm với đầy đủ các trường', async ({ page }) => {
  149 |   const d = duLieuMoi();
  150 |   clear.push(d.sdt);
  151 |   await vaoTrangDiaChi(page);
  152 |   await themDiaChi(page, d);
  153 | 
  154 |   const dong = dongTheo(page, d.sdt);
  155 |   await expect(dong).toHaveCount(1);
  156 |   await kiemTraDong(dong, d);
  157 | });
  158 | 
  159 | // Để trống tất cả -> mong đợi thông báo bắt buộc
  160 | test('Add-DeliveryAddress-2: để trống tất cả các trường', async ({ page }) => {
  161 |   await vaoTrangDiaChi(page);
  162 |   const soTruoc = await demDong(page);
  163 | 
  164 |   await page.getByRole('button', { name: '+ Thêm địa chỉ mới' }).click();
  165 |   await nhanHoanThanh(page);
  166 | 
  167 |   await kiemTraThongBaoBatBuoc(page);
  168 | 
  169 |   await page.goto(TRANG_DIA_CHI);
  170 |   await expect(page.getByRole('row')).toHaveCount(soTruoc); // không được thêm dòng nào
  171 | });
  172 | 
  173 | // Chỉ nhập Họ và tên -> mong đợi thông báo bắt buộc
  174 | test('Add-DeliveryAddress-3: chỉ nhập Họ và tên', async ({ page }) => {
  175 |   const d = duLieuMoi();
  176 |   clear.push(d.hoTen);
  177 |   await vaoTrangDiaChi(page);
  178 |   await themDiaChi(page, { hoTen: d.hoTen });
  179 | 
  180 |   await kiemTraThongBaoBatBuoc(page);
  181 | 
  182 |   await page.goto(TRANG_DIA_CHI);
  183 |   await expect(dongTheo(page, d.hoTen)).toHaveCount(0);
  184 | });
  185 | 
  186 | // Đủ trường nhưng bỏ Họ và tên -> vẫn thêm được
  187 | test('Add-DeliveryAddress-4: đủ các trường, bỏ Họ và tên', async ({ page }) => {
  188 |   const d = duLieuMoi();
  189 |   clear.push(d.sdt);
  190 |   await vaoTrangDiaChi(page);
  191 |   await themDiaChi(page, { sdt: d.sdt, tinh: d.tinh, chiTiet: d.chiTiet });
  192 | 
  193 |   const dong = dongTheo(page, d.sdt);
  194 |   await expect(dong).toHaveCount(1);
  195 |   await kiemTraDong(dong, { sdt: d.sdt, tinh: d.tinh, chiTiet: d.chiTiet });
  196 | });
  197 | 
  198 | // Chỉ nhập Số điện thoại -> vẫn thêm được, chỉ hiện SĐT
  199 | test('Add-DeliveryAddress-5: chỉ nhập Số điện thoại', async ({ page }) => {
  200 |   const d = duLieuMoi();
  201 |   clear.push(d.sdt);
  202 |   await vaoTrangDiaChi(page);
  203 |   await themDiaChi(page, { sdt: d.sdt });
  204 | 
  205 |   const dong = dongTheo(page, d.sdt);
  206 |   await expect(dong).toHaveCount(1);
  207 |   await kiemTraDong(dong, { sdt: d.sdt });
  208 | });
  209 | 
  210 | // Đủ trường nhưng bỏ Số điện thoại -> thông báo bắt buộc
  211 | test('Add-DeliveryAddress-6: đủ các trường, bỏ Số điện thoại', async ({ page }) => {
  212 |   const d = duLieuMoi();
  213 |   clear.push(d.hoTen);
```