"""Tests for the analytics module."""

import unittest

from analytics import calculate_mean


class TestAnalytics(unittest.TestCase):
    def test_calculate_mean(self) -> None:
        self.assertEqual(calculate_mean([10, 20, 30]), 20)

    def test_empty_values(self) -> None:
        with self.assertRaises(ValueError):
            calculate_mean([])
