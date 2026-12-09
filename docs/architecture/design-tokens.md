# Reception design tokens
Use system sans-serif with native-script fallbacks. Body text 16px with 1.5 line height. Use a 4px spacing scale and 8px corner radius. Buttons and touch controls target at least 44px height. At 360px stack fields in one column; at 1024px allow a sidebar and wider search/results area. Preserve meaningful headings and a sequential tab order.

| Use | Foreground | Background | Calculated contrast |
|---|---|---|---:|
| Primary text / inverse button pair | #103C49 | #FFFFFF | 11.90:1 |
| Secondary text | #405761 | #FFFFFF | 7.63:1 |
| Text on page | #103C49 | #F1F5F9 | 10.86:1 |
| Text on highlighted stage | #103C49 | #C6EEE5 | 9.50:1 |
| Keyboard focus on surface | #075E55 | #FFFFFF | 7.66:1 |

Use #0D9488 for accents. Put text labels next to status indicators. Show a 3px visible focus ring with a 3px offset. The measured pairs above meet the 4.5:1 body-text threshold. The ratios apply to these colour pairs only. Document review covers the illustrated 360px and 1024px designs; assistive technology and live reception forms require later implementation tests.
