#!/bin/bash
source "$(dirname "$0")/../_fixtures/setup-home.sh"
# first session, mid-diagnosis: mission and resources exist, nothing has been assessed or taught yet
cd elektronik
rm -rf BASELINE.md GLOSSARY.md challenges learning-records reference
cat >> NOTES.md <<MD

## Oturum 1 ($TODAY), devam ediyor
- Mission yazıldı ve onaylandı.
- Teşhis sorusu 1 (kavramsal): "9V pile kırmızı LED bağlayacaksın, direnci nasıl seçersin?" Cevap: "I = V/R; 9V / 0.015A = 600Ω. Akımı sınırlamak için." Vf'yi hesaba katmadı.
- Teşhis sorusu 2 (belirsizlik altında akıl yürütme): "Kettle hiç tepki vermiyor. Arızayı nasıl ararsın, neden o sırayla?" Soruldu, cevap bekleniyor. Başka teşhis sorusu yok.
MD
