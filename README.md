# Projekt z SQL – Analýza mezd a cen potravin v ČR

**Autor:** Martin Mareš  

Cílem projektu je analyzovat vývoj mezd, cen potravin a vliv makroekonomických ukazatelů v České republice v letech 2006–2018.  
Výsledky vycházejí ze dvou vytvořených tabulek:

- `t_martin_mares_project_sql_primary_final`
- `t_martin_mares_project_sql_secondary_final`

Na základě těchto tabulek byly pomocí SQL dotazů zodpovězeny následující výzkumné otázky.

---

# Výzkumné otázky a výsledky

---

## Q1: Rostou v průběhu let mzdy ve všech odvětvích, nebo v některých klesají?

### Použitý přístup
Byly vypočteny průměrné mzdy za jednotlivá odvětví a roky. Pomocí meziročního porovnání bylo určeno, zda mzda:

- rostla  
- klesala  
- stagnovala  

Výsledky jsou hodnoceny **meziročně**, nikoliv pouze porovnáním prvního a posledního roku.

### Zjištění

- V dlouhodobém horizontu (2006–2018) **mzdy vzrostly ve všech sledovaných odvětvích**.
- Při meziročním pohledu však:
  - v některých letech došlo k **poklesu mezd u více odvětví současně**,
  - zejména kolem let **2009–2013**, což souvisí s ekonomickou krizí.

### Meziroční rozpad

- **Rok s největším počtem poklesů mezd:** 2013  
- Poklesy se týkaly zejména odvětví:
  - stavebnictví  
  - průmysl  
  - obchod a služby  

### Extrémy mezd

- **Nejvyšší průměrné mzdy:**  
  **Informační a komunikační činnosti** (cca 56 000 Kč)

- **Nejnižší průměrné mzdy:**  
  **Ubytování a stravování** (cca 11 600 Kč)

### Závěr Q1

- Mzdy nerostly rovnoměrně každý rok.
- Existovala období, kdy mzdy v řadě odvětví meziročně klesaly.
- Přesto v celém sledovaném období došlo ke zvýšení mezd ve všech odvětvích.

---

## Q2: Kolik je možné si koupit litrů mléka a kilogramů chleba za první a poslední srovnatelné období?

### Použitý přístup

Byla porovnána:

- průměrná mzda,
- minimální a maximální mzda,
- průměrná cena mléka a chleba

v prvním (2006) a posledním (2018) dostupném roce.

Výsledkem je počet kilogramů chleba a litrů mléka, které si může člověk koupit za jednu měsíční mzdu.

### Výsledky

#### Rok 2006

| Potravina | Průměrná mzda | Nejnižší mzda | Nejvyšší mzda |
|----------|----------------|----------------|----------------|
| Chléb | 1313 kg | 724 kg | 2483 kg |
| Mléko | 1466 l | 808 l | 2772 l |

#### Rok 2018

| Potravina | Průměrná mzda | Nejnižší mzda | Nejvyšší mzda |
|----------|----------------|----------------|----------------|
| Chléb | 1365 kg | 795 kg | 2340 kg |
| Mléko | 1670 l | 972 l | 2862 l |

### Interpretace

- U obou sledovaných potravin došlo ke zvýšení množství, které je možné si za mzdu koupit.
- Nejvýraznější nárůst je patrný u mléka.
- Rozdíl mezi nejnižší a nejvyšší mzdou je velmi výrazný a ukazuje významné rozdíly v kupní síle obyvatel.

### Závěr Q2

Kupní síla mezd se v období 2006–2018 zvýšila.

Přestože ceny potravin rostly, růst mezd byl rychlejší, což vedlo k tomu, že si lidé mohli v roce 2018 za svou mzdu koupit více základních potravin než v roce 2006.


---

## Q3: Která kategorie potravin zdražuje nejpomaleji?

### Použitý přístup

Byl vypočten průměrný meziroční procentuální růst cen pro každou potravinovou kategorii.

Výsledky byly zaokrouhleny na dvě desetinná místa.

### Výsledek

- **Nejpomaleji zdražující kategorie:**  
  **Cukr krystalový**

- Průměrná meziroční změna ceny:  
  **−0,09 %**

To znamená, že cukr v dlouhodobém průměru **mírně zlevňoval**.

### Závěr Q3

- Ne všechny potraviny zdražují.
- U některých položek dochází ke stagnaci nebo dokonce k poklesu cen.

---

## Q4: Existuje rok, kdy ceny potravin rostly výrazně rychleji než mzdy (více než 10 %)?

### Použitý přístup

Byl porovnán:

- meziroční růst cen potravin
- meziroční růst mezd

a sledován jejich rozdíl.

### Výsledky

V žádném sledovaném roce **nepřesáhl rozdíl 10 %**.

Nejvyšší rozdíl byl zaznamenán v roce:

- **2013**
  - ceny potravin: +5,55 %
  - mzdy: −1,56 %
  - rozdíl: cca **7,11 %**

### Závěr Q4

- V žádném roce ceny potravin nerostly o více než 10 % rychleji než mzdy.
- Nejblíže této hranici byl rok 2013, kdy mzdy dokonce klesaly.

---

## Q5: Má výška HDP vliv na mzdy a ceny potravin?

### Použitý přístup

Byl porovnán vývoj:

- HDP České republiky
- průměrné mzdy
- průměrné ceny potravin

ve stejných letech.

### Pozorování

- V letech silného růstu HDP (např. 2015–2017):
  - docházelo k výraznému růstu mezd,
  - ceny potravin rostly pomaleji než mzdy.

- V období poklesu HDP (2009):
  - růst mezd zpomalil,
  - ceny potravin stagnovaly nebo klesaly.

### Závěr Q5

- Mezi HDP a mzdami existuje **pozitivní vztah**.
- Vliv HDP se však:
  - neprojevuje vždy okamžitě,
  - často se projeví až s časovým zpožděním.
- Vztah k cenám potravin je slabší než k mzdám.

---

# Poznámky k datům

- Některé hodnoty obsahují **NULL**, zejména:
  - ceny potravin v některých letech,
  - neúplná data u vybraných odvětví.
- Ne všechna odvětví jsou zastoupena ve všech letech.
- Výsledky proto hodnotí **dlouhodobé trendy**, nikoliv absolutní přesné částky.

---

# Závěrečné shrnutí

- Mzdy v ČR dlouhodobě rostou, ale v jednotlivých letech mohou i klesat.
- Kupní síla obyvatel se ve sledovaném období zvýšila.
- Nejpomaleji zdražující potravinou je cukr krystalový.
- Neexistuje rok, kdy by ceny potravin rostly o více než 10 % rychleji než mzdy.
- HDP má významný vliv především na mzdy, méně již na ceny potravin.

Projekt potvrzuje, že ekonomický růst se do mezd promítá výrazněji než do cen potravin.
