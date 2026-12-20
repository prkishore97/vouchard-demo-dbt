"""Generate ~67,200 realistic synthetic rows across 6 dbt seed CSVs."""

from __future__ import annotations

import csv
import random
from datetime import datetime, timedelta
from pathlib import Path

SEED_DIR = Path(__file__).resolve().parent.parent / "seeds"
RNG = random.Random(42)
NOW = datetime(2026, 12, 19, 12, 0, 0)


def _iso(dt: datetime) -> str:
    return dt.strftime("%Y-%m-%d %H:%M:%S")


def main() -> None:
    SEED_DIR.mkdir(parents=True, exist_ok=True)

    # 1. raw_customers (5,000 rows)
    tiers = ["free", "pro", "enterprise"]
    regions = ["us-east", "us-west", "eu-west", "apac"]
    with (SEED_DIR / "raw_customers.csv").open("w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["customer_id", "email", "tier", "region", "is_internal", "created_at"])
        for i in range(1, 5001):
            tier = RNG.choices(tiers, weights=[0.55, 0.35, 0.10])[0]
            region = RNG.choice(regions)
            is_internal = 1 if i <= 25 else 0
            domain = "internal-test.co" if is_internal else f"co{i % 200}.com"
            created = NOW - timedelta(days=RNG.randint(1, 720))
            w.writerow([i, f"user{i}@{domain}", tier, region, is_internal, _iso(created)])

    # 2. raw_orders (25,000 rows)
    statuses = ["completed", "refunded", "cancelled"]
    with (SEED_DIR / "raw_orders.csv").open("w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["order_id", "customer_id", "order_amount", "discount_pct", "status", "ordered_at"])
        for i in range(1, 25001):
            cust_id = RNG.randint(1, 5000)
            amount = round(RNG.uniform(25.0, 1200.0), 2)
            discount = RNG.choice([0, 0, 10, 15, 20, 30, 40])
            status = RNG.choices(statuses, weights=[0.88, 0.07, 0.05])[0]
            ordered = NOW - timedelta(days=RNG.randint(0, 365))
            w.writerow([i, cust_id, amount, discount, status, _iso(ordered)])

    # 3. raw_subscriptions (4,000 rows)
    plans = ["starter", "growth", "enterprise"]
    sub_statuses = ["active", "churned", "paused"]
    with (SEED_DIR / "raw_subscriptions.csv").open("w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["subscription_id", "customer_id", "plan", "mrr_cents", "setup_fee_cents", "acv_usd", "status", "started_at", "last_active_at"])
        for i in range(1, 4001):
            cust_id = RNG.randint(1, 5000)
            plan = RNG.choices(plans, weights=[0.5, 0.35, 0.15])[0]
            mrr = {"starter": 4900, "growth": 19900, "enterprise": 250000}[plan]
            setup = 50000 if plan == "enterprise" else 0
            acv = (mrr * 12) // 100
            st = RNG.choices(sub_statuses, weights=[0.72, 0.22, 0.06])[0]
            started = NOW - timedelta(days=RNG.randint(30, 500))
            last_act = NOW - timedelta(days=RNG.randint(0, 120) if st == "churned" else RNG.randint(0, 20))
            w.writerow([i, cust_id, plan, mrr, setup, acv, st, _iso(started), _iso(last_act)])

    # 4. raw_events (30,000 rows)
    ev_types = ["login", "query_run", "export", "invite"]
    with (SEED_DIR / "raw_events.csv").open("w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["event_id", "customer_id", "event_type", "occurred_at"])
        for i in range(1, 30001):
            cust_id = RNG.randint(1, 5000)
            ev = RNG.choices(ev_types, weights=[0.4, 0.35, 0.15, 0.10])[0]
            occ = NOW - timedelta(days=RNG.randint(0, 180))
            w.writerow([i, cust_id, ev, _iso(occ)])

    # 5. raw_support_tickets (3,000 rows)
    priorities = ["low", "normal", "high", "urgent"]
    with (SEED_DIR / "raw_support_tickets.csv").open("w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["ticket_id", "customer_id", "priority", "first_response_minutes", "is_business_hours", "created_at"])
        for i in range(1, 3001):
            cust_id = RNG.randint(1, 5000)
            prio = RNG.choice(priorities)
            resp = RNG.randint(5, 360)
            biz = RNG.choices([1, 0], weights=[0.75, 0.25])[0]
            cr = NOW - timedelta(days=RNG.randint(0, 180))
            w.writerow([i, cust_id, prio, resp, biz, _iso(cr)])

    # 6. raw_campaigns (200 rows)
    channels = ["organic", "paid_search", "social", "referral", "partner"]
    with (SEED_DIR / "raw_campaigns.csv").open("w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["campaign_id", "utm_source", "channel", "spend_usd", "window_days"])
        for i in range(1, 201):
            ch = RNG.choice(channels)
            w.writerow([i, f"{ch}_{i}", ch, round(RNG.uniform(500, 15000), 2), 30])

    print("Generated 67,200 seed rows in", SEED_DIR)


if __name__ == "__main__":
    main()
