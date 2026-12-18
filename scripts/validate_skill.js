#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
