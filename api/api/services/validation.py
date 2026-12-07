"""Field validation shared by Join, Personal details and Payment method."""

from __future__ import annotations

import re
from datetime import date

from .. import clock
from ..errors import ApiError

MIN_AGE = 16


def field_error(field: str, message: str) -> ApiError:
    return ApiError(422, "validation_error", message, {"fields": {field: message}})


def clean_name(value: str, field: str = "full_name") -> str:
    v = " ".join(value.split())
    if len(v) < 2 or not re.search(r"[A-Za-z]", v):
        raise field_error(field, "Enter your full name.")
    if len(v) > 80:
        raise field_error(field, "Name is too long.")
    return v


def clean_uk_mobile(value: str, field: str = "mobile") -> str:
    digits = re.sub(r"[\s()-]", "", value)
    if digits.startswith("+44"):
        digits = "0" + digits[3:]
    if not re.fullmatch(r"07\d{9}", digits):
        raise field_error(field, "Enter a UK mobile number, like 07700 900000.")
    return f"{digits[:5]} {digits[5:]}"


def check_dob(value: date, field: str = "date_of_birth") -> date:
    today = clock.today()
    if value >= today:
        raise field_error(field, "Enter a date in the past.")
    age = today.year - value.year - ((today.month, today.day) < (value.month, value.day))
    if age < MIN_AGE:
        raise field_error(field, f"You need to be {MIN_AGE} or over to join in the app.")
    if age > 110:
        raise field_error(field, "Check the year.")
    return value


def luhn_ok(number: str) -> bool:
    total = 0
    for i, ch in enumerate(reversed(number)):
        d = int(ch)
        if i % 2 == 1:
            d *= 2
            if d > 9:
                d -= 9
        total += d
    return total % 10 == 0


def check_card(number: str, exp_month: int, exp_year: int, cvc: str) -> tuple[str, str]:
    """Validate a card and return (brand, last4). The full number is never stored."""
    digits = re.sub(r"\D", "", number or "")
    if not 13 <= len(digits) <= 19 or not luhn_ok(digits):
        raise field_error("card_number", "Check the card number.")
    if exp_year < 100:
        exp_year += 2000
    today = clock.today()
    if not 1 <= exp_month <= 12 or (exp_year, exp_month) < (today.year, today.month):
        raise field_error("expiry", "Check the expiry date.")
    if not re.fullmatch(r"\d{3,4}", cvc or ""):
        raise field_error("cvc", "Check the security code.")
    brand = {"4": "Visa", "5": "Mastercard", "3": "Amex"}.get(digits[0], "Card")
    if digits.endswith("0002"):
        raise ApiError(402, "payment_declined", "Your bank declined this card. Try another.")
    return brand, digits[-4:]
