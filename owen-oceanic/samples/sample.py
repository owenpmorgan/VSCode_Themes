"""Theme preview: Python."""
from dataclasses import dataclass
import re

PI = 3.14159
PATTERN = re.compile(r"^\d+\s*(ns|ps)$")


@dataclass
class Signal:
    """A named signal with a width."""
    name: str
    width: int = 1

    def __init__(self, name: str, width: int = 1) -> None:
        self.name = name
        self.width = width

    def describe(self) -> str:
        # f-string with interpolation
        return f"{self.name}[{self.width - 1}:0]"


def main() -> None:
    sigs = [Signal("clk"), Signal("data", width=8)]
    for s in sigs:
        if s.width > 1 and s is not None:
            print(s.describe(), "\tbus")
        else:
            print(True, False, None, 0xFF, 1e-3)
    try:
        raise ValueError("oops")
    except ValueError as e:
        print(e)


if __name__ == "__main__":
    main()
