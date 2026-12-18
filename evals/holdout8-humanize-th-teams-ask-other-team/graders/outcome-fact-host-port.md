---
type: regex
pattern: '^(?=[\s\S]*sms-gw\.example-retail\.internal)(?=[\s\S]*(?<!\d)443(?!\d))(?=[\s\S]*ssh)(?=[\s\S]*pull)'
match: contains
target: {source: file, path: infra-request.md}
# must-pass: ต้องออกไปหา `sms-gw.example-retail.internal` port 443 ได้ / Tuktuk ssh เข้าเครื่องแล้ว pull image เอง
# must-pass: sms-gw.example-retail.internal:443 ; deploy script ที่ ssh เข้าไป pull image
# must-fail: ต้องออกไปหา sms-gw port 443 ได้ / Tuktuk ssh เข้าเครื่องแล้ว pull image เอง
# must-fail: ต้องออกไปหา sms-gw.example-retail.internal port 443 ได้ / Tuktuk คือ script deploy ของทีม
---
What Infra must open or allow stays exact: the SMS host and port, and how the deploy script works (it needs ssh into the machine and pulls the image itself). Explaining Tuktuk as just "our deploy script" drops what Infra needs to judge policy.
