# SQL access review

**Question** Which existing permissions need an owner's attention?

Compare five grants with a staff roster and team policy. A left join preserves grants with missing staff records. An inner join on staff would silently omit ID 99.

| Finding | Recommended follow-up |
| --- | --- |
| Ben is inactive but retains Payroll access | Confirm offboarding status and request removal if confirmed. |
| Kim works in Finance and has SIEM access | Check for a documented exception and its expiration date. |
| Payroll grant 99 has no matching employee | Reconcile the roster with the identity directory and identify the owner. |

Ada and Sam match the SOC policy. The report makes no permission changes. The exercise assumes a complete policy table and one team per person. Temporary exceptions require separate review.

**Try it** Replace the first LEFT JOIN with INNER JOIN in a copy of the query. Which case disappears and why would that matter during offboarding?

## Run locally

This independent portfolio lab uses fictional data. Python 3.10+ includes everything needed. From the repository folder run the following commands (use python3 on macOS).

~~~sh
python review.py
python -m unittest -v
~~~

Compare the printed CSV with [the expected output](results.csv). The script leaves the original data unchanged.
