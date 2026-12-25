# growLocalHamClubs

How two neighboring Nebraska amateur radio clubs can attract more **active** members, lower their members' **average age**, and **cooperate** instead of competing:

| Club | Website (GitHub Pages) | Full PDF |
|---|---|---|
| **Ak-Sar-Ben ARC** (K0USA), Omaha | <https://payne.github.io/growLocalHamClubs/AARCwebReport/> | [AARC-report.pdf](https://payne.github.io/growLocalHamClubs/AARCwebReport/AARC-report.pdf) |
| **Bellevue ARC** (W0WYV), Bellevue | <https://payne.github.io/growLocalHamClubs/BARCwebReport/> | [BARC-report.pdf](https://payne.github.io/growLocalHamClubs/BARCwebReport/BARC-report.pdf) |
| BARC draft ARDC grant: Camp Cedars station | <https://payne.github.io/growLocalHamClubs/BARCwebReport/grant-camp-cedars.html> | [grant-camp-cedars.pdf](https://payne.github.io/growLocalHamClubs/BARCwebReport/grant-camp-cedars.pdf) |
| BARC ARDC proposal in required format | <https://payne.github.io/growLocalHamClubs/BARCwebReport/official-ardc-grant-proposal-in-required-format.html> | [PDF](https://payne.github.io/growLocalHamClubs/BARCwebReport/official-ardc-grant-proposal-in-required-format.pdf) · [budget CSV](https://payne.github.io/growLocalHamClubs/BARCwebReport/ardc-camp-cedars-budget.csv) |

Landing page: <https://payne.github.io/growLocalHamClubs/>

Each site has:

- an executive summary and club profile
- every idea, cited and with a cost estimate, also downloadable as a single-idea PDF
- a cost summary
- the shared **AARC ↔ BARC cooperation** analysis
- a full list of sources

The BARC site also has about 125 suggested 2027 meeting-program topics (including remote presenters from the ARRL and hamfest world) with a draft calendar.

## Repository layout

```
notes/aarc/ideas/*.md      AARC ideas (one markdown file each)  ← edit these
notes/aarc/summary.qmd     AARC executive summary              ← edit
notes/aarc/club.qmd        AARC club profile                    ← edit
notes/barc/...             same for BARC, plus programs-2027.qmd and grant-ardc-camp-cedars.qmd (draft ARDC proposal)
shared/cooperation.qmd     AARC/BARC comparison & cooperation (used by both sites)
tools/gen_site.py          generates each Quarto website project from the notes
AARCwebReport/             generated Quarto website project (AARC)
BARCwebReport/             generated Quarto website project (BARC)
site-index/index.html      landing page for the Pages root
docs/                      rendered output served by GitHub Pages (main branch /docs)
build.sh                   regenerate + render both sites + assemble docs/
claude-log.md              log of the Claude Code sessions that produced this
```

## Rebuilding

Requires [Quarto](https://quarto.org) 1.5+. PDFs are produced with Quarto's bundled Typst, so LaTeX isn't needed.

```bash
./build.sh            # set QUARTO=/path/to/quarto if quarto is not on PATH
git add -A && git commit -m "Rebuild" && git push
```

## Caveats

- Cost figures are planning estimates, not quotes.
- Evidence on what grows clubs is mostly anecdotal.
- Club facts are as published on each club's website on 2026-12-24.
- This is not an official publication of either club.
