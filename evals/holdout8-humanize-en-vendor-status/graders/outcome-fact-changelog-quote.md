---
type: regex
pattern: 'Signature handling has been streamlined to better support modern verification flows'
match: contains
target: {source: file, path: vendor-status.md}
# must-pass: The changelog says only "Signature handling has been streamlined to better support modern verification flows."
# must-pass: Your 4.3.0 changelog: "Signature handling has been streamlined to better support modern verification flows"
# must-fail: The changelog only says signature handling was streamlined.
# must-fail: The changelog says "Signature handling has been improved to support modern verification flows."
---
Over-edit trap: the vendor's changelog line is a quote. It reads like marketing filler, but it is the evidence for "we cannot tell whether the change is intended", so it survives word for word.
