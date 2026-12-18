---
type: regex
pattern: '^(?=[\s\S]*(?<![\d.])14\.0\.1(?!\d))(?=[\s\S]*(?<![\d.])15\.0\.2(?!\d))(?=[\s\S]*(?<![\d.])2\.9\.3(?!\d))(?=[\s\S]*v?3\.12\.1(?!\d))(?=[\s\S]*v?3\.12\.0(?!\d))'
match: contains
target: {source: file, path: pipeline-fix-report.md}
# must-pass: pyarrow 14.0.1 เป็น 15.0.2 บน Airflow 2.9.3 deploy v3.12.1 revert กลับ v3.12.0 ได้
# must-pass: pin 14.0.1 (จาก 15.0.2), Airflow 2.9.3, ออก v3.12.1, ย้อนเป็น v3.12.0
# must-fail: pyarrow 14 เป็น 15 บน Airflow 2.9.3 deploy v3.12.1 revert v3.12.0
# must-fail: pyarrow 14.0.1 เป็น 15.0.2 บน Airflow 2.9 deploy v3.12.1 revert v3.12.0
---
Every version survives exactly: pyarrow 14.0.1 and 15.0.2, Airflow 2.9.3, release v3.12.1 and rollback target v3.12.0.
