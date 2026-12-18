#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="269"
SKILL_SLUG="xnk-crossborder-ecommerce-amazon"
REPO_URL="https://github.com/vbc-official/xnk-crossborder-ecommerce-amazon.git"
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
  printf '  - %s: %s\n' "Loại hàng & Kích thước/Trọng lượng" "SKU sản phẩm, trọng lượng và kích thước từng đơn vị và từng thùng carton."
  printf '  - %s: %s\n' "Thị trường kho FBA đích" "Mỹ (US), Anh (UK), Đức/EU (DE/EU), hay Nhật Bản (JP)."
  printf '  - %s: %s\n' "Trạng thái pháp nhân tại nước đích" "Đã có công ty tại Mỹ/EU (LLC/VAT/EORI) để đứng tên IOR hay cần thuê dịch vụ IOR/DDP."
  printf '  - %s: %s\n' "Số lượng & Phương thức vận chuyển" "Gửi thử nghiệm bằng Air Express (DHL/FedEx/UPS) hay gửi số lượng lớn bằng đường biển (LCL/FCL)."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Checklist tiêu chuẩn đóng gói, dán nhãn FNSKU và FBA Box Label."
  printf '%s\n' "2. [ ] Hướng dẫn lựa chọn phương án IOR và thông quan DDP tại Mỹ/EU."
  printf '%s\n' "3. [ ] Quy trình mở tờ khai xuất khẩu chính ngạch tại Việt Nam cho hàng FBA."
  printf '%s\n' "4. [ ] Danh mục chứng nhận tuân thủ sản phẩm bắt buộc trước khi gửi hàng."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Kiểm tra điều kiện tuân thủ sản phẩm tại thị trường đích"
  printf '   - %s\n' "Xác minh sản phẩm có nằm trong danh mục bị hạn chế (Gated Categories) hoặc đòi hỏi chứng nhận bắt buộc (FDA cho thực phẩm/mỹ phẩm, CPC cho đồ chơi trẻ em, FCC cho điện tử, UL/CE...) trước khi sản xuất."
  printf '   - %s\n' "Kiểm tra bản quyền nhãn hiệu (Trademark) và bằng sáng chế tại thị trường đích để tránh bị khóa listing hoặc giữ hàng tại hải quan."
  printf '%s\n' "2. Đóng gói và dán nhãn chuẩn Amazon FBA"
  printf '   - %s\n' "Tạo Shipping Plan trên Amazon Seller Central để lấy mã FNSKU (dán lên từng sản phẩm) và FBA Box Label (dán lên từng thùng carton)."
  printf '   - %s\n' "Tuân thủ giới hạn thùng carton chuẩn FBA: trọng lượng tối đa <= 22.5 kg (50 lbs) và cạnh dài nhất <= 63.5 cm (25 inches) trừ hàng Oversize."
  printf '%s\n' "3. Chuẩn bị thủ tục Xuất khẩu tại Việt Nam"
  printf '   - %s\n' "Nếu xuất khẩu chính ngạch (khuyến nghị để hợp thức hóa dòng tiền về VN và hoàn thuế GTGT): Mở tờ khai xuất khẩu B11 tại Việt Nam, ký hợp đồng bán hàng cho pháp nhân nước ngoài hoặc xuất khẩu theo hình thức TMĐT."
  printf '   - %s\n' "Chuẩn bị bộ chứng từ Invoice, Packing List, B/L hoặc AWB khớp với giá trị khai báo và thông tin trên Shipping Plan."
  printf '%s\n' "4. Thông quan Nhập khẩu (IOR) và giao hàng vào kho FBA (DDP)"
  printf '   - %s\n' "Lưu ý quan trọng: Amazon KHÔNG bao giờ đứng tên Importer of Record (IOR). Doanh nghiệp phải tự đứng tên IOR (nếu có LLC/EORI) hoặc sử dụng dịch vụ DDP của Forwarder chuyên tuyến Amazon."
  printf '   - %s\n' "Đặt lịch hẹn giao hàng (Delivery Appointment) với kho Amazon thông qua Carrier Central."
  printf '%s\n' "5. Quản trị dòng tiền ngoại tệ và đối soát tồn kho"
  printf '   - %s\n' "Thiết lập tài khoản nhận thanh toán xuyên biên giới (Payoneer, PingPong, WorldFirst...) và quy trình chuyển tiền về tài khoản doanh nghiệp tại Việt Nam đúng quy định ngoại hối."
  printf '   - %s\n' "Đối soát định kỳ số lượng hàng nhập kho Amazon (Inventory Ledger) với số lượng đã xuất trên tờ khai hải quan."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Amazon KHÔNG làm Importer of Record (IOR): Mọi lô hàng FBA bắt buộc phải gửi theo điều kiện DDP (đã thông quan và nộp đủ thuế nhập khẩu trước khi đến cửa kho Amazon)."
  printf '  * %s\n' "Giới hạn thùng carton FBA chuẩn tại Mỹ: <= 50 lbs (22.68 kg) và mỗi cạnh <= 25 inches (63.5 cm)."
  printf '  * %s\n' "Ngưỡng miễn thuế nhập khẩu De Minimis tại Mỹ (Section 321): 800 USD/ngày/người nhận (chỉ áp dụng cho đơn B2C giao thẳng người tiêu dùng, KHÔNG áp dụng chia nhỏ cho hàng gửi kho FBA)."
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
