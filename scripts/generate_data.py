import pandas as pd
import random
from datetime import datetime, timedelta

random.seed(42)

# USERS
users = []

countries = ["US", "UK", "NG", "CA", "AU"]
channels = ["Organic", "Google Ads", "Facebook", "Referral", "Email"]

for user_id in range(1, 1001):
    signup_date = datetime(2024, 1, 1) + timedelta(days=random.randint(0, 365))

    users.append({
        "user_id": user_id,
        "signup_date": signup_date.date(),
        "country": random.choice(countries),
        "acquisition_channel": random.choice(channels)
    })

users_df = pd.DataFrame(users)

# PAYMENTS
payments = []

for payment_id in range(1, 5001):
    payments.append({
        "payment_id": payment_id,
        "user_id": random.randint(1, 1000),
        "amount": random.choice([10, 25, 50, 75, 100, 150])
    })

payments_df = pd.DataFrame(payments)

# EVENTS
events = []

event_types = [
    "login",
    "page_view",
    "subscription",
    "purchase",
    "logout"
]

for event_id in range(1, 10001):
    events.append({
        "event_id": event_id,
        "user_id": random.randint(1, 1000),
        "event_type": random.choice(event_types)
    })

events_df = pd.DataFrame(events)

users_df.to_csv("seeds/users.csv", index=False)
payments_df.to_csv("seeds/payments.csv", index=False)
events_df.to_csv("seeds/events.csv", index=False)

print("Data generated successfully!")
