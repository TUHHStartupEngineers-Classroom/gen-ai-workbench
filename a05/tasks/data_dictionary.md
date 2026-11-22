# Data dictionary: `sales_export.csv`

**Source:** ERP sales export of Nordhafen Industriebedarf GmbH, run by Sales Operations on 2026-11-05.
**Period:** January 2025 to October 2026 (22 months).
**Grain:** one row per month × region × product group × customer segment × document type.

## Columns

| Column | Meaning | Values |
|:--|:--|:--|
| `row_id` | Running number of the row in the export | 1, 2, 3, … |
| `month` | Month in which the documents were issued | `YYYY-MM`, e.g. `2026-03` |
| `region` | Sales region of the customer | `North`, `West`, `South` (Germany); `Export` (customers in Austria, the Netherlands, Poland and Denmark) |
| `product_group` | Product group | `Fasteners`, `Bearings`, `Seals`, `Pneumatic fittings`, `Safety gloves` |
| `customer_segment` | Type of customer | `manufacturer`, `workshop`, `retailer` |
| `doc_type` | Type of document | `invoice`, `credit_note` |
| `amount_eur` | Sum of the documents in that row, excluding VAT | number |

## Notes

- All amounts are in EUR, excluding VAT.
- Credit notes (returns, price corrections) are negative.
- Net revenue = invoices plus credit notes, i.e. the sum of `amount_eur`.

## Context from Sales

- List prices rose by 4% on 1 January 2026 (all product groups).
- The web shop for workshop customers went live on 2 March 2026.
