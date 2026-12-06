# DeviceFake Pro 1.0 — Profile Lab
Ứng dụng độc lập lưu và xuất JSON profile kiểm thử. Không hook API hệ thống, không thay đổi thông tin ứng dụng khác, không che jailbreak. Chưa biên dịch hoặc thử trên thiết bị thật.

## Build
Dùng máy Mac có Xcode, Theos và SDK iOS phù hợp. Cài dpkg (ví dụ qua Homebrew) và bảo đảm THEOS trỏ tới thư mục Theos. Trong thư mục dự án chạy `make package FINALPACKAGE=1`. Kiểm tra gói trong packages/. Có thể cần điều chỉnh SDK hoặc ký ứng dụng tùy môi trường jailbreak.

## Repo
Sao chép gói .deb đã build vào repo/debs/. Chạy `bash repo/build-index.sh` trên máy có dpkg-scanpackages, gzip, bzip2. Đưa nội dung thư mục repo lên GitHub repository, bật GitHub Pages từ nhánh chứa nội dung. Đây là repo thử nghiệm chưa ký; khả năng chấp nhận phụ thuộc phiên bản Sileo. Không tắt kiểm tra bảo mật để ép cài.

## Cài và dùng
Sileo > Sources > + > nhập URL GitHub Pages thực tế. Tìm DeviceFake Pro, cài đặt. Nếu không hiện icon, kiểm tra cài đặt và làm mới icon theo hướng dẫn jailbreak. Mở app, chọn model, nhập iOS, lưu hoặc xuất JSON. Dùng JSON trong ứng dụng kiểm thử do bạn quản lý. Profile không tác động đến TikTok hoặc ứng dụng khác.

## Tương thích
Mục tiêu: iOS 15–16, Dopamine rootless, arm64. iPhone 6s/7 chỉ hỗ trợ iOS 15 chính thức; iPhone 8 hỗ trợ tới iOS 16. Kiểm tra phiên bản Dopamine cụ thể trước khi cài.

## GitHub Actions / Pages
Upload toàn bộ nội dung thư mục dự án (bao gồm .github/workflows/deploy.yml) vào nhánh main của repository repo. Actions > Build and publish Sileo repo > Run workflow. Khi thành công, Settings > Pages > Deploy from a branch > gh-pages > /(root) > Save. Nếu Pages chưa cập nhật, kiểm tra Actions/Pages; có thể cần kích hoạt lại nguồn Pages bằng giao diện. Workflow chưa được chạy thực tế; runner, SDK, quyền ghi và ký ứng dụng có thể cần điều chỉnh. Nhánh gh-pages sẽ bị ghi đè mỗi lần publish; không lưu dữ liệu khác ở nhánh này. Không tắt bảo mật Sileo.
