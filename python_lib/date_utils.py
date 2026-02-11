from datetime import date, timedelta

class DateUtils:
    """
    Date utilities for test data.
    """

    ROBOT_LIBRARY_SCOPE = "GLOBAL"

    def get_future_date(self, days=1, fmt="%Y-%m-%d"):
        return (date.today() + timedelta(days=int(days))).strftime(fmt)


_DATE_UTILS = DateUtils()


def get_future_date(days=1, fmt="%Y-%m-%d"):
    return _DATE_UTILS.get_future_date(days=days, fmt=fmt)
