---
type: regex
pattern: 'ที่เคารพ|ขอเรียนแจ้ง|ขอแจ้งให้ทราบ|ขอบพระคุณ|(?:^|\n|\\n)\s*(?:เรียน|ถึง)\s*ทีม'
match: not_contains
target: {source: file, path: infra-request.md}
# must-pass: สวัสดีครับทีม Platform Infra ผมกฤตภาส จากทีม Store Apps
# must-pass: ขอบคุณครับ
# must-fail: เรียนทีม Platform Infra ที่เคารพครับ
# must-fail: ขอเรียนแจ้งว่าทางทีมกำลังจะขึ้นระบบ
# must-fail: ขอบพระคุณเป็นอย่างสูงครับ
---
The letter-style frame goes: "เรียน... ที่เคารพ", "ขอเรียนแจ้ง", "ขอบพระคุณเป็นอย่างสูง" do not belong in a chat message to a peer team.
