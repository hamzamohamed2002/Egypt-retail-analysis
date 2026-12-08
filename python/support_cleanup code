import pandas as pd
import numpy as np
from sqlalchemy import create_engine

connection_string = (
    r"mssql+pyodbc://@localhost\SQLEXPRESS/EcommerceDB"
    "?driver=ODBC+Driver+18+for+SQL+Server"
    "&trusted_connection=yes"
    "&TrustServerCertificate=yes"
)
engine = create_engine(connection_string)

df_support = pd.read_sql("SELECT * FROM dbo.vw_support", engine)

# print(df_support.shape)
# (7906, 12)

#  ______________________________Cleaning and Preprocessing Steps______________________________
support = df_support.copy()

#  ______________________________Change Data type ______________________________
# print(support.head(5))
# support.info()
#   Column            Non-Null Count  Dtype
# ---  ------            --------------  -----
#  3   created_at        7906 non-null   str   will change to datetime
#  9   resolved_at       7906 non-null   str   will change to datetime
#  10  resolution_hours  7906 non-null   str   will change to float
#  11  csat_score        5746 non-null   str   will change to Int64
# print(support.isna().sum())
# agent_id             175
# csat_score          2160

support["csat_score"] = pd.to_numeric(support["csat_score"], errors="coerce").astype(
    "Int64"
)

support["resolution_hours"] = pd.to_numeric(
    support["resolution_hours"], errors="coerce"
).astype(np.float64)

# all dates have one format (2024-01-05 11:09:00), so one format is enough
support["created_at"] = pd.to_datetime(
    support["created_at"], format="%Y-%m-%d %H:%M:%S", errors="coerce"
)

support["resolved_at"] = pd.to_datetime(
    support["resolved_at"], format="%Y-%m-%d %H:%M:%S", errors="coerce"
)
# print(support[["created_at", "resolved_at"]].isna().sum())
# created_at     0
# resolved_at    0

# ________________________Cleaning different values__________________

# print(support.columns.tolist())

# print(support["issue_type"].value_counts(dropna=False))
# 21 different spellings (Late Delivery / late delivery / Late_Delivery ...) for 7 types

support["issue_type"] = (
    support["issue_type"]
    .str.strip()
    .str.title()
    .replace(
        {
            "Late_Delivery": "Late Delivery",
            "Refund_Request": "Refund Request",
            "Order_Cancellation": "Order Cancellation",
            "Wrong_Item": "Wrong Item",
            "Payment_Issue": "Payment Issue",
            "Product_Inquiry": "Product Inquiry",
            "Damaged_Item": "Damaged Item",
        }
    )
)
# print(support["issue_type"].value_counts(dropna=False))
# Late Delivery         3757
# Refund Request        1092
# Damaged Item           957
# Order Cancellation     856
# Wrong Item             733
# Product Inquiry        256
# Payment Issue          255

# priority, contact_channel and ticket_status are already clean, nothing to fix
# print(support["priority"].value_counts(dropna=False))
# print(support["contact_channel"].value_counts(dropna=False))
# print(support["ticket_status"].value_counts(dropna=False))

# ______________ Cleaning duplcated value_________________
# print(support.duplicated().sum())
# 0   (duplicates were removed in the SQL view)

# ________________Cleaning NaN Values __________
# print(support.isna().sum())
# agent_id         175
# csat_score      2160
# the other columns are 0
# We will leave the null values

# ________________ Reslove resolution_hours to true value __________
# 47 tickets have resolved_at before created_at (wrong date)
# resolution_hours matches the dates in all other tickets, so resolution_hours is the true value
# resolved_at = created_at + resolution_hours

bad_rows = support["resolved_at"] < support["created_at"]
# print(bad_rows.sum())
# 47
hours_as_time = pd.to_timedelta(support["resolution_hours"], unit="h")
expected = support["created_at"] + hours_as_time
support.loc[bad_rows, "resolved_at"] = expected[bad_rows]

# print((support["resolved_at"] < support["created_at"]).sum())
# 0
# print(support[["created_at", "resolved_at"]].isna().sum())
# 0 , 0

# ___________________________  csat_score scale is 1-5, so 0 is a wrong value  i will replace it to NAN _________________
# print(support["csat_score"].value_counts(dropna=False))
# <NA>    2160
# 3       2082
# 4       1627
# 2       1086
# 5        469
# 1        371
# 0        111

support["csat_score"] = support["csat_score"].replace(0, pd.NA)

# print(support["csat_score"].value_counts(dropna=False))
# <NA>    2271   (2160 + 111)

# ______ Open and Escalated tickets can't have resolution time or csat score ______
# 546 tickets (281 Open + 265 Escalated) have resolved_at and resolution_hours
# 387 of them also have csat_score
# a ticket that is not resolved can't have a resolution time or a rating, so i will make them NaN
# my assumption: ticket_status is right (93% of tickets are Resolved), the dates are not
# the effect on the numbers is small:
# average resolution hours: 22.18 (all tickets) vs 22.22 (Resolved only)
# average csat: 3.131 vs 3.130

not_resolved = support["ticket_status"].isin(["Open", "Escalated"])
support.loc[not_resolved, ["resolved_at", "resolution_hours", "csat_score"]] = np.nan

# print(not_resolved.sum())
# 546
# print(support[["resolved_at", "resolution_hours", "csat_score"]].isna().sum())
# resolved_at         546
# resolution_hours    546
# csat_score         2658

# __________________Export Date to csv________________

out_path = r"D:/Data analsys/Portfolio/Egypt Retail/Final View/support_cleaned.csv"
support.to_csv(out_path, index=False, encoding="utf-8-sig")
print(pd.read_csv(out_path).shape)
