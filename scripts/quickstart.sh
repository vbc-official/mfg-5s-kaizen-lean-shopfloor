#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="284"
SKILL_SLUG="mfg-5s-kaizen-lean-shopfloor"
REPO_URL="https://github.com/vbc-official/mfg-5s-kaizen-lean-shopfloor.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Sơ đồ mặt bằng xưởng hiện tại" "Vị trí các chuyền, máy móc, khu vực tập kết vật tư, bán thành phẩm, lối đi và kho tạm."
  printf '  - %s: %s\n' "Hình ảnh hiện trạng các khu vực" "Ảnh chụp thực tế trước khi triển khai 5S tại các điểm nóng (bàn thao tác, tủ dụng cụ, góc xưởng, kho)."
  printf '  - %s: %s\n' "Tiêu chí đánh giá và cơ cấu tổ chức" "Danh sách các tổ/chuyền sản xuất, trưởng khu vực chịu trách nhiệm và ngân sách khen thưởng Kaizen."
  printf '  - %s: %s\n' "Danh mục vật tư và dụng cụ thường dùng" "Danh sách công cụ, đồ gá, dụng cụ vệ sinh và mức tồn kho bán thành phẩm tối thiểu/tối đa tại từng trạm."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bản đồ phân vùng trách nhiệm 5S toàn nhà máy và quy ước màu sơn vạch kẻ sàn."
  printf '%s\n' "2. [ ] Bộ Checklist chấm điểm 5S định kỳ và hướng dẫn chiến dịch Thẻ đỏ (Red Tag)."
  printf '%s\n' "3. [ ] Báo cáo nhận diện 7 lãng phí Lean kèm ảnh hiện trạng Before-After tại các điểm cải tiến."
  printf '%s\n' "4. [ ] Quy trình và biểu mẫu đề xuất Kaizen 1 trang cùng bảng theo dõi kết quả thực hiện."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Phân vùng trách nhiệm 5S và thực hiện Sàng lọc (S1 - Thẻ đỏ)"
  printf '   - %s\n' "Chia mặt bằng nhà máy thành các vùng 5S rõ ràng, gắn tên người chịu trách nhiệm chính cho từng khu vực (kể cả góc khuất, kho dụng cụ)."
  printf '   - %s\n' "Tổ chức chiến dịch Thẻ đỏ (Red Tag): dán thẻ đỏ vào mọi vật dụng, bán thành phẩm, phế liệu không dùng đến trong 30 ngày tới để thanh lý, di dời hoặc hủy bỏ."
  printf '%s\n' "2. Sắp xếp trực quan (S2) và Sạch sẽ gắn với kiểm tra (S3)"
  printf '   - %s\n' "Áp dụng quy tắc 'Mọi thứ đều có chỗ, mọi thứ ở đúng chỗ': kẻ vạch sơn phân luồng lối đi/khu vực để hàng, làm bảng treo dụng cụ vẽ bóng (Shadow Board), dán nhãn định danh mức Min-Max."
  printf '   - %s\n' "Thiết lập lịch vệ sinh 5-10 phút cuối mỗi ca kết hợp kiểm tra rò rỉ dầu, bụi bẩn, bất thường của máy móc (Sạch sẽ để phát hiện lỗi)."
  printf '%s\n' "3. Săn sóc (S4) và Sẵn sàng (S5) qua chấm điểm định kỳ"
  printf '   - %s\n' "Xây dựng bộ Checklist chấm điểm 5S riêng cho từng khu vực (Xưởng cơ khí, Kho, Văn phòng) kèm tiêu chuẩn hình ảnh mẫu."
  printf '   - %s\n' "Tổ chức chấm điểm chéo hàng tuần/tháng, công bố bảng xếp hạng trực quan tại xưởng và gắn kết quả với thi đua khen thưởng."
  printf '%s\n' "4. Nhận diện 7 lãng phí (TIMWOOD) tại hiện trường"
  printf '   - %s\n' "Đi hiện trường (Waste Walk) quan sát từng chuyền để đo đạc thời gian chờ vật tư, quãng đường di chuyển thừa, thao tác với tay xa hoặc tồn kho bán thành phẩm kẹt giữa công đoạn."
  printf '   - %s\n' "Vẽ sơ đồ Spaghetti (Spaghetti Diagram) theo dõi bước chân công nhân hoặc đường đi của sản phẩm để tái bố trí lại mặt bằng hợp lý."
  printf '%s\n' "5. Vận hành quy trình đề xuất và nhân rộng Kaizen"
  printf '   - %s\n' "Thiết lập mẫu đề xuất Kaizen đơn giản (1 trang: Hiện trạng Trước - Giải pháp Sau - Chi phí - Lợi ích) để công nhân dễ dàng gửi ý tưởng."
  printf '   - %s\n' "Duyệt nhanh các Kaizen nhỏ trong vòng 48 giờ, hỗ trợ làm đồ gá/cải tiến và tổ chức trao thưởng công khai hàng tháng."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Quy tắc 30 giây trong S2 (Sắp xếp): Bất kỳ dụng cụ hay hồ sơ nào thường dùng phải lấy ra được trong vòng 30 giây mà không cần tìm kiếm."
  printf '  * %s\n' "Quy ước màu sơn vạch kẻ sàn chuẩn: Vàng (lối đi an toàn/phân vùng), Xanh lá (khu vực hàng đạt/vật tư), Đỏ (khu vực hàng lỗi/PCCC không được chặn), Trắng (khu vực dụng cụ/máy móc)."
  printf '  * %s\n' "Mỗi bảng Kaizen phải có ảnh chụp Trước (Before) và Sau (After) kèm con số định lượng (giảm bao nhiêu giây/bước chân/tiền)."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
