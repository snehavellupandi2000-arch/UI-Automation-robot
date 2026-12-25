"""Optional location for custom Python keywords.

Example:
from robot.api.deco import keyword

class CustomLibrary:
    @keyword
    def normalize_text(self, value):
        return " ".join(value.split())
