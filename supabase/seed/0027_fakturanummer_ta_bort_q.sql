-- Byter ut "Qn" mot bara "n" i redan skapade kvartalsfakturors fakturanummer
-- (och därmed referens vid betalning, som speglar fakturanumret), så att
-- gamla fakturor matchar det nya formatet periodString() nu genererar för
-- nya avier (se avisering.ts). Exempel: "851-1006-2027-Q1" -> "851-1006-2027-1".

update public.fakturor
set fakturanummer = regexp_replace(fakturanummer, '-Q([0-9])$', '-\1')
where fakturanummer ~ '-Q[0-9]$';
