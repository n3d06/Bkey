# Bkey

Bộ gõ tiếng Việt viết bằng Blood.

Gõ Telex, ra Unicode. Cần [Blood](https://github.com/anomalyco/blood) 0.0.29, Clang 16+ kèm `lld-link`, và Visual Studio Build Tools. Blood còn pre-alpha: đổi phiên bản thì sửa cả `.github/workflows/build.yml`.

```powershell
blood check                             # kiểm tra nhanh
blood test --engine native --release    # chạy test
.\build.ps1                             # cả hai, rồi tạo exe, bản portable và bộ cài trong build\
```

```
package.blood      tên, phiên bản, icon, các hàm Win32 được gọi
assets/            icon của exe; bkey-small.svg cho cỡ 48 trở xuống; sửa SVG thì xuất lại bkey.ico và installer/logo.png
build.ps1          kiểm tra, test, build, đóng gói
installer/         bộ cài Inno Setup
src/
  main.blood       khởi động, trạng thái chung, đổi cửa sổ
  input/           từ phím đến chữ
    telex.blood      tính chữ từ các phím đã gõ của từ
    hotkey.blood     phím bật tắt và phím phục hồi từ
    engine.blood     cho phím đi qua, thay bằng chữ, hay bật/tắt
    keyboard.blood   hook bàn phím và gửi chữ
  data/            dữ liệu người dùng
    lists.blood      đọc gõ tắt và danh sách loại trừ
    settings.blood   tùy chọn, đọc và lưu file
  sys/             nói chuyện với Windows
    win32.blood      khai báo Win32
    registry.blood   đọc registry, danh sách game
    process.blood    tìm exe của một cửa sổ
    autostart.blood  quyền admin, khởi động cùng Windows
  ui/              những gì nhìn thấy
    panel.blood      bảng điều khiển
    popup.blood      menu khay và hộp thông báo
    paint.blood      màu và cách vẽ
    tray.blood       icon khay
    icon.blood       vẽ chữ V, E
```

Test của `x.blood` nằm cạnh nó, tên `x_tests.blood`. Mọi file dùng chung `namespace bkey`. Gọi thêm hàm Win32 thì khai báo trong `win32.blood` và thêm tên vào `package.blood`.

Phím bật tắt và phím phục hồi từ chọn được trong bảng điều khiển, mặc định Ctrl+Shift và Shift+Alt.

Để game không bị kẹt phím, `input/engine.blood` không được chặn phím nhả, không được thay phím đang giữ, và không giữ phím thật lại để phát sau. `input/engine_tests.blood` kiểm tra việc này.

## Danh sách

Nằm trong `%APPDATA%\gotiengviet`, đọc lại mỗi khi đổi cửa sổ.

- `macro.txt`: mỗi dòng `vn - Việt Nam`. Chữ tắt chỉ gồm chữ cái. `⏎` là xuống dòng. Biến như `%dd/MM%` chưa được tính.
- Bảng điều khiển không hiện các dòng bắt đầu bằng `#` và dòng gõ tắt không đọc được, nhưng vẫn giữ chúng khi lưu.
- `exclude.txt`: mỗi dòng một file exe. Dòng có `| tiêu đề` bị bỏ qua.
- Game do Windows nhận ra thì tự tắt. Muốn vẫn gõ trong game nào thì bỏ dấu game đó trong bảng điều khiển, tên exe được lưu vào `typed_games.txt`.

## Phát hành

1. Sửa `version` trong `package.blood` và nội dung `.github/release-notes.md`.
2. Commit, đợi GitHub Actions xanh.
3. `git tag -f latest`, rồi `git push -f origin latest`. Chỉ có một tag và một bản phát hành: Actions build lại và thay bản cũ. `version` có dấu `-` là bản thử.

Exe cần `vcruntime140.dll`, nên bộ cài và bản portable luôn kèm file này.
