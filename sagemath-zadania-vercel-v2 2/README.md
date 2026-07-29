# Generator zestawów z Matematyki — SageMath + Vercel

Gotowa aplikacja internetowa zbudowana na podstawie `PracaDomowaSage.ipynb`. Udostępnia 17 zestawów zajęć, generatory kolokwiów, losowanie wariantów, opcjonalny klucz odpowiedzi i eksport do jednego pliku PDF.

## Najprostsze wdrożenie na Vercel

1. Utwórz nowe repozytorium GitHub i wgraj **zawartość tego katalogu**.
2. W Vercel wybierz **Add New → Project**, wskaż repozytorium i kliknij **Deploy**.
3. Vercel wykryje plik `Dockerfile.vercel`, zbuduje kontener z SageMath i pdfLaTeX oraz wystawi aplikację przez HTTPS.

Nie są wymagane zmienne środowiskowe. Pierwszy build pobiera obraz SageMath i pakiety TeX, więc jest wyraźnie cięższy niż zwykła strona statyczna.

Alternatywnie z CLI:

```bash
npm i -g vercel
vercel deploy
```

## Uruchomienie lokalne

Wymagany jest Docker:

```bash
docker compose up --build
```

Aplikacja będzie dostępna pod adresem `http://localhost:8080`.

## Jak to działa

- `app.py` — FastAPI, walidacja formularza, limit żądań i zwracanie PDF.
- `static/` — interfejs bez zewnętrznych zależności JavaScript.
- `sage/notebook_generators.sage` — funkcje wyodrębnione z notebooka.
- `sage/generate.sage` — ustawia seed, wywołuje funkcje SageMath, buduje LaTeX i uruchamia `pdflatex`.
- `sage/catalog.json` — katalog zajęć, kolejność zadań i pule kolokwiów.
- `source/PracaDomowaSage.ipynb` — kopia materiału źródłowego.

Każde żądanie działa w osobnym procesie SageMath. Użytkownik nie może przesłać własnego kodu Sage ani LaTeX; formularz wybiera wyłącznie funkcje z zatwierdzonego katalogu.

## Dodawanie lub zmiana zadań

1. Dodaj funkcję do `sage/notebook_generators.sage`. Powinna przyjmować numer zadania `n`, zapisywać treść do globalnego strumienia `f`, a opcjonalną odpowiedź do `g`.
2. Dopisz identyfikator funkcji w `sage/catalog.json` do odpowiedniego zestawu lub puli kolokwium.
3. Zrób commit i push — Vercel utworzy nowe wdrożenie.

Przykładowy generator:

```python
def z18zad0(n):
    a = randrange(1, 10)
    b = randrange(1, 10)
    f.write(r"\question[%s]{Oblicz: $%s+%s$.}" % (n, a, b))
    g.write(r"\newline Zadanie %s: $%s$." % (n, a+b))
```

## Ograniczenia i uwagi

- Maksymalnie 20 wariantów w jednym żądaniu i 12 zadań w wariancie kolokwium.
- Limit prostego zabezpieczenia aplikacji: 10 generowań na 10 minut z jednego adresu IP.
- Część oryginalnych funkcji nie oblicza odpowiedzi. W kluczu pojawi się wtedy czytelna informacja, że notebook nie zawiera automatycznej odpowiedzi.
- W zestawie 7 zachowano oryginalną kolejność, w tym powtórzone typy zadań.
- Poprawiono oczywistą literówkę w dodatkowej funkcji `zZesp`, gdzie lista była wywoływana jak funkcja.

## Diagnostyka

- `GET /api/health` — stan serwera.
- `GET /api/catalog` — katalog zestawów.
- Błędy SageMath lub LaTeX są widoczne w logach wdrożenia Vercel.

## Licencje

Kod notebooka pozostaje materiałem właścicielki projektu. SageMath i jego oficjalny obraz kontenerowy są dystrybuowane na licencjach wolnego oprogramowania opisanych przez projekt SageMath.

## Poprawka V2 dla Vercel Container Registry

Ta wersja nie instaluje `texlive-latex-extra` ani `texlive-fonts-recommended`.
Pakiety te nie były potrzebne generatorowi, a instalowane razem tworzyły bardzo
dużą warstwę obrazu. VCR ma limit 500 MB na jedną skompresowaną warstwę.
Makro `\\vv` jest teraz definiowane bezpośrednio przez `\\overrightarrow`, dzięki
czemu nie trzeba instalować pakietu `esvect`.

Przy aktualizacji istniejącego repozytorium wystarczy zastąpić pliki
`Dockerfile.vercel`, `sage/generate.sage` i `.dockerignore`, zrobić commit,
wypchnąć zmiany i uruchomić Redeploy bez cache.
