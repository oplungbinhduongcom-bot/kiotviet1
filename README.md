# HI KIOTVIET iOS

Ứng dụng iOS dạng WKWebView mở website KiotViet chính thức. Đây là ứng dụng vỏ web, không phải ứng dụng KiotViet chính thức và không bổ sung API quản lý riêng.

## Cấu trúc repository

- `project.yml`: cấu hình XcodeGen.
- `HI_KIOTVIET/HI_KIOTVIETApp.swift`: điểm vào ứng dụng.
- `HI_KIOTVIET/ContentView.swift`: giao diện SwiftUI và WKWebView.
- `HI_KIOTVIET/Assets.xcassets/AppIcon.appiconset/`: icon ứng dụng 1024x1024.
- `.github/workflows/build-ios.yml`: GitHub Actions build IPA chưa ký.

## Đưa lên GitHub

Upload **toàn bộ nội dung bên trong thư mục này** vào thư mục gốc repository, giữ nguyên thư mục `.github`.

## Build IPA

1. Mở tab Actions.
2. Chọn `Build HI KIOTVIET iOS`.
3. Nhấn `Run workflow` hoặc push lên nhánh `main`.
4. Khi job thành công, tải artifact `HI_KIOTVIET-unsigned-IPA`.

## Cấu hình

- Display name: HI KIOTVIET
- Bundle ID: `vn.hiiphone.kiotviet`
- Version: `1.0.0`
- Build: `5`
- Minimum iOS: 16.0
- Signing: disabled; người dùng tự ký IPA.

## Lưu ý

Workflow kiểm tra asset catalog, `Assets.car`, Bundle ID và version. Tuy nhiên cần chạy trên GitHub macOS runner để xác nhận build thực tế. Đăng nhập và các tính năng website phụ thuộc vào KiotViet và khả năng tương thích WKWebView. Chỉ đăng nhập trên tên miền chính thức của KiotViet.
