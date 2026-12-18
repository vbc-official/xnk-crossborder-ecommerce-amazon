#!/usr/bin/env python3
"""Python runner and input validator for xnk-crossborder-ecommerce-amazon."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "269",
  "slug": "xnk-crossborder-ecommerce-amazon",
  "title": "Tuân thủ quy trình xuất khẩu TMĐT xuyên biên giới (Amazon FBA/B2C)",
  "description": "Hướng dẫn quy trình đóng gói, dán nhãn FNSKU, chuẩn bị thủ tục hải quan xuất khẩu từ Việt Nam và thông quan nhập khẩu theo điều kiện DDP vào kho Amazon FBA (Mỹ, EU, Nhật) hoặc giao hàng B2C.",
  "category": "Xuất Nhập Khẩu, Hải quan & Logistics",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Loại hàng & Kích thước/Trọng lượng",
      "detail": "SKU sản phẩm, trọng lượng và kích thước từng đơn vị và từng thùng carton."
    },
    {
      "field": "Thị trường kho FBA đích",
      "detail": "Mỹ (US), Anh (UK), Đức/EU (DE/EU), hay Nhật Bản (JP)."
    },
    {
      "field": "Trạng thái pháp nhân tại nước đích",
      "detail": "Đã có công ty tại Mỹ/EU (LLC/VAT/EORI) để đứng tên IOR hay cần thuê dịch vụ IOR/DDP."
    },
    {
      "field": "Số lượng & Phương thức vận chuyển",
      "detail": "Gửi thử nghiệm bằng Air Express (DHL/FedEx/UPS) hay gửi số lượng lớn bằng đường biển (LCL/FCL)."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Kiểm tra điều kiện tuân thủ sản phẩm tại thị trường đích",
      "actions": [
        "Xác minh sản phẩm có nằm trong danh mục bị hạn chế (Gated Categories) hoặc đòi hỏi chứng nhận bắt buộc (FDA cho thực phẩm/mỹ phẩm, CPC cho đồ chơi trẻ em, FCC cho điện tử, UL/CE...) trước khi sản xuất.",
        "Kiểm tra bản quyền nhãn hiệu (Trademark) và bằng sáng chế tại thị trường đích để tránh bị khóa listing hoặc giữ hàng tại hải quan."
      ]
    },
    {
      "stepTitle": "Đóng gói và dán nhãn chuẩn Amazon FBA",
      "actions": [
        "Tạo Shipping Plan trên Amazon Seller Central để lấy mã FNSKU (dán lên từng sản phẩm) và FBA Box Label (dán lên từng thùng carton).",
        "Tuân thủ giới hạn thùng carton chuẩn FBA: trọng lượng tối đa <= 22.5 kg (50 lbs) và cạnh dài nhất <= 63.5 cm (25 inches) trừ hàng Oversize."
      ]
    },
    {
      "stepTitle": "Chuẩn bị thủ tục Xuất khẩu tại Việt Nam",
      "actions": [
        "Nếu xuất khẩu chính ngạch (khuyến nghị để hợp thức hóa dòng tiền về VN và hoàn thuế GTGT): Mở tờ khai xuất khẩu B11 tại Việt Nam, ký hợp đồng bán hàng cho pháp nhân nước ngoài hoặc xuất khẩu theo hình thức TMĐT.",
        "Chuẩn bị bộ chứng từ Invoice, Packing List, B/L hoặc AWB khớp với giá trị khai báo và thông tin trên Shipping Plan."
      ]
    },
    {
      "stepTitle": "Thông quan Nhập khẩu (IOR) và giao hàng vào kho FBA (DDP)",
      "actions": [
        "Lưu ý quan trọng: Amazon KHÔNG bao giờ đứng tên Importer of Record (IOR). Doanh nghiệp phải tự đứng tên IOR (nếu có LLC/EORI) hoặc sử dụng dịch vụ DDP của Forwarder chuyên tuyến Amazon.",
        "Đặt lịch hẹn giao hàng (Delivery Appointment) với kho Amazon thông qua Carrier Central."
      ]
    },
    {
      "stepTitle": "Quản trị dòng tiền ngoại tệ và đối soát tồn kho",
      "actions": [
        "Thiết lập tài khoản nhận thanh toán xuyên biên giới (Payoneer, PingPong, WorldFirst...) và quy trình chuyển tiền về tài khoản doanh nghiệp tại Việt Nam đúng quy định ngoại hối.",
        "Đối soát định kỳ số lượng hàng nhập kho Amazon (Inventory Ledger) với số lượng đã xuất trên tờ khai hải quan."
      ]
    }
  ],
  "rules": [
    "Amazon KHÔNG làm Importer of Record (IOR): Mọi lô hàng FBA bắt buộc phải gửi theo điều kiện DDP (đã thông quan và nộp đủ thuế nhập khẩu trước khi đến cửa kho Amazon).",
    "Giới hạn thùng carton FBA chuẩn tại Mỹ: <= 50 lbs (22.68 kg) và mỗi cạnh <= 25 inches (63.5 cm).",
    "Ngưỡng miễn thuế nhập khẩu De Minimis tại Mỹ (Section 321): 800 USD/ngày/người nhận (chỉ áp dụng cho đơn B2C giao thẳng người tiêu dùng, KHÔNG áp dụng chia nhỏ cho hàng gửi kho FBA)."
  ],
  "pitfalls": [
    "Gửi hàng vào kho FBA theo điều kiện DAP/CIF khiến lô hàng bị Hải quan Mỹ giữ lại vì không có người đứng tên IOR nộp thuế.",
    "Đóng thùng carton nặng 25-30 kg hoặc quên dán nhãn 'Team Lift' / 'Heavy Package', dẫn đến bị kho Amazon phạt hoặc từ chối nhập kho.",
    "Xuất hàng đi theo đường tiểu ngạch không có tờ khai xuất khẩu chính ngạch tại Việt Nam, dẫn đến sau này thu tiền từ Amazon về không giải trình được nguồn gốc doanh thu xuất khẩu."
  ],
  "checklist": [
    "Checklist tiêu chuẩn đóng gói, dán nhãn FNSKU và FBA Box Label.",
    "Hướng dẫn lựa chọn phương án IOR và thông quan DDP tại Mỹ/EU.",
    "Quy trình mở tờ khai xuất khẩu chính ngạch tại Việt Nam cho hàng FBA.",
    "Danh mục chứng nhận tuân thủ sản phẩm bắt buộc trước khi gửi hàng."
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
