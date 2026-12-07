"""Basic data analytics practice module."""


def calculate_mean(values: list[float]) -> float:
    """Calculate the arithmetic mean of numeric values."""
    if not values:
        raise ValueError("Values cannot be empty")

    return sum(values) / len(values)
