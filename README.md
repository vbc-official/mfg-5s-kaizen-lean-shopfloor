# Triển khai 5S, Kaizen và loại bỏ 7 lãng phí Lean tại xưởng sản xuất

> **Nhóm chuyên môn:** Sản xuất, Chất lượng, ISO & An toàn | **Kho độc lập:** `vbc-official/mfg-5s-kaizen-lean-shopfloor` | **Giấy phép:** MIT

Thiết lập chương trình 5S thực chất (Sàng lọc - Sắp xếp - Sạch sẽ - Săn sóc - Sẵn sàng), nhận diện 7 lãng phí Lean (TIMWOOD) trên mặt bằng xưởng và vận hành hệ thống đề xuất cải tiến Kaizen liên tục.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Triển khai 5S, Kaizen và loại bỏ 7 lãng phí Lean tại xưởng sản xuất** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Nhà xưởng lộn xộn, công nhân mất nhiều thời gian tìm kiếm dụng cụ, bán thành phẩm chất đống giữa lối đi và dễ nhầm lẫn vật tư.
- Doanh nghiệp muốn tạo nền tảng văn hóa kỷ luật hiện trường trước khi triển khai các công cụ nâng cao như TPM, OEE hay tự động hóa.
- Ban giám đốc muốn khơi dậy sáng kiến cải tiến từ chính công nhân trực tiếp đứng máy để giảm chi phí và tăng năng suất.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `mfg-5s-kaizen-lean-shopfloor` để thực hiện: Triển khai 5S, Kaizen và loại bỏ 7 lãng phí Lean tại xưởng sản xuất."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Triển khai 5S, Kaizen và loại bỏ 7 lãng phí Lean tại xưởng sản xuất."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Triển khai 5S, Kaizen và loại bỏ 7 lãng phí Lean tại xưởng sản xuất."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Hệ thống sản xuất Toyota (TPS - Toyota Production System) và triết lý Lean Manufacturing.
- Mô hình 5S chuẩn Nhật Bản (Seiri, Seiton, Seiso, Seiketsu, Shitsuke) và Quản lý trực quan (Visual Management).
- Danh mục 7+1 lãng phí (Muda): Vận chuyển, Tồn kho, Thao tác thừa, Chờ đợi, Sản xuất thừa, Gia công thừa, Sản phẩm lỗi (và lãng phí năng lực nhân sự).

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Sơ đồ mặt bằng xưởng hiện tại** | Vị trí các chuyền, máy móc, khu vực tập kết vật tư, bán thành phẩm, lối đi và kho tạm. |
| **Hình ảnh hiện trạng các khu vực** | Ảnh chụp thực tế trước khi triển khai 5S tại các điểm nóng (bàn thao tác, tủ dụng cụ, góc xưởng, kho). |
| **Tiêu chí đánh giá và cơ cấu tổ chức** | Danh sách các tổ/chuyền sản xuất, trưởng khu vực chịu trách nhiệm và ngân sách khen thưởng Kaizen. |
| **Danh mục vật tư và dụng cụ thường dùng** | Danh sách công cụ, đồ gá, dụng cụ vệ sinh và mức tồn kho bán thành phẩm tối thiểu/tối đa tại từng trạm. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Sơ đồ mặt bằng xưởng hiện tại": "<Vị trí các chuyền, máy móc, khu vực tập kết vật >",
  "Hình ảnh hiện trạng các khu vực": "<Ảnh chụp thực tế trước khi triển khai 5S tại các>",
  "Tiêu chí đánh giá và cơ cấu tổ chức": "<Danh sách các tổ/chuyền sản xuất, trưởng khu vực>",
  "Danh mục vật tư và dụng cụ thường dùng": "<Danh sách công cụ, đồ gá, dụng cụ vệ sinh và mức>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Phân vùng trách nhiệm 5S và thực hiện Sàng lọc (S1 - Thẻ đỏ)
  - Chia mặt bằng nhà máy thành các vùng 5S rõ ràng, gắn tên người chịu trách nhiệm chính cho từng khu vực (kể cả góc khuất, kho dụng cụ).
  - Tổ chức chiến dịch Thẻ đỏ (Red Tag): dán thẻ đỏ vào mọi vật dụng, bán thành phẩm, phế liệu không dùng đến trong 30 ngày tới để thanh lý, di dời hoặc hủy bỏ.

### Bước 2: Sắp xếp trực quan (S2) và Sạch sẽ gắn với kiểm tra (S3)
  - Áp dụng quy tắc 'Mọi thứ đều có chỗ, mọi thứ ở đúng chỗ': kẻ vạch sơn phân luồng lối đi/khu vực để hàng, làm bảng treo dụng cụ vẽ bóng (Shadow Board), dán nhãn định danh mức Min-Max.
  - Thiết lập lịch vệ sinh 5-10 phút cuối mỗi ca kết hợp kiểm tra rò rỉ dầu, bụi bẩn, bất thường của máy móc (Sạch sẽ để phát hiện lỗi).

### Bước 3: Săn sóc (S4) và Sẵn sàng (S5) qua chấm điểm định kỳ
  - Xây dựng bộ Checklist chấm điểm 5S riêng cho từng khu vực (Xưởng cơ khí, Kho, Văn phòng) kèm tiêu chuẩn hình ảnh mẫu.
  - Tổ chức chấm điểm chéo hàng tuần/tháng, công bố bảng xếp hạng trực quan tại xưởng và gắn kết quả với thi đua khen thưởng.

### Bước 4: Nhận diện 7 lãng phí (TIMWOOD) tại hiện trường
  - Đi hiện trường (Waste Walk) quan sát từng chuyền để đo đạc thời gian chờ vật tư, quãng đường di chuyển thừa, thao tác với tay xa hoặc tồn kho bán thành phẩm kẹt giữa công đoạn.
  - Vẽ sơ đồ Spaghetti (Spaghetti Diagram) theo dõi bước chân công nhân hoặc đường đi của sản phẩm để tái bố trí lại mặt bằng hợp lý.

### Bước 5: Vận hành quy trình đề xuất và nhân rộng Kaizen
  - Thiết lập mẫu đề xuất Kaizen đơn giản (1 trang: Hiện trạng Trước - Giải pháp Sau - Chi phí - Lợi ích) để công nhân dễ dàng gửi ý tưởng.
  - Duyệt nhanh các Kaizen nhỏ trong vòng 48 giờ, hỗ trợ làm đồ gá/cải tiến và tổ chức trao thưởng công khai hàng tháng.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Quy tắc 30 giây trong S2 (Sắp xếp): Bất kỳ dụng cụ hay hồ sơ nào thường dùng phải lấy ra được trong vòng 30 giây mà không cần tìm kiếm.
- Quy ước màu sơn vạch kẻ sàn chuẩn: Vàng (lối đi an toàn/phân vùng), Xanh lá (khu vực hàng đạt/vật tư), Đỏ (khu vực hàng lỗi/PCCC không được chặn), Trắng (khu vực dụng cụ/máy móc).
- Mỗi bảng Kaizen phải có ảnh chụp Trước (Before) và Sau (After) kèm con số định lượng (giảm bao nhiêu giây/bước chân/tiền).

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Hiểu nhầm 5S chỉ là 'quét dọn tổng vệ sinh' trước ngày có khách đến thăm, sau đó vài ngày lại bừa bộn như cũ.
- [!] Không duy trì S1 (Sàng lọc) dẫn đến vừa làm S2 (Sắp xếp) cho cả đống đồ hỏng, vật tư thừa không bao giờ dùng.
- [!] Quy trình duyệt Kaizen quá rườm rà khiến công nhân gửi ý tưởng nhưng vài tháng không có phản hồi, làm mất động lực.

### Checklist đầu ra bắt buộc
- [ ] Bản đồ phân vùng trách nhiệm 5S toàn nhà máy và quy ước màu sơn vạch kẻ sàn.
- [ ] Bộ Checklist chấm điểm 5S định kỳ và hướng dẫn chiến dịch Thẻ đỏ (Red Tag).
- [ ] Báo cáo nhận diện 7 lãng phí Lean kèm ảnh hiện trạng Before-After tại các điểm cải tiến.
- [ ] Quy trình và biểu mẫu đề xuất Kaizen 1 trang cùng bảng theo dõi kết quả thực hiện.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/mfg-5s-kaizen-lean-shopfloor.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\mfg-5s-kaizen-lean-shopfloor` (Windows) hoặc `~/.gemini/config/plugins/mfg-5s-kaizen-lean-shopfloor` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/mfg-5s-kaizen-lean-shopfloor/` vào `.agents/skills/mfg-5s-kaizen-lean-shopfloor` hoặc `.claude/skills/mfg-5s-kaizen-lean-shopfloor`.

### Cấu trúc tệp trong Repository
```text
mfg-5s-kaizen-lean-shopfloor/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/mfg-5s-kaizen-lean-shopfloor/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
