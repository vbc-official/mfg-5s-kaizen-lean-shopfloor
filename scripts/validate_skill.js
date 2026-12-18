#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
  "id": "284",
  "slug": "mfg-5s-kaizen-lean-shopfloor",
  "title": "Triển khai 5S, Kaizen và loại bỏ 7 lãng phí Lean tại xưởng sản xuất",
  "description": "Thiết lập chương trình 5S thực chất (Sàng lọc - Sắp xếp - Sạch sẽ - Săn sóc - Sẵn sàng), nhận diện 7 lãng phí Lean (TIMWOOD) trên mặt bằng xưởng và vận hành hệ thống đề xuất cải tiến Kaizen liên tục.",
  "category": "Sản xuất, Chất lượng, ISO & An toàn",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Sơ đồ mặt bằng xưởng hiện tại",
      "detail": "Vị trí các chuyền, máy móc, khu vực tập kết vật tư, bán thành phẩm, lối đi và kho tạm."
    },
    {
      "field": "Hình ảnh hiện trạng các khu vực",
      "detail": "Ảnh chụp thực tế trước khi triển khai 5S tại các điểm nóng (bàn thao tác, tủ dụng cụ, góc xưởng, kho)."
    },
    {
      "field": "Tiêu chí đánh giá và cơ cấu tổ chức",
      "detail": "Danh sách các tổ/chuyền sản xuất, trưởng khu vực chịu trách nhiệm và ngân sách khen thưởng Kaizen."
    },
    {
      "field": "Danh mục vật tư và dụng cụ thường dùng",
      "detail": "Danh sách công cụ, đồ gá, dụng cụ vệ sinh và mức tồn kho bán thành phẩm tối thiểu/tối đa tại từng trạm."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Phân vùng trách nhiệm 5S và thực hiện Sàng lọc (S1 - Thẻ đỏ)",
      "actions": [
        "Chia mặt bằng nhà máy thành các vùng 5S rõ ràng, gắn tên người chịu trách nhiệm chính cho từng khu vực (kể cả góc khuất, kho dụng cụ).",
        "Tổ chức chiến dịch Thẻ đỏ (Red Tag): dán thẻ đỏ vào mọi vật dụng, bán thành phẩm, phế liệu không dùng đến trong 30 ngày tới để thanh lý, di dời hoặc hủy bỏ."
      ]
    },
    {
      "stepTitle": "Sắp xếp trực quan (S2) và Sạch sẽ gắn với kiểm tra (S3)",
      "actions": [
        "Áp dụng quy tắc 'Mọi thứ đều có chỗ, mọi thứ ở đúng chỗ': kẻ vạch sơn phân luồng lối đi/khu vực để hàng, làm bảng treo dụng cụ vẽ bóng (Shadow Board), dán nhãn định danh mức Min-Max.",
        "Thiết lập lịch vệ sinh 5-10 phút cuối mỗi ca kết hợp kiểm tra rò rỉ dầu, bụi bẩn, bất thường của máy móc (Sạch sẽ để phát hiện lỗi)."
      ]
    },
    {
      "stepTitle": "Săn sóc (S4) và Sẵn sàng (S5) qua chấm điểm định kỳ",
      "actions": [
        "Xây dựng bộ Checklist chấm điểm 5S riêng cho từng khu vực (Xưởng cơ khí, Kho, Văn phòng) kèm tiêu chuẩn hình ảnh mẫu.",
        "Tổ chức chấm điểm chéo hàng tuần/tháng, công bố bảng xếp hạng trực quan tại xưởng và gắn kết quả với thi đua khen thưởng."
      ]
    },
    {
      "stepTitle": "Nhận diện 7 lãng phí (TIMWOOD) tại hiện trường",
      "actions": [
        "Đi hiện trường (Waste Walk) quan sát từng chuyền để đo đạc thời gian chờ vật tư, quãng đường di chuyển thừa, thao tác với tay xa hoặc tồn kho bán thành phẩm kẹt giữa công đoạn.",
        "Vẽ sơ đồ Spaghetti (Spaghetti Diagram) theo dõi bước chân công nhân hoặc đường đi của sản phẩm để tái bố trí lại mặt bằng hợp lý."
      ]
    },
    {
      "stepTitle": "Vận hành quy trình đề xuất và nhân rộng Kaizen",
      "actions": [
        "Thiết lập mẫu đề xuất Kaizen đơn giản (1 trang: Hiện trạng Trước - Giải pháp Sau - Chi phí - Lợi ích) để công nhân dễ dàng gửi ý tưởng.",
        "Duyệt nhanh các Kaizen nhỏ trong vòng 48 giờ, hỗ trợ làm đồ gá/cải tiến và tổ chức trao thưởng công khai hàng tháng."
      ]
    }
  ],
  "rules": [
    "Quy tắc 30 giây trong S2 (Sắp xếp): Bất kỳ dụng cụ hay hồ sơ nào thường dùng phải lấy ra được trong vòng 30 giây mà không cần tìm kiếm.",
    "Quy ước màu sơn vạch kẻ sàn chuẩn: Vàng (lối đi an toàn/phân vùng), Xanh lá (khu vực hàng đạt/vật tư), Đỏ (khu vực hàng lỗi/PCCC không được chặn), Trắng (khu vực dụng cụ/máy móc).",
    "Mỗi bảng Kaizen phải có ảnh chụp Trước (Before) và Sau (After) kèm con số định lượng (giảm bao nhiêu giây/bước chân/tiền)."
  ],
  "pitfalls": [
    "Hiểu nhầm 5S chỉ là 'quét dọn tổng vệ sinh' trước ngày có khách đến thăm, sau đó vài ngày lại bừa bộn như cũ.",
    "Không duy trì S1 (Sàng lọc) dẫn đến vừa làm S2 (Sắp xếp) cho cả đống đồ hỏng, vật tư thừa không bao giờ dùng.",
    "Quy trình duyệt Kaizen quá rườm rà khiến công nhân gửi ý tưởng nhưng vài tháng không có phản hồi, làm mất động lực."
  ],
  "checklist": [
    "Bản đồ phân vùng trách nhiệm 5S toàn nhà máy và quy ước màu sơn vạch kẻ sàn.",
    "Bộ Checklist chấm điểm 5S định kỳ và hướng dẫn chiến dịch Thẻ đỏ (Red Tag).",
    "Báo cáo nhận diện 7 lãng phí Lean kèm ảnh hiện trạng Before-After tại các điểm cải tiến.",
    "Quy trình và biểu mẫu đề xuất Kaizen 1 trang cùng bảng theo dõi kết quả thực hiện."
  ]
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
