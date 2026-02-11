from datetime import datetime

class Validators:
    """
    Custom validation utilities.
    """

    ROBOT_LIBRARY_SCOPE = "GLOBAL"

    def validate_date_order(self, start_date, end_date, fmt="%Y-%m-%d"):
        start = datetime.strptime(start_date, fmt)
        end = datetime.strptime(end_date, fmt)
        if start >= end:
            raise AssertionError(f"Start date {start_date} must be before end date {end_date}")

    def validate_non_empty(self, value, name="value"):
        if value is None or str(value).strip() == "":
            raise AssertionError(f"{name} must be non-empty")


_VALIDATORS = Validators()


def validate_date_order(start_date, end_date, fmt="%Y-%m-%d"):
    return _VALIDATORS.validate_date_order(start_date, end_date, fmt=fmt)


def validate_non_empty(value, name="value"):
    return _VALIDATORS.validate_non_empty(value, name=name)
