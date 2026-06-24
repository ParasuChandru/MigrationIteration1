from pathlib import Path
from openpyxl import load_workbook


class LegacyExcelAdapter:
    def __init__(self, root=None):
        self.root = Path(root or Path(__file__).resolve().parents[1])

    def read_sheet(self, relative_path, sheet_name):
        workbook = load_workbook(self.root / relative_path, data_only=True)
        sheet = workbook[sheet_name]
        rows = list(sheet.iter_rows(values_only=True))
        if not rows:
            return []
        headers = [str(c).strip() if c is not None else '' for c in rows[0]]
        return [dict(zip(headers, row)) for row in rows[1:]]
