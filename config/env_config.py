import os

class EnvConfig:
    """
    Environment configuration for MoRent tests.
    """

    ROBOT_LIBRARY_SCOPE = "GLOBAL"

    def get_base_url(self):
        return os.getenv("MORENT_BASE_URL", "https://morent-car.archisacademy.com/")

    def get_browser(self):
        browser = os.getenv("BROWSER", "chrome").strip().lower()
        if browser in ("microsoftedge", "msedge", "edge"):
            return "edge"
        if browser in ("firefox", "ff"):
            return "firefox"
        if browser in ("chrome", "googlechrome", "google chrome"):
            return "chrome"
        return browser

    def get_timeout(self):
        return os.getenv("SELENIUM_TIMEOUT", "10s")

    def get_default_password(self):
        return os.getenv("TEST_PASSWORD", "morenttest@12345")

    def get_test_email(self):
        return os.getenv("TEST_EMAIL", "doe+clerk_test@example.com")

    def get_test_username(self):
        return os.getenv("TEST_USERNAME", "testuser")

    def get_default_location(self):
        return os.getenv("TEST_LOCATION", "New York")

    def get_default_phone(self):
        return os.getenv("TEST_PHONE", "5551234567")

    def get_test_password(self):
        return os.getenv("TEST_PASSWORD", "morenttest@12345")


_CONFIG = EnvConfig()


def get_base_url():
    return _CONFIG.get_base_url()


def get_browser():
    return _CONFIG.get_browser()


def get_timeout():
    return _CONFIG.get_timeout()


def get_default_password():
    return _CONFIG.get_default_password()


def get_test_email():
    return _CONFIG.get_test_email()


def get_test_username():
    return _CONFIG.get_test_username()


def get_default_location():
    return _CONFIG.get_default_location()


def get_default_phone():
    return _CONFIG.get_default_phone()


def get_test_password():
    return _CONFIG.get_test_password()
