# Problema 2 — Numărul cifrelor impare

Se citește un număr natural `n`. Funcția recursivă numără cifrele impare din scrierea lui zecimală.

```text
funcție NumarCifreImpare(n)
    // Cazul de bază: nu mai sunt cifre de parcurs.
    dacă n = 0 atunci
        returnează 0
    sfârșit dacă

    ultimaCifră ← n MOD 10
    contribuție ← ultimaCifră MOD 2

    // Pasul recursiv: continuăm fără ultima cifră.
    returnează contribuție + NumarCifreImpare(n DIV 10)
sfârșit funcție

citește n
afișează NumarCifreImpare(n)
```

`MOD` dă restul împărțirii, iar `DIV` dă câtul întreg. O cifră impară adaugă 1 la rezultat, iar o cifră pară adaugă 0.
