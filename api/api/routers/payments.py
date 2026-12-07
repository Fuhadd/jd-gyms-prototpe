"""Payments and receipts. Screens: Payments, PaymentMethod, PaymentFailed."""

from __future__ import annotations

from datetime import date
from typing import Literal

from fastapi import APIRouter
from fastapi.responses import Response
from fpdf import FPDF
from pydantic import Field
from sqlmodel import select

from .. import clock
from ..dates import nice_date
from ..errors import not_found, responses
from ..models import Member, Payment, PaymentMethod
from ..schemas_common import ApiModel, Money, money
from ..security import CurrentDep, SessionDep
from ..services import billing
from ..services.access import membership_for
from ..services.validation import check_card
from .membership import FailedPayment, membership_out

router = APIRouter(tags=["Payments"])


class MethodOut(ApiModel):
    kind: str = Field(examples=["card"], description="card | apple_pay | google_pay | direct_debit")
    label: str = Field(examples=["Visa •••• 4821"])
    brand: str | None = Field(examples=["Visa"])
    last4: str | None = Field(examples=["4821"])
    expiry_label: str | None = Field(examples=["08/28"])


def method_out(pm: PaymentMethod | None) -> MethodOut:
    if pm is None:
        return MethodOut(
            kind="none", label="No payment method", brand=None, last4=None, expiry_label=None
        )
    label = {
        "apple_pay": "Apple Pay",
        "google_pay": "Google Pay",
        "direct_debit": "Direct Debit",
    }.get(pm.kind, f"{pm.brand} •••• {pm.last4}")
    expiry = f"{pm.exp_month:02d}/{pm.exp_year % 100:02d}" if pm.exp_month and pm.exp_year else None
    return MethodOut(kind=pm.kind, label=label, brand=pm.brand, last4=pm.last4, expiry_label=expiry)


class PaymentRow(ApiModel):
    id: int = Field(examples=[88])
    taken_on: date = Field(examples=["2026-12-01"])
    date_label: str = Field(examples=["1 December"])
    status: str = Field(examples=["paid"], description="paid | refunded | failed")
    status_label: str = Field(examples=["Paid"])
    amount: Money = Field(description="Positive display (with +) for money back to the member.")
    money_back: bool = Field(examples=[False])
    description: str = Field(examples=["PLUS+ monthly"])


def payment_row(p: Payment) -> PaymentRow:
    if p.status == "refunded":
        label = f"Refunded · {p.note}" if p.note else "Refunded"
        amount = money(p.amount_pence, signed=True)
    elif p.status == "failed":
        label, amount = "Didn't go through", money(p.amount_pence)
    else:
        label, amount = "Paid", money(p.amount_pence)
    return PaymentRow(
        id=p.id or 0,
        taken_on=p.taken_on,
        date_label=nice_date(p.taken_on),
        status=p.status,
        status_label=label,
        amount=amount,
        money_back=p.status == "refunded",
        description=p.description,
    )


class PaymentsOut(ApiModel):
    next_payment: Money | None
    next_payment_date: date | None
    next_payment_date_label: str | None = Field(examples=["1 January"])
    next_payment_note: str | None = Field(
        default=None, examples=["Nothing more to pay"], description="Shown instead when none."
    )
    method: MethodOut
    history: list[PaymentRow]
    failed: FailedPayment | None = None


def _history(session, member: Member) -> list[Payment]:
    return list(
        session.exec(
            select(Payment)
            .where(Payment.member_id == member.id)
            .order_by(Payment.taken_on.desc(), Payment.id.desc())  # type: ignore[attr-defined]
        ).all()
    )


@router.get(
    "/payments",
    response_model=PaymentsOut,
    summary="Payments and receipts",
    description="Next payment, how the member pays, payment history (newest first; refunds "
    "show as money back) and any failed payment. Screens: Payments, PaymentFailed.",
    responses=responses(401),
)
def payments(cur: CurrentDep, session: SessionDep):
    mo = membership_out(session, cur.member)
    pm = session.exec(select(PaymentMethod).where(PaymentMethod.member_id == cur.member.id)).first()
    note = None
    if mo.next_payment_date is None:
        note = "Nothing more to pay"
    return PaymentsOut(
        next_payment=mo.price if mo.next_payment_date else None,
        next_payment_date=mo.next_payment_date,
        next_payment_date_label=nice_date(mo.next_payment_date) if mo.next_payment_date else None,
        next_payment_note=note,
        method=method_out(pm),
        history=[payment_row(p) for p in _history(session, cur.member)],
        failed=mo.payment_failed,
    )


def _latin(text: str) -> str:
    return (
        text.replace("•", "*")
        .replace("–", "-")
        .replace("’", "'")
        .encode("latin-1", "replace")
        .decode("latin-1")
    )


def receipt_pdf(member: Member, p: Payment) -> bytes:
    pdf = FPDF(format=(148, 210))
    pdf.add_page()
    pdf.set_auto_page_break(True, 15)
    pdf.set_font("Helvetica", "B", 18)
    pdf.cell(0, 10, "JD Gyms Concept", new_x="LMARGIN", new_y="NEXT")
    pdf.set_font("Helvetica", "", 9)
    pdf.cell(
        0,
        5,
        "Unofficial concept, not affiliated with JD Gyms. Placeholder data.",
        new_x="LMARGIN",
        new_y="NEXT",
    )
    pdf.ln(6)
    pdf.set_font("Helvetica", "B", 14)
    title = "Refund" if p.status == "refunded" else "Receipt"
    pdf.cell(0, 8, title, new_x="LMARGIN", new_y="NEXT")
    pdf.set_font("Helvetica", "", 11)
    rows = [
        ("Receipt number", f"R-{p.id:06d}"),
        ("Member", member.full_name),
        ("Member number", member.member_number),
        ("Date", nice_date(p.taken_on, year=True)),
        ("For", p.description),
        ("Paid with", p.method_label),
        ("Status", payment_row(p).status_label),
        ("Amount", money(p.amount_pence, signed=p.status == "refunded").display),
    ]
    for k, v in rows:
        pdf.set_font("Helvetica", "", 11)
        pdf.cell(45, 8, _latin(k))
        pdf.set_font("Helvetica", "B", 11)
        pdf.cell(0, 8, _latin(v), new_x="LMARGIN", new_y="NEXT")
    pdf.ln(6)
    pdf.set_font("Helvetica", "", 8)
    pdf.multi_cell(0, 4, _latin(f"Generated {clock.today():%d %b %Y}. No real money was taken."))
    return bytes(pdf.output())


@router.get(
    "/payments/{payment_id}/receipt",
    response_class=Response,
    summary="Receipt PDF",
    description="A PDF receipt for one payment (or refund). The app saves it and opens the "
    "share sheet. Screen: Payments.",
    responses={
        200: {"content": {"application/pdf": {}}, "description": "PDF"},
        **responses(401, 404),
    },
)
def receipt(payment_id: int, cur: CurrentDep, session: SessionDep):
    p = session.get(Payment, payment_id)
    if p is None or p.member_id != cur.member.id:
        raise not_found("Payment")
    return Response(
        content=receipt_pdf(cur.member, p),
        media_type="application/pdf",
        headers={"Content-Disposition": f'attachment; filename="receipt-{p.taken_on}.pdf"'},
    )


@router.get(
    "/payment-method",
    response_model=MethodOut,
    summary="Payment method",
    description="How the member pays. Never includes a full card number. Screen: PaymentMethod.",
    responses=responses(401),
)
def get_method(cur: CurrentDep, session: SessionDep):
    pm = session.exec(select(PaymentMethod).where(PaymentMethod.member_id == cur.member.id)).first()
    return method_out(pm)


class MethodUpdate(ApiModel):
    kind: Literal["card", "apple_pay", "google_pay", "direct_debit"] = Field(examples=["card"])
    card_number: str | None = Field(default=None, examples=["4242 4242 4242 4242"])
    exp_month: int | None = Field(default=None, examples=[8])
    exp_year: int | None = Field(default=None, examples=[29])
    cvc: str | None = Field(default=None, examples=["123"])


@router.put(
    "/payment-method",
    response_model=MethodOut,
    summary="Change payment method",
    description="Simulated. A new card is checked (Luhn, expiry, CVC) and only brand, last four "
    "digits and expiry are kept; the CVC is never stored. In production the card form would "
    "talk to the payment provider directly. Screen: PaymentMethod.",
    responses=responses(401, 402, 422),
)
def put_method(body: MethodUpdate, cur: CurrentDep, session: SessionDep):
    pm = session.exec(select(PaymentMethod).where(PaymentMethod.member_id == cur.member.id)).first()
    if pm is None:
        pm = PaymentMethod(member_id=cur.member.id or 0, kind=body.kind)
    pm.kind = body.kind
    if body.kind == "card":
        brand, last4 = check_card(
            body.card_number or "", body.exp_month or 0, body.exp_year or 0, body.cvc or ""
        )
        pm.brand, pm.last4 = brand, last4
        pm.exp_month = body.exp_month
        pm.exp_year = (body.exp_year or 0) + (2000 if (body.exp_year or 0) < 100 else 0)
    else:
        pm.brand = pm.last4 = None
        pm.exp_month = pm.exp_year = None
    session.add(pm)
    session.commit()
    return method_out(pm)


class RetryResponse(ApiModel):
    paid: PaymentRow
    message: str = Field(examples=["Payment taken. You're all sorted."])


@router.post(
    "/payments/retry",
    response_model=RetryResponse,
    summary="Try a failed payment again",
    description="Retries the failed payment with the current method (simulated, succeeds). "
    "Error: `nothing_to_retry` (409). Screen: PaymentFailed.",
    responses=responses(401, 409),
)
def retry(cur: CurrentDep, session: SessionDep):
    ms = membership_for(session, cur.member.id or 0)
    if ms is None:
        raise not_found("Membership")
    pm = session.exec(select(PaymentMethod).where(PaymentMethod.member_id == cur.member.id)).first()
    paid = billing.retry_failed(session, ms, method_out(pm).label)
    return RetryResponse(paid=payment_row(paid), message="Payment taken. You're all sorted.")
