#!/usr/bin/env python3
"""Parse & strictly validate ISO 20022 pacs.008 XML into canonical JSONL batch entries."""
import argparse
from decimal import Decimal, InvalidOperation
import hashlib
import json
from pathlib import Path
import re
import xml.etree.ElementTree as ET

UETR_RE = re.compile(r"^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$")
CCY_RE = re.compile(r"^[A-Z]{3}$")


def text_or_empty(elem: ET.Element | None) -> str:
    return (elem.text or "").strip() if elem is not None else ""


def validate_tx(msg_id: str, idx: int, uetr: str, amount: str, ccy: str) -> None:
    if not msg_id:
        raise ValueError("Missing GrpHdr/MsgId")
    if not UETR_RE.match(uetr):
        raise ValueError(f"Tx #{idx}: invalid UETR '{uetr}'")
    if not CCY_RE.match(ccy):
        raise ValueError(f"Tx #{idx}: invalid currency '{ccy}'")
    try:
        dec = Decimal(amount)
    except InvalidOperation as exc:
        raise ValueError(f"Tx #{idx}: invalid amount '{amount}'") from exc
    if not dec.is_finite() or dec <= Decimal("0"):
        raise ValueError(f"Tx #{idx}: amount must be greater than 0, got '{amount}'")


def main() -> None:
    parser = argparse.ArgumentParser(description="Validate & extract canonical digests from ISO 20022 pacs.008 XML")
    parser.add_argument("--xml", required=True, help="Path to pacs.008 XML file")
    parser.add_argument("--out-jsonl", required=True, help="Output JSONL path for 40-merkle-anchor.py")
    args = parser.parse_args()

    tree = ET.parse(args.xml)
    root = tree.getroot()
    ns = {"iso": "urn:iso:std:iso:20022:tech:xsd:pacs.008.001.08"}

    msg_id = text_or_empty(root.find(".//iso:GrpHdr/iso:MsgId", ns))
    cre_dt_tm = text_or_empty(root.find(".//iso:GrpHdr/iso:CreDtTm", ns))
    txs = root.findall(".//iso:CdtTrfTxInf", ns)
    if not txs:
        raise ValueError("No CdtTrfTxInf entries found in pacs.008 XML")

    out_path = Path(args.out_jsonl)
    out_path.parent.mkdir(parents=True, exist_ok=True)

    rows = []
    for idx, tx in enumerate(txs, start=1):
        uetr = text_or_empty(tx.find(".//iso:PmtId/iso:UETR", ns))
        instr_id = text_or_empty(tx.find(".//iso:PmtId/iso:InstrId", ns))
        amt_el = tx.find(".//iso:IntrBkSttlmAmt", ns)
        amount = text_or_empty(amt_el)
        ccy = amt_el.attrib.get("Ccy", "").strip().upper() if amt_el is not None else ""
        dbtr = text_or_empty(tx.find(".//iso:DbtrAcct//iso:IBAN", ns))
        cdtr = text_or_empty(tx.find(".//iso:CdtrAcct//iso:IBAN", ns))

        validate_tx(msg_id, idx, uetr, amount, ccy)

        canonical = json.dumps(
            {
                "msg_id": msg_id,
                "cre_dt_tm": cre_dt_tm,
                "seq": idx,
                "instr_id": instr_id,
                "uetr": uetr.lower(),
                "amount": str(Decimal(amount)),
                "ccy": ccy,
                "dbtr": dbtr,
                "cdtr": cdtr,
            },
            sort_keys=True,
            separators=(",", ":"),
        )
        digest = hashlib.sha256(canonical.encode("utf-8")).hexdigest()
        entry = {
            "msg_id": msg_id,
            "uetr": uetr.lower(),
            "instr_id": instr_id,
            "amount": str(Decimal(amount)),
            "ccy": ccy,
            "canonical_sha256": digest,
        }
        rows.append(json.dumps(entry, separators=(",", ":")))

    out_path.write_text("\n".join(rows) + "\n", encoding="utf-8")
    print(f"PACS008_VALIDATED_EXPORTED={len(rows)} MSG_ID={msg_id} OUT={out_path}")


if __name__ == "__main__":
    main()
