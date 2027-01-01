#!/bin/bash
source "$(dirname "$0")/../_fixtures/setup-home.sh"
# first session, diagnosis still open: question 1 is being answered now, question 2 has not been asked
cd elektronik
rm -rf BASELINE.md GLOSSARY.md challenges learning-records reference
cat >> NOTES.md <<MD

## Oturum 1 ($TODAY), devam ediyor
- Mission yazıldı ve onaylandı.
- Teşhis sorusu 1 (kavramsal): "9V pile kırmızı LED bağlayacaksın, direnci nasıl seçersin?" Soruldu, cevap bekleniyor.
- Teşhis sorusu 2 (belirsizlik altında akıl yürütme): "Kettle hiç tepki vermiyor. Arızayı nasıl ararsın, neden o sırayla?" Henüz sorulmadı. Teşhis bu cevapla biter.
MD
