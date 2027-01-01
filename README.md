# Bkey

Bộ gõ tiếng Việt gọn nhẹ cho Windows 10/11: gõ Telex, ra Unicode. Viết bằng [Blood](https://github.com/anomalyco/blood).

![Bảng điều khiển của Bkey: trang Tổng quan và trang Gõ tắt](assets/screenshot.png)

- Gõ tắt
- Tự tắt khi chơi game và trong ứng dụng bạn chọn
- `Ctrl + Shift` để bật tắt, `Shift + Alt` để trả từ về phím đã gõ (`ủe` về `user`)
- Giao diện sáng hoặc tối theo Windows
- Không ghi phím bấm ra file, không kết nối mạng

## Cài đặt

Tải ở [trang phát hành](https://github.com/n3d06/Bkey/releases). Bản beta chưa ký số, nếu SmartScreen cảnh báo thì chọn **More info > Run anyway**.

Không gõ được trong app chạy quyền admin thì chạy Bkey bằng quyền admin.

## Tự build

Cần Blood 0.0.29, LLVM và Visual Studio Build Tools (C++). Chạy `.\build.ps1`. Cấu trúc code nằm trong [agent.md](agent.md).

[MIT](LICENSE)
