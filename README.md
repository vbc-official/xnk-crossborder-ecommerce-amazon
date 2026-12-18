# Tuân thủ quy trình xuất khẩu TMĐT xuyên biên giới (Amazon FBA/B2C)

> **Nhóm chuyên môn:** Xuất Nhập Khẩu, Hải quan & Logistics | **Kho độc lập:** `vbc-official/xnk-crossborder-ecommerce-amazon` | **Giấy phép:** MIT

Hướng dẫn quy trình đóng gói, dán nhãn FNSKU, chuẩn bị thủ tục hải quan xuất khẩu từ Việt Nam và thông quan nhập khẩu theo điều kiện DDP vào kho Amazon FBA (Mỹ, EU, Nhật) hoặc giao hàng B2C.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Tuân thủ quy trình xuất khẩu TMĐT xuyên biên giới (Amazon FBA/B2C)** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Khi doanh nghiệp Việt Nam đưa hàng lên bán trên Amazon (FBA), Etsy, hoặc Shopify tại thị trường Mỹ/EU.
- Khi cần chuẩn bị lô hàng đầu tiên gửi kho Amazon FBA bằng đường biển (LCL/FCL) hoặc đường hàng không.
- Khi cần nắm rõ nghĩa vụ thuế, IOR (Importer of Record) và chuẩn đóng gói FBA để tránh bị Amazon từ chối nhận hàng tại kho.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `xnk-crossborder-ecommerce-amazon` để thực hiện: Tuân thủ quy trình xuất khẩu TMĐT xuyên biên giới (Amazon FBA/B2C)."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Tuân thủ quy trình xuất khẩu TMĐT xuyên biên giới (Amazon FBA/B2C)."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Tuân thủ quy trình xuất khẩu TMĐT xuyên biên giới (Amazon FBA/B2C)."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Quy định Amazon FBA Packaging, Labeling & Routing Requirements (nhãn FNSKU, nhãn thùng FBA Box ID, trọng lượng tối đa 22.5 kg / 50 lbs mỗi thùng).
- Quy định hải quan Mỹ (CBP - Section 321 De Minimis dưới 800 USD cho B2C, hoặc Entry chính ngạch cho FBA) và quy định IOR (Importer of Record).
- Quy định hải quan xuất khẩu Việt Nam đối với hàng xuất khẩu thương mại điện tử và thu ngoại tệ về Việt Nam.

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Loại hàng & Kích thước/Trọng lượng** | SKU sản phẩm, trọng lượng và kích thước từng đơn vị và từng thùng carton. |
| **Thị trường kho FBA đích** | Mỹ (US), Anh (UK), Đức/EU (DE/EU), hay Nhật Bản (JP). |
| **Trạng thái pháp nhân tại nước đích** | Đã có công ty tại Mỹ/EU (LLC/VAT/EORI) để đứng tên IOR hay cần thuê dịch vụ IOR/DDP. |
| **Số lượng & Phương thức vận chuyển** | Gửi thử nghiệm bằng Air Express (DHL/FedEx/UPS) hay gửi số lượng lớn bằng đường biển (LCL/FCL). |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Loại hàng & Kích thước/Trọng lượng": "<SKU sản phẩm, trọng lượng và kích thước từng đơn>",
  "Thị trường kho FBA đích": "<Mỹ (US), Anh (UK), Đức/EU (DE/EU), hay Nhật Bản >",
  "Trạng thái pháp nhân tại nước đích": "<Đã có công ty tại Mỹ/EU (LLC/VAT/EORI) để đứng t>",
  "Số lượng & Phương thức vận chuyển": "<Gửi thử nghiệm bằng Air Express (DHL/FedEx/UPS) >"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Kiểm tra điều kiện tuân thủ sản phẩm tại thị trường đích
  - Xác minh sản phẩm có nằm trong danh mục bị hạn chế (Gated Categories) hoặc đòi hỏi chứng nhận bắt buộc (FDA cho thực phẩm/mỹ phẩm, CPC cho đồ chơi trẻ em, FCC cho điện tử, UL/CE...) trước khi sản xuất.
  - Kiểm tra bản quyền nhãn hiệu (Trademark) và bằng sáng chế tại thị trường đích để tránh bị khóa listing hoặc giữ hàng tại hải quan.

### Bước 2: Đóng gói và dán nhãn chuẩn Amazon FBA
  - Tạo Shipping Plan trên Amazon Seller Central để lấy mã FNSKU (dán lên từng sản phẩm) và FBA Box Label (dán lên từng thùng carton).
  - Tuân thủ giới hạn thùng carton chuẩn FBA: trọng lượng tối đa <= 22.5 kg (50 lbs) và cạnh dài nhất <= 63.5 cm (25 inches) trừ hàng Oversize.

### Bước 3: Chuẩn bị thủ tục Xuất khẩu tại Việt Nam
  - Nếu xuất khẩu chính ngạch (khuyến nghị để hợp thức hóa dòng tiền về VN và hoàn thuế GTGT): Mở tờ khai xuất khẩu B11 tại Việt Nam, ký hợp đồng bán hàng cho pháp nhân nước ngoài hoặc xuất khẩu theo hình thức TMĐT.
  - Chuẩn bị bộ chứng từ Invoice, Packing List, B/L hoặc AWB khớp với giá trị khai báo và thông tin trên Shipping Plan.

### Bước 4: Thông quan Nhập khẩu (IOR) và giao hàng vào kho FBA (DDP)
  - Lưu ý quan trọng: Amazon KHÔNG bao giờ đứng tên Importer of Record (IOR). Doanh nghiệp phải tự đứng tên IOR (nếu có LLC/EORI) hoặc sử dụng dịch vụ DDP của Forwarder chuyên tuyến Amazon.
  - Đặt lịch hẹn giao hàng (Delivery Appointment) với kho Amazon thông qua Carrier Central.

### Bước 5: Quản trị dòng tiền ngoại tệ và đối soát tồn kho
  - Thiết lập tài khoản nhận thanh toán xuyên biên giới (Payoneer, PingPong, WorldFirst...) và quy trình chuyển tiền về tài khoản doanh nghiệp tại Việt Nam đúng quy định ngoại hối.
  - Đối soát định kỳ số lượng hàng nhập kho Amazon (Inventory Ledger) với số lượng đã xuất trên tờ khai hải quan.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Amazon KHÔNG làm Importer of Record (IOR): Mọi lô hàng FBA bắt buộc phải gửi theo điều kiện DDP (đã thông quan và nộp đủ thuế nhập khẩu trước khi đến cửa kho Amazon).
- Giới hạn thùng carton FBA chuẩn tại Mỹ: <= 50 lbs (22.68 kg) và mỗi cạnh <= 25 inches (63.5 cm).
- Ngưỡng miễn thuế nhập khẩu De Minimis tại Mỹ (Section 321): 800 USD/ngày/người nhận (chỉ áp dụng cho đơn B2C giao thẳng người tiêu dùng, KHÔNG áp dụng chia nhỏ cho hàng gửi kho FBA).

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Gửi hàng vào kho FBA theo điều kiện DAP/CIF khiến lô hàng bị Hải quan Mỹ giữ lại vì không có người đứng tên IOR nộp thuế.
- [!] Đóng thùng carton nặng 25-30 kg hoặc quên dán nhãn 'Team Lift' / 'Heavy Package', dẫn đến bị kho Amazon phạt hoặc từ chối nhập kho.
- [!] Xuất hàng đi theo đường tiểu ngạch không có tờ khai xuất khẩu chính ngạch tại Việt Nam, dẫn đến sau này thu tiền từ Amazon về không giải trình được nguồn gốc doanh thu xuất khẩu.

### Checklist đầu ra bắt buộc
- [ ] Checklist tiêu chuẩn đóng gói, dán nhãn FNSKU và FBA Box Label.
- [ ] Hướng dẫn lựa chọn phương án IOR và thông quan DDP tại Mỹ/EU.
- [ ] Quy trình mở tờ khai xuất khẩu chính ngạch tại Việt Nam cho hàng FBA.
- [ ] Danh mục chứng nhận tuân thủ sản phẩm bắt buộc trước khi gửi hàng.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/xnk-crossborder-ecommerce-amazon.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\xnk-crossborder-ecommerce-amazon` (Windows) hoặc `~/.gemini/config/plugins/xnk-crossborder-ecommerce-amazon` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/xnk-crossborder-ecommerce-amazon/` vào `.agents/skills/xnk-crossborder-ecommerce-amazon` hoặc `.claude/skills/xnk-crossborder-ecommerce-amazon`.

### Cấu trúc tệp trong Repository
```text
xnk-crossborder-ecommerce-amazon/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/xnk-crossborder-ecommerce-amazon/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
