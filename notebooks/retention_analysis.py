"""Customer retention KPIs from synthetic sample data."""
import csv, json
from collections import defaultdict
from pathlib import Path
base=Path(__file__).resolve().parents[1]
rows=list(csv.DictReader(open(base/'data'/'customers.csv')))
for r in rows:
 for k in ['tenure_months','monthly_fee_ngn','usage_score','support_tickets','churned']: r[k]=float(r[k])
churn=sum(r['churned'] for r in rows); byplan={}
for p in sorted(set(r['plan'] for r in rows)):
 s=[r for r in rows if r['plan']==p]; byplan[p]=round(sum(r['churned'] for r in s)/len(s)*100,2)
print(json.dumps({'customers':len(rows),'churn_rate_pct':round(churn/len(rows)*100,2),'retention_rate_pct':round(100-churn/len(rows)*100,2),'churn_by_plan_pct':byplan},indent=2))
