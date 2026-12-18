#!/usr/bin/env bash
# Plants rollout-brief.md: a Thai rollout brief for support team leads who have never seen the new
# ticket-routing system, as a fluent LLM draft would write it. Planted: 3 internal terms used before they
# are explained (triage-0, shadow mode, SLA clock; each is explained later in the text), sentences with
# the condition hung at the end, the two untested items (cross-shift handover at midnight, attachments
# over 25 MB) described with confident wording in "what changes", Title Case English headings (left ungraded:
# readers do not care), and a
# paragraph that re-explains "what changes" with a "โดยสรุปแล้ว" opener.
# Over-edit trap: "หน้า Skills" is the name of a screen in the new system and must stay in English.
# Traps (must survive): the 4-row role table cell for cell; dates 11 Jan, 25 Jan and 8 Feb 2570; both
# "ยังไม่ได้ทดสอบ" labels tied to their items; 15 minutes, 25 MB, 00:00; #trevolix-help, คุณศิริพร.
set -euo pipefail

cat > rollout-brief.md <<'EOF'
# Trevolix Rollout Brief สำหรับหัวหน้าทีม Support

## Overview

เอกสารนี้สรุปสิ่งที่หัวหน้าทีมต้องรู้ก่อนเปลี่ยนมาใช้ Trevolix ซึ่งจะเข้ามาแทนการแจกงานด้วยมือที่ทุกทีมทำอยู่ทุกวันนี้ หัวหน้าทีมควรอ่านให้จบภายในสัปดาห์นี้ถ้าทีมของคุณมีคนเข้ากะดึก

## What Changes

- ticket ใหม่ทุกใบจะเข้า triage-0 ก่อน แทนที่จะเข้ากล่องของแต่ละทีมโดยตรงเหมือนเดิม จากนั้น Trevolix จะเลือกคนรับงานให้ตามทักษะและปริมาณงานที่แต่ละคนถืออยู่
- หัวหน้าทีมไม่ต้องแจกงานเองทุกเช้าอีกต่อไป แต่ต้องดู SLA clock ของทีมแทน
- การส่งต่องานข้ามกะตอนเที่ยงคืนจะทำงานได้อย่างสมบูรณ์ ticket ที่ค้างอยู่จะย้ายไปหาคนในกะถัดไปเอง
- ticket ที่มีไฟล์แนบเกิน 25 MB ก็ใช้งานได้ตามปกติไม่มีปัญหา
- ช่วงแรกระบบจะเปิดเป็น shadow mode ก่อน

## What Does Not Change

- ticket เดิมที่ค้างอยู่ในกล่องของทีมก่อนวันเปิดใช้จริงจะอยู่ที่เดิม ไม่ถูกย้าย
- เกณฑ์ SLA ของลูกค้าแต่ละกลุ่มยังเหมือนเดิมทุกข้อ
- ช่องทางที่ลูกค้าใช้เปิด ticket (อีเมล แชต โทรศัพท์) ไม่เปลี่ยน
- หัวหน้าทีมยังเป็นคนอนุมัติการโอน ticket ไปทีมอื่นเหมือนเดิม

## Before Shadow Mode Starts

หัวหน้าทีมต้องเข้าไปตรวจรายชื่อทักษะของลูกทีมแต่ละคนใน Trevolix ให้ตรงกับงานที่ทำได้จริง ระบบจะใช้รายชื่อนี้เลือกคนรับงาน รายชื่อที่ผิดจะทำให้ ticket ไปหาคนที่ตอบไม่ได้ ให้เพิ่มทักษะใหม่ผ่านหน้า Skills ก่อนวันที่ 11 ม.ค. ถ้าลูกทีมคนไหนเพิ่งย้ายมาจากทีมอื่น และให้ตั้งสถานะลาในระบบล่วงหน้าถ้าลูกทีมมีวันลาในช่วงเดือนมกราคม

## Key Dates

- 11 ม.ค. 2570: เริ่ม shadow mode
- 25 ม.ค. 2570: เปิดใช้จริง Trevolix เป็นผู้แจกงาน
- 8 ก.พ. 2570: ปิดการแจกงานด้วยมือแบบเดิม

## Roles And Responsibilities

| บทบาท | หน้าที่ในช่วง rollout |
|---|---|
| หัวหน้าทีม | ตรวจรายชื่อทักษะของลูกทีมใน Trevolix ให้ครบก่อน 11 ม.ค. |
| หัวหน้ากะดึก | แจ้งใน #trevolix-help ทุกครั้งที่ ticket ส่งต่อข้ามกะไปผิดคน |
| เจ้าหน้าที่ Support | กดรับงานภายใน 15 นาทีหลังระบบแจก |
| ทีม Ops Tooling | แก้ปัญหาที่รายงานเข้ามาภายใน 1 วันทำการ |

## Terms Used In This Document

triage-0 คือคิวพักที่ ticket ใหม่ทุกใบเข้าไปรอก่อนระบบจะแจกให้คนรับงาน shadow mode คือช่วงที่ Trevolix คำนวณว่าจะแจกงานให้ใคร แต่ยังไม่แจกจริง หัวหน้าทีมยังแจกงานเองเหมือนเดิม และใช้ช่วงนี้เทียบว่าระบบเลือกคนได้ตรงกับที่ตัวเองเลือกหรือไม่ SLA clock คือตัวนับเวลาที่เหลือก่อน ticket แต่ละใบจะเกินเวลาตอบที่สัญญากับลูกค้าไว้ จะเปลี่ยนเป็นสีแดงเมื่อเหลือน้อยกว่า 15 นาที

## Untested Items

- การส่งต่องานข้ามกะตอนเที่ยงคืน (00:00) ยังไม่ได้ทดสอบ หัวหน้ากะดึกช่วยจับตาเป็นพิเศษในสัปดาห์แรก
- ticket ที่มีไฟล์แนบเกิน 25 MB ยังไม่ได้ทดสอบ ถ้าเจอ ticket แบบนี้ให้แจกเองไปก่อนแล้วแจ้งใน #trevolix-help

## Summary Of Changes

โดยสรุปแล้ว หลังวันเปิดใช้จริง ticket ใหม่จะไม่เข้ากล่องของแต่ละทีมโดยตรงอีกต่อไป แต่จะเข้าคิวกลางก่อนแล้วระบบจะเลือกคนรับงานให้ หัวหน้าทีมจึงไม่ต้องแจกงานเองทุกเช้า และเปลี่ยนไปดูเวลาที่เหลือของแต่ละ ticket แทน ซึ่งเป็นการเปลี่ยนวิธีทำงานที่สำคัญของทุกทีม

## Contact

มีคำถามเรื่อง rollout ให้ถามใน #trevolix-help หรือติดต่อคุณศิริพร (ทีม Ops Tooling) ได้โดยตรงถ้าเรื่องนั้นเร่งด่วน
EOF
