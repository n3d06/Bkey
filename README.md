# Bkey

Bộ gõ tiếng Việt gọn nhẹ cho Windows 10/11 (64-bit): gõ Telex, ra Unicode. Viết bằng [Blood](https://github.com/anomalyco/blood).

Đang ở giai đoạn beta. Gặp lỗi thì báo ở [Issues](https://github.com/n3d06/gtv/issues).

Bkey thay cho **gotiengviet**, bản viết bằng Rust trước đây. Cần VNI, VIQR, bảng mã cũ hoặc công cụ chuyển mã thì dùng tiếp [gotiengviet 0.1.0-beta.13](https://github.com/n3d06/gtv/releases/tag/v0.1.0-beta.13).

## Cài đặt

Tải ở [trang phát hành](https://github.com/n3d06/gtv/releases):

- `Bkey-...-setup.exe`: bản cài, cho riêng bạn, không cần quyền admin.
- `Bkey-...-portable.zip`: giải nén rồi chạy `Bkey.exe`. Giữ `vcruntime140.dll` nằm cạnh nó.

App chưa ký số nên SmartScreen có thể cảnh báo: chọn **More info > Run anyway**.

## Dùng nhanh

App nằm ở khay hệ thống. Icon chữ **V** là đang gõ tiếng Việt, chữ **E** là đang tắt. Bấm vào icon để bật tắt, bấm chuột phải để mở menu. Chạy app lần nữa cũng mở bảng điều khiển.

| Phím mặc định | Việc |
|---|---|
| `Ctrl + Shift` | Bật tắt gõ tiếng Việt |
| `Shift + Alt` | Trả từ đang gõ về đúng những phím đã bấm, như `ủe` về `user` |

Hai phím này đổi hoặc tắt được trong trang **Tổng quan**.

## Tính năng

- **Gõ tắt:** gõ chữ tắt rồi dấu cách là ra cả câu.
- **Loại trừ ứng dụng:** tự tắt trong các chương trình bạn chọn.
- **Tự tắt khi chơi game,** dựa vào danh sách game của Windows. Muốn vẫn gõ trong game nào thì bỏ dấu game đó.
- **Đặt dấu** kiểu mới (hoà) hoặc kiểu cũ (hòa), và chọn phím `w` đứng một mình có ra `ư` hay không.
- **Âm thanh khi bật tắt** và **khởi động cùng Windows**.

## Câu hỏi thường gặp

**Không gõ được trong app chạy quyền admin?** Windows không cho app quyền thường gửi phím vào cửa sổ quyền admin. Hãy thoát Bkey rồi chạy lại nó bằng quyền admin.

**App có gửi gì ra ngoài không?** Không. App không ghi phím bấm ra file và không kết nối mạng, nên cũng không tự cập nhật.

**Dữ liệu lưu ở đâu?** Cài đặt ở registry `HKCU\Software\gotiengviet`, danh sách gõ tắt và loại trừ ở `%APPDATA%\gotiengviet`, cùng chỗ với gotiengviet cũ.

## Tự build

Cần Blood 0.0.29, LLVM (Clang 16 trở lên) và Visual Studio Build Tools (C++). Có thêm Inno Setup 6 thì tạo luôn bộ cài.

```powershell
.\build.ps1
```

Cấu trúc code và quy ước nằm trong [agent.md](agent.md).

## Giấy phép

[MIT](LICENSE)
