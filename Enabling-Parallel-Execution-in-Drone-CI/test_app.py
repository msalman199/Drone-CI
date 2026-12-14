#!/usr/bin/env python3
"""
Unit tests for the sample application
"""
import unittest
from app import add_numbers, multiply_numbers, divide_numbers

class TestApp(unittest.TestCase):

    def test_add_numbers(self):
        self.assertEqual(add_numbers(2, 3), 5)
        self.assertEqual(add_numbers(-1, 1), 0)

    def test_multiply_numbers(self):
        self.assertEqual(multiply_numbers(3, 4), 12)
        self.assertEqual(multiply_numbers(-2, 3), -6)

    def test_divide_numbers(self):
        self.assertEqual(divide_numbers(10, 2), 5)
        with self.assertRaises(ValueError):
            divide_numbers(10, 0)

if __name__ == '__main__':
    unittest.main()
