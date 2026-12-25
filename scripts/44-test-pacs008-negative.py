#!/usr/bin/env python3
"""Negative test suite for scripts/42-pacs008-digest.py (invalid UETR, CCY, amount)."""
from pathlib import Path
import subprocess
import sys
import tempfile

BASE_TEMPLATE = """<?xml version="1.0" encoding="UTF-8"?>
<Document xmlns="urn:iso:std:iso:20022:tech:xsd:pacs.008.001.08">
  <FIToFICstmrCdtTrf>
    <GrpHdr>
      <MsgId>KONGALI1720-NEG-0001</MsgId>
      <CreDtTm>2026-12-26T05:28:00Z</CreDtTm>
    </GrpHdr>
    <CdtTrfTxInf>
      <PmtId>
        <InstrId>INSTR-NEG</InstrId>
        <UETR>{uetr}</UETR>
      </PmtId>
      <IntrBkSttlmAmt Ccy="{ccy}">{amount}</IntrBkSttlmAmt>
      <DbtrAcct><Id><IBAN>ID00KONGALI1720001</IBAN></Id></DbtrAcct>
      <CdtrAcct><Id><IBAN>TZ00DOTO00000001</IBAN></Id></CdtrAcct>
    </CdtTrfTxInf>
  </FIToFICstmrCdtTrf>
</Document>
"""

CASES = [
    ("invalid-uetr", "not-a-uuid", "USD", "100.00"),
    ("invalid-ccy", "f81d4fae-7dec-11d0-a765-00a0c91e6bf6", "US1", "100.00"),
    ("zero-amount", "f81d4fae-7dec-11d0-a765-00a0c91e6bf6", "USD", "0.00"),
    ("negative-amount", "f81d4fae-7dec-11d0-a765-00a0c91e6bf6", "IDR", "-5000"),
]


def main() -> None:
    with tempfile.TemporaryDirectory() as tmp:
        tmp_path = Path(tmp)
        for name, uetr, ccy, amount in CASES:
            xml_file = tmp_path / f"{name}.xml"
            out_jsonl = tmp_path / f"{name}.jsonl"
            xml_file.write_text(
                BASE_TEMPLATE.format(uetr=uetr, ccy=ccy, amount=amount),
                encoding="utf-8",
            )
            proc = subprocess.run(
                [sys.executable, "scripts/42-pacs008-digest.py", "--xml", str(xml_file), "--out-jsonl", str(out_jsonl)],
                capture_output=True,
                text=True,
            )
            if proc.returncode == 0:
                print(f"FAIL case={name} (seharusnya ditolak)")
                sys.exit(1)
            print(f"PASS_REJECTED case={name}")
    print("NEGATIVE_SUITE=PASS")


if __name__ == "__main__":
    main()
