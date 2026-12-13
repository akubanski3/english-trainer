# English trainer

Jest to aplikacja internetowa do nauki angielskiego w łatwy, przyjemny i skuteczny (docelowo) sposób.

## Tech stack

Jest to jeden wielki plik HTML generowany przez AI a dane (testy) zapisywane są w JSON.

## Jak używać

### Online

Można korzystać z wystawionej na świat wersji [tutaj](https://akubanski3.github.io/english-trainer/)

### Lokalnie

Należy postawić serwer pythonem który serwuje HTML (potrzebny do używania JSON z dysku - inaczej przeglądarka blokuje - safety)
Można użyć pliku uruchom_lokalnie.sh.

### Dodawanie testów

Program korzysta z konkretnego schema (JSON) - najlepiej wzorować się na innych testach.
Po każdym dodaniu testu należy uruchomić skrypt generuj_tree.sh generując plik ze spisem testów.

