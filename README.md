# Kiểm thử tự động website Phụ kiện công nghệ — Group 06

## Tổng quan dự án

Đây là repository phục vụ kiểm thử tự động website bán phụ kiện công nghệ. Nhóm sử dụng Playwright để tổ chức và thực thi các test script theo chức năng, kiểm tra các luồng phía người dùng và quản trị, đồng thời lưu báo cáo và bằng chứng kiểm thử.

Thư mục `Playwright/` là dự án dùng để chạy và cập nhật test script. Thư mục `test-scripts/` lưu các script đã ổn định, được sắp xếp theo thành viên và chức năng.

## Website được kiểm thử

Website mục tiêu là ứng dụng **Phụ kiện công nghệ**. Mã nguồn ứng dụng được cung cấp tại [repository phu_kien_cong_nghe](https://github.com/23130390nguyentruongvu/phu_kien_cong_nghe); website cần được chạy trên máy cục bộ trước khi thực thi các bài kiểm thử. Địa chỉ website được cấu hình bằng biến `BASE_URL` trong `Playwright/.env`.

## Tài liệu và liên kết dự án

| Tài liệu | Liên kết |
|---|---|
| GitHub Repository | [NTV-CKN/ST-2026](https://github.com/NTV-CKN/ST-2026) |
| Google Sheets — Function Analysis, Test Scenarios và Test Cases | https://docs.google.com/spreadsheets/d/1asN5gPe-CZio1kLf8N7VyRRrNl6zAEO7igiMU2418Ik/edit?usp=sharing |
| Google Sheets — Task Assignment & Progress | https://docs.google.com/spreadsheets/d/1XT97l-DQHPB918dteabhmXci5zc8rulamJVl8bBZ1VU/edit?usp=sharing |
| Google Sheets — Defect List | https://docs.google.com/spreadsheets/d/1pu4eO4PcPpt1HC0Wu5sDI-Gl6mfVx4teKOq78CVnZ-k/edit?usp=sharing |
| Google Slides — Final Presentation | https://docs.google.com/presentation/d/1SBlWPl65Rj5cqYuC17EFqp7ngjN-8TV-SZOwOSTB264/edit?usp=sharing |
| Google Drive — Test Reports, Screenshots, Logs và Evidence | https://drive.google.com/drive/folders/13hsNK4rWgg2ovWd4y-uA70Al3RGL3pNZ?usp=sharing |
| Website được chọn để kiểm thử | http://localhost:8080/pkcn/

## Thành viên

| Mã sinh viên | Thành viên | GitHub Username | Phạm vi kiểm thử |
|---|---|---|---|
| 23130081 | Trần Quang Duy | Tran-qandy1710 | Khóa người dùng, thanh toán, xác nhận đơn hàng |
| 23130309 | Phan Văn Thi | thiphan2301 | Địa chỉ giao hàng, tìm kiếm nâng cao, tài khoản ngân hàng |
| 23130333 | Nguyễn Trọng Tín | NTT-CKN1 | Quản lý người dùng, xác thực, quản lý cửa hàng |
| 23130335 | Đỗ Quang Toàn | Tent23 | Quản lý đơn hàng, giỏ hàng, voucher |
| 23130390 | Nguyễn Trường Vũ | NTV-CKN | Quản lý sản phẩm, bài viết, wishlist |

Theo quy ước của nhóm, `dev` là nhánh chính; mỗi thành viên làm việc trên nhánh riêng theo định dạng `<MaSV>-<HoTen>`, ví dụ `23130390-NguyenTruongVu`.

## Công nghệ và công cụ

- Node.js và npm để cài đặt các gói và chạy dự án kiểm thử.
- Playwright Test (`@playwright/test`) và TypeScript để viết, quản lý và thực thi test script.
- Google Chrome làm trình duyệt chạy test theo cấu hình hiện tại.
- WAMP để chạy website cục bộ; Navicat để kết nối và nạp dữ liệu MySQL.
- MySQL và các file SQL, dữ liệu/ảnh kiểm thử phục vụ quá trình chuẩn bị môi trường.

## Cấu trúc thư mục

```text
ST-2026/
├── Playwright/                  # Dự án chạy và cập nhật test script
│   ├── tests/                   # Spec Playwright theo từng thành viên
│   ├── assets/                  # Ảnh và dữ liệu hỗ trợ test
│   ├── phu_kien_cong_nghe/      # Mã nguồn website trong workspace
│   ├── playwright.config.ts     # Cấu hình Playwright
│   ├── .env.example             # Mẫu biến môi trường
│   ├── test-results/            # Kết quả chạy test
│   └── playwright-report/       # HTML report do Playwright tạo
├── reports/
│   ├── run-suite/               # Report và dữ liệu report của lần chạy suite
│   └── Group06_<MSSV>_<HoTen>/  # Report cá nhân theo thành viên
├── screenshots/
│   ├── run-all-test-case/       # Ảnh/video minh chứng chạy toàn bộ test case
│   ├── terminal-run-all-test-case/ # Ảnh quá trình chạy suite trên terminal
│   └── Group06_<MSSV>_<HoTen>/  # Minh chứng cá nhân, gồm defect và chạy script
├── test-data/                   # SQL khởi tạo và dữ liệu kiểm thử
├── test-scripts/
│   └── Group06_<MSSV>_<HoTen>/  # Script ổn định, chia theo chức năng/thành viên
├── group06.txt                  # Danh sách liên kết và thông tin dự án
└── README.md                   # Hướng dẫn cấu hình và sử dụng
```

`Playwright/tests/` là nơi chỉnh sửa và chạy các spec hiện hành. `test-scripts/` giữ các script đã ổn định để lưu trữ/bàn giao theo chức năng. Kết quả Playwright phát sinh trong `Playwright/test-results/` và `Playwright/playwright-report/`; các thư mục ở cấp repository dùng để tập hợp report và ảnh/video minh chứng theo quy ước của nhóm.

## Cài đặt và cấu hình

### 1. Lấy mã nguồn

Clone repository kiểm thử:

```powershell
git clone https://github.com/NTV-CKN/ST-2026.git
cd .\ST-2026
```

Lấy mã nguồn website từ [repository phu_kien_cong_nghe](https://github.com/23130390nguyentruongvu/phu_kien_cong_nghe/tree/ST_2026) và đặt/chạy theo hướng dẫn của dự án ứng dụng. Repository kiểm thử hiện cũng có thư mục `Playwright/phu_kien_cong_nghe/`; nếu dùng bản này, kiểm tra trước khi cập nhật để tránh ghi đè thay đổi cục bộ.

### 2. Chuẩn bị website và cơ sở dữ liệu

1. Cài đặt và khởi động WAMP để chạy website trên máy cục bộ.
2. Bổ sung các file cấu hình Firebase và email mà ứng dụng yêu cầu. Dùng cấu hình riêng của môi trường cục bộ và không đưa thông tin bí mật lên Git.
3. Mở Navicat, kết nối MySQL và import file `test-data/pkcn_sau_gop.sql` để khởi tạo dữ liệu kiểm thử.
4. Ghi lại URL local của website cùng thông tin kết nối cơ sở dữ liệu để cấu hình Playwright.

Các bước trên cần được hoàn tất trước khi chạy test; website, tài khoản và dữ liệu phải phù hợp với môi trường được phép kiểm thử.

### 3. Cài đặt Playwright và khai báo môi trường

Mở PowerShell tại thư mục dự án Playwright:

```powershell
cd .\Playwright
npm ci
```

Tạo file `.env` từ mẫu nếu chưa có:

```powershell
if (-not (Test-Path .env)) { Copy-Item .env.example .env }
```

Điền các giá trị phù hợp vào `Playwright/.env`, tối thiểu là:

```dotenv
BASE_URL=http://localhost/your-site
```

Các test cần đăng nhập hoặc truy cập cơ sở dữ liệu có thể cần thêm tài khoản tương ứng và các biến `DB_HOST`, `DB_PORT`, `DB_USER`, `DB_PASSWORD`, `DB_NAME`. Tham khảo danh sách biến trong `.env.example`; chỉ điền giá trị phù hợp với môi trường kiểm thử. Không commit file `.env`, mật khẩu hoặc thông tin kết nối thật.

Playwright hiện được cấu hình để chạy tuần tự trên Chrome đã cài đặt trên máy. Nếu môi trường của bạn chưa có Chrome, hãy cài trình duyệt này trước khi chạy test.

## Chạy test script

Chạy các lệnh từ thư mục `Playwright/`. Thay đường dẫn thành viên hoặc tên file bằng spec cần chạy.

### Chạy script của một thành viên

```powershell
npx playwright test tests/Group06_23130081_TranQuangDuy
npx playwright test tests/Group06_23130309_PhanVanThi
npx playwright test tests/Group06_23130333_NguyenTrongTin
npx playwright test tests/Group06_23130335_DoQuangToan
npx playwright test tests/Group06_23130390_NguyenTruongVu
```

### Chạy riêng một file spec

```powershell
npx playwright test tests/Group06_23130333_NguyenTrongTin/auth-flow.spec.ts
```

Đổi đường dẫn trên thành file spec thực tế cần chạy. Để xem danh sách test được phát hiện:

```powershell
npx playwright test --list
```

## Chạy toàn bộ Test Suite

Từ thư mục `Playwright/`, chạy:

```powershell
npx playwright test
```

Cấu hình hiện tại chạy lần lượt (`workers: 1`, `fullyParallel: false`) để hạn chế xung đột dữ liệu. Test có thể thao tác dữ liệu; chỉ chạy trên website và cơ sở dữ liệu kiểm thử đã chuẩn bị.

## Xem Test Reports và Screenshots

- Báo cáo HTML do Playwright tạo nằm trong `Playwright/playwright-report/`. Mở báo cáo bằng lệnh từ thư mục `Playwright/`:

  ```powershell
  npx playwright show-report playwright-report
  ```

- Kết quả từng lần chạy được lưu trong `Playwright/test-results/`.
- Bản report suite và dữ liệu đi kèm được tập hợp trong `reports/run-suite/`; report cá nhân nằm trong thư mục `reports/Group06_<MSSV>_<HoTen>/`.
- Ảnh/video chạy suite được lưu trong `screenshots/run-all-test-case/`; ảnh chụp quá trình chạy trên terminal nằm trong `screenshots/terminal-run-all-test-case/`.
- Minh chứng cá nhân được lưu trong `screenshots/Group06_<MSSV>_<HoTen>/`, gồm các thư mục như `evidence-defect/` và `run-test-script/`.
- Playwright được cấu hình chụp ảnh khi test thất bại và lưu video khi thất bại trong thư mục kết quả chạy. Có thể bổ sung hoặc sắp xếp các minh chứng này vào thư mục cấp repository tương ứng theo quy ước của nhóm.
