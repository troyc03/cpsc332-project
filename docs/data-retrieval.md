# World Bank data retrieval and provenance

The extension tables are loaded from World Bank observations. To refresh them, run the downloader and then the generator:

```bash
python3 scripts/fetch_worldbank_data.py
python3 scripts/build_inserts.py
```

The downloader writes `data/worldbank_observations.csv` and does not modify the database. Each record includes the country ISO3 code, indicator code and label, observation year, value, unit field, API URL, and retrieval date. The script requests 2010 to 2023 values for the 24 country sample. Missing observations are omitted, not fabricated or interpolated.

The API provides programmatic indicator data and JSON responses without requiring an API key. See World Bank API documentation:
- API V2 indicators overview: https://datahelpdesk.worldbank.org/knowledgebase/articles/889392
- Basic API query structure and date-range syntax: https://datahelpdesk.worldbank.org/knowledgebase/articles/898581

## Indicator mapping

| Project field | World Bank indicator | Units / definition |
|---|---|---|
| GDP per capita | NY.GDP.PCAP.CD | Current US dollars per person |
| Unemployment rate | SL.UEM.TOTL.ZS | Percent of labor force, modeled ILO estimate |
| Poverty rate | SI.POV.DDAY | Headcount at $3.00/day, 2021 PPP; not interchangeable with national poverty rates |
| Health expenditure | SH.XPD.CHEX.GD.ZS | Current health spending as % GDP |
| Physicians | SH.MED.PHYS.ZS | Physicians per 1,000 people |
| Maternal mortality | SH.STA.MMRT | Modeled deaths per 100,000 live births |
| Literacy | SE.ADT.LITR.ZS | Adult literacy rate, percent |
| Education expenditure | SE.XPD.TOTL.GD.ZS | Government expenditure on education as % GDP |
| Tertiary enrollment | SE.TER.ENRR | Gross tertiary enrollment, percent; can exceed 100% |

## How the CSV becomes SQL

`scripts/build_inserts.py` reads the CSV and rewrites the INSERT statements in `sql/01_additional_tables.sql`. Each row uses reporting year 2023 and takes the latest value up to 2023 for every column. When a value comes from an earlier year, that year is written in the row's `DataNote`. When the World Bank has no value, the column is empty (NULL). Only poverty, literacy, and education spending allow this.

Because the years can differ inside one row, some queries compare values from different years for the same country. State this limit in the report.
