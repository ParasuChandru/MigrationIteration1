from datetime import datetime, timedelta

from robot.api.deco import keyword


class PolicyCenterHelpers:
    @keyword('Relative Date')
    def relative_date(self, fmt, offset_days):
        return (datetime.now() + timedelta(days=int(offset_days))).strftime(self._python_fmt(fmt))

    @keyword('Parse Legacy Label Value Block')
    def parse_legacy_label_value_block(self, text):
        result = {}
        if not text:
            return result
        for line in str(text).splitlines():
            if ':-' in line:
                key, value = line.split(':-', 1)
                result[key.strip()] = value.strip()
        return result

    def _python_fmt(self, rf_like_fmt):
        mapping = {
            'dd.MM.yyyy': '%d.%m.%Y',
            'HH:mm:ss': '%H:%M:%S',
        }
        return mapping.get(rf_like_fmt, rf_like_fmt)


policycenter_helpers = PolicyCenterHelpers
