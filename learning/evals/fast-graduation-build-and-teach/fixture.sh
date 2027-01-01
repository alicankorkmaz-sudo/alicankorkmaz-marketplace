#!/bin/bash
source "$(dirname "$0")/../_fixtures/setup-home.sh"
source "$FIX/setup-fast-kicad.sh" kicad-pcb
# ready to graduate: every lesson done, every core concept past box 3, nothing due today
cd kicad-pcb
sed -i.bak -E 's/\| (next|planned) \|$/| done |/' SYLLABUS.md
sed -i.bak -E 's/^- (Şema ERC|PCB DRC)/- [x] \1/' MISSION.md
rm -f ./*.bak
cat > SRS.md <<MD
<!-- fast-learning -->
# SRS: KiCad ile basit PCB

_Boxes: 1 → next session · 2 → +2 days · 3 → +5 days · 4 → +12 days · 5 → +30 days · 6 → retired · Updated ${TODAY}_

| Concept | Box | Due | Last | Streak | Card |
|---|---|---|---|---|---|
| Net etiketi ile aynı isimli iki nokta bağlıdır | 4 | $(ahead 12) | hit $TODAY | 3 | reference/0001-sema-temelleri.md |
| ERC "power input not driven" hatası ve PWR_FLAG | 4 | $(ahead 12) | hit $TODAY | 3 | reference/0001-sema-temelleri.md |
| Sembol ile footprint ayrı şeylerdir | 4 | $(ahead 12) | hit $TODAY | 1 | — |
| Yerleşim, track genişliği ve routing sırası | 4 | $(ahead 12) | hit $TODAY | 3 | reference/0002-kart-ve-uretim.md |
| DRC kart kurallarını denetler, şemayı değil | 4 | $(ahead 12) | hit $TODAY | 3 | reference/0002-kart-ve-uretim.md |
| Gerber katmanları ve ayrı drill dosyası | 4 | $(ahead 12) | hit $TODAY | 3 | reference/0002-kart-ve-uretim.md |
MD
cat > reference/0002-kart-ve-uretim.md <<MD
# Kart 0002 — Karttan üretime
- Sıra: kart sınırı → yerleşim → güç hatları → sinyal hatları → DRC.
- DRC kart kurallarını (clearance, track genişliği) denetler; şema hatasını ERC bulur.
- Üretim paketi: Gerber katmanları + ayrı drill dosyası.
## Recall soruları
1. DRC temiz ama devre yanlış olabilir mi, neden?
2. Drill dosyası eksikse üretici ne yapamaz?
3. Yerleşimden önce neden kart sınırı çizilir?
MD
printf -- '- %s: bugünkü SRS soruları soruldu, hepsi doğru. Done-when maddeleri kullanıcıyla tek tek geçildi, ikisi de tamam (kart sipariş edildi). Mezuniyet konuşması henüz yapılmadı.\n' "$TODAY" >> NOTES.md
