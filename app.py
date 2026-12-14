#!/usr/bin/env python3
"""
Sample Python application for demonstrating parallel CI/CD execution
"""

def add_numbers(a, b):
    """Add two numbers together"""
    return a + b

def multiply_numbers(a, b):
    """Multiply two numbers together"""
    return a * b

def divide_numbers(a, b):
    """Divide two numbers"""
    if b == 0:
        raise ValueError("Cannot divide by zero")
    return a / b

if __name__ == "__main__":
    print("Sample Application Running")
    print(f"Addition: 5 + 3 = {add_numbers(5, 3)}")
    print(f"Multiplication: 5 * 3 = {multiply_numbers(5, 3)}")
    print(f"Division: 15 / 3 = {divide_numbers(15, 3)}")
