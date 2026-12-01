# Data sources

These are the World Bank indicator pages behind the 2023 indicator rows in the repository. The values were retrieved through the World Bank API (see `docs/data-retrieval.md`). `data/worldbank_observations.csv` records the exact value, year, units, API URL, and retrieval date for every observation.

- World Bank GDP per capita (current US$), indicator NY.GDP.PCAP.CD: https://data.worldbank.org/indicator/NY.GDP.PCAP.CD
- World Bank unemployment (total, modeled ILO estimate), SL.UEM.TOTL.ZS: https://data.worldbank.org/indicator/SL.UEM.TOTL.ZS
- World Bank poverty headcount ratio at $3.00/day (2021 PPP), SI.POV.DDAY: https://data.worldbank.org/indicator/SI.POV.DDAY
- World Bank current health expenditure (% GDP), SH.XPD.CHEX.GD.ZS: https://data.worldbank.org/indicator/SH.XPD.CHEX.GD.ZS
- World Bank physicians per 1,000 people, SH.MED.PHYS.ZS: https://data.worldbank.org/indicator/SH.MED.PHYS.ZS
- World Bank maternal mortality ratio, SH.STA.MMRT: https://data.worldbank.org/indicator/SH.STA.MMRT
- World Bank literacy rate, adult total (%), SE.ADT.LITR.ZS: https://data.worldbank.org/indicator/SE.ADT.LITR.ZS
- World Bank government expenditure on education (% GDP), SE.XPD.TOTL.GD.ZS: https://data.worldbank.org/indicator/SE.XPD.TOTL.GD.ZS
- World Bank gross tertiary enrollment, SE.TER.ENRR: https://data.worldbank.org/indicator/SE.TER.ENRR

Some indicators have no 2023 value for some countries. Each generated row uses the latest value up to 2023 and records any other year in the `DataNote` column. Where the World Bank has no value, the column is left empty. No value is filled in or invented.
