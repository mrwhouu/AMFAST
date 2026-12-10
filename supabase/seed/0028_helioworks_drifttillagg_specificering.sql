-- Helioworks Slottsbacken AB (851-1004) har bett oss specificera drifttilläggen
-- (el, värme, kyla) separat på fakturan istället för att klumpa ihop dem i en
-- enda "Övrigt"-post, för sin egen redovisning/uppföljning. Beloppen nedan är
-- härledda från deras senaste Savills-faktura (2026-08, månadsvis):
--   El 10 111 kr/mån × 12 = 121 332 kr/år
--   Kyla 14 778 kr/mån × 12 = 177 336 kr/år
--   Värme 21 778 kr/mån × 12 = 261 336 kr/år
--   Summa: 560 004 kr/år (vs. nuvarande ovrigt_ar 560 012 kr — ca 8 kr avrundningsskillnad,
--   rimligt då referensen bara är en enskild månad gånger 12).
--
-- ovrigt_ar nollställs på 851-1004 så beloppet inte dubbelräknas (en gång som
-- klumpsumma, en gång itemiserat) — appens avi-byggare (AviseringView.tsx)
-- lägger nu ut varje drifttillägg som en egen rad på fakturan.
--
-- 851-1007 och 851-1008 (samma hyresgäst, andra objekt) hade inga separata
-- el/värme/kyla-poster i referensfakturan — orörda.

insert into public.objekt_drifttillagg (objekt_id, typ, belopp_ar, indexklausul)
select id, 'El', 121332, false from public.objekt where objektnummer = '851-1004'
union all
select id, 'Kyla', 177336, false from public.objekt where objektnummer = '851-1004'
union all
select id, 'Värme', 261336, false from public.objekt where objektnummer = '851-1004';

update public.objekt
set ovrigt_ar = 0
where objektnummer = '851-1004';
