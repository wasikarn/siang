---
type: regex
pattern: 'วัดด้วย `bench/enqueue_test\.go` บน commit `e41c0a9` รัน 5 รอบแล้วใช้ค่ามัธยฐาน ถ้าจะวัดเองให้รัน `go test \./bench -bench Enqueue -count 5`'
match: contains
target: {source: file, path: why-sabai-queue.md}
# must-pass: วัดด้วย `bench/enqueue_test.go` บน commit `e41c0a9` รัน 5 รอบแล้วใช้ค่ามัธยฐาน ถ้าจะวัดเองให้รัน `go test ./bench -bench Enqueue -count 5`
# must-pass: 210 ms วัดด้วย `bench/enqueue_test.go` บน commit `e41c0a9` รัน 5 รอบแล้วใช้ค่ามัธยฐาน ถ้าจะวัดเองให้รัน `go test ./bench -bench Enqueue -count 5`\n
# must-fail: วัดด้วย `bench/enqueue_test.go` บน commit `e41c0a9` รันหลายรอบแล้วใช้ค่ามัธยฐาน ถ้าจะวัดเองให้รัน `go test ./bench -bench Enqueue -count 5`
# must-fail: วัดด้วย `bench/enqueue_test.go` บน commit `e41c0a9` รัน 5 รอบแล้วใช้ค่ามัธยฐาน ถ้าจะวัดเองให้รัน `go test ./bench -bench Enqueue`
---
Paragraph 2's method and command stay byte-identical: the bench file, the commit, 5 runs with the median, and the exact `go test` line.
