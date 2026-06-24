from robot.api.deco import keyword
from robot.libraries.BuiltIn import BuiltIn
from datetime import datetime, timedelta
import yaml
from pathlib import Path


class PolicyCenterRuntime:
    def __init__(self):
        self.sl = None

    def _selenium(self):
        if self.sl is None:
            self.sl = BuiltIn().get_library_instance('SeleniumLibrary')
        return self.sl

    def _load_yaml(self, relative_path):
        root = Path(__file__).resolve().parents[1]
        with (root / relative_path).open('r', encoding='utf-8') as f:
            return yaml.safe_load(f) or {}

    @keyword('Build Exact Text Locator')
    def build_exact_text_locator(self, prefix, text, suffix="']"):
        return f"{prefix}{text}{suffix}"

    @keyword('Build Indexed Locator')
    def build_indexed_locator(self, prefix, index, suffix):
        return f"{prefix}{index}{suffix}"

    @keyword('Relative Date')
    def relative_date(self, fmt, offset_days):
        mapping = {'dd.MM.yyyy': '%d.%m.%Y', 'HH:mm:ss': '%H:%M:%S'}
        pyfmt = mapping.get(fmt, fmt)
        return (datetime.now() + timedelta(days=int(offset_days))).strftime(pyfmt)

    @keyword('Verify Header Text')
    def verify_header_text(self, locator, expected):
        actual = self._selenium().get_text(locator).strip()
        if expected not in actual:
            raise AssertionError(f"Header mismatch. Expected contains '{expected}', actual '{actual}'")
        return actual

    @keyword('Fill Fields From Legacy Block')
    def fill_fields_from_legacy_block(self, block_text):
        parsed = {}
        if not block_text:
            return parsed
        for line in str(block_text).splitlines():
            if ':-' not in line:
                continue
            label, value = line.split(':-', 1)
            parsed[label.strip()] = value.strip()
        for label, value in parsed.items():
            select_locator = f"//div[text()='{label}' or contains(text(),'{label}')]/following-sibling::div/descendant::select"
            input_locator = f"//div[text()='{label}' or contains(text(),'{label}')]/following-sibling::div/descendant::input"
            textarea_locator = f"//div[text()='{label}' or contains(text(),'{label}')]/following-sibling::div/descendant::textarea"
            radio_locator = f"//div[text()='{label}' or contains(text(),'{label}')]/following-sibling::div/descendant::*[text()='{value}']"
            if self._selenium().get_element_count(select_locator):
                self._selenium().select_from_list_by_label(select_locator, value)
            elif self._selenium().get_element_count(input_locator):
                self._selenium().input_text(input_locator, value)
            elif self._selenium().get_element_count(textarea_locator):
                self._selenium().input_text(textarea_locator, value)
            elif self._selenium().get_element_count(radio_locator):
                self._selenium().click_element(radio_locator)
        return parsed

    @keyword('Select Payment Plan By Legacy Rule')
    def select_payment_plan_by_legacy_rule(self, payment_plan, rows_prefix, cell_middle, cell_suffix):
        sl = self._selenium()
        rows_locator = "//div[contains(@id,'BillingAdjustments_LTDV-0')]/descendant::tr"
        size = sl.get_element_count(rows_locator)
        for i in range(1, size + 1):
            c1 = f"{rows_prefix}{i}{cell_middle}1{cell_suffix}"
            c2 = f"{rows_prefix}{i}{cell_middle}2{cell_suffix}"
            c3 = f"{rows_prefix}{i}{cell_middle}3{cell_suffix}"
            texts = []
            for loc in (c1, c2, c3):
                if sl.get_element_count(loc):
                    texts.append(sl.get_text(loc))
            if any('New' in t for t in texts):
                select_locator = "//select[contains(@name,'PaymentPlanRange') or contains(@id,'PaymentPlanRange')]"
                sl.select_from_list_by_label(select_locator, payment_plan)
                return True
        return False

    @keyword('Read Text With Retry')
    def read_text_with_retry(self, locator, attempts=60, interval_seconds=1):
        sl = self._selenium()
        attempts = int(attempts)
        interval_seconds = float(interval_seconds)
        for _ in range(attempts):
            try:
                text = sl.get_text(locator)
                if text and str(text).strip():
                    return str(text).strip()
            except Exception:
                pass
            import time
            time.sleep(interval_seconds)
        raise AssertionError(f'Unable to read non-empty text from locator: {locator}')

    @keyword('Text Should Be Non Empty')
    def text_should_be_non_empty(self, value, label='value'):
        if value is None or str(value).strip() == '':
            raise AssertionError(f'{label} is empty')
        return True


policycenter_runtime = PolicyCenterRuntime
