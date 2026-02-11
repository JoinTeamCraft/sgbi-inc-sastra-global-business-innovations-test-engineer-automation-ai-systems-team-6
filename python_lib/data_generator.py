import time
import uuid

class DataGenerator:
    """
    Data generation utilities for tests.
    """

    ROBOT_LIBRARY_SCOPE = "GLOBAL"

    def generate_random_email(self):
        token = uuid.uuid4().hex[:8]
        return f"doe+clerk_test@example.com"

    def generate_random_username(self):
        token = uuid.uuid4().hex[:8]
        return f"AutoRobot"


_GENERATOR = DataGenerator()


def generate_random_email():
    return _GENERATOR.generate_random_email()


def generate_random_username():
    return _GENERATOR.generate_random_username()
