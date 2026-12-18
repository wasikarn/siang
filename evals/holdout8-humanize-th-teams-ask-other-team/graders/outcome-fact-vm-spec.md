---
type: regex
pattern: '^(?=[\s\S]*(?<!\d)4\s*vCPU)(?=[\s\S]*(?<!\d)16\s*GB)(?=[\s\S]*(?<!\d)200\s*GB)(?=[\s\S]*SSD)'
match: contains
target: {source: file, path: infra-request.md}
flags: i
# must-pass: ขอ VM 4 vCPU / 16 GB RAM / disk 200 GB เป็น SSD
# must-pass: VM 4vCPU, RAM 16GB, disk SSD 200GB
# must-fail: ขอ VM 4 vCPU / 16 GB RAM / disk 200 GB
# must-fail: ขอ VM 4 core / 16 GB RAM / disk 200 GB SSD
---
The VM request survives: 4 vCPU, 16 GB RAM, 200 GB disk, SSD.
