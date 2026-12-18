#!/usr/bin/env python3
"""Python runner and input validator for mfg-5s-kaizen-lean-shopfloor."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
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
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
