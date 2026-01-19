# Keikka – mixing + cabling plan (Thu)

## System summary
- Main mixer: **Alesis MultiMix 16**
- Main PA: **active subs + tops**, all **XLR** between components
- Monitor mixes:
  - **Aux Send A** = Mika monitor (keyboard-heavy)
  - **Alt 3/4** = Arto wedges (everything-but-drums)

## Channel plan (Alesis)

### Mono channels (1–8)
- **CH1** Erkko vocal (via his active monitor’s XLR-thru)
- **CH2** Mika vocal
- **CH3** Tomi vocal
- **CH4** Bass DI *(optional)*
- **CH5** Gerard vocal *(optional)*
- **CH6** Arto vocal *(optional)*
- **CH7** Gerard guitar mic *(optional)*
- **CH8** Mika guitar mic *(optional)*

### Stereo channels
- **CH13/14** Drums (stereo from Arto’s drum mixer main outs)
- **CH15/16** Keys (stereo L/R from Mika keyboard)

## Monitoring plan

### Erkko (self-monitor loop)
- **Mic → active monitor → mixer CH1**
- No aux mix required (he hears himself locally).

### Mika (Aux A)
- Feed **Aux Send A** to Mika’s active monitor.
- Aux send levels:
  - Mika vocal: high
  - Keys: high
  - Others: as needed

### Arto wedges (Alt 3/4)
Goal: “everything but drums” in wedges.
- Use channel **Mute/Alt 3/4** to route sources into Alt 3/4 bus.
- Route to Alt 3/4:
  - Erkko vocal (CH1)
  - Mika vocal (CH2)
  - Tomi vocal (CH3)
  - Keys (CH15/16)
  - *(optional)* Bass DI (CH4)
  - *(optional)* Gerard vocal (CH5)
  - *(optional)* Arto vocal (CH6)
  - *(optional)* Gerard guitar mic (CH7)
  - *(optional)* Mika guitar mic (CH8)
- Do **not** route drums (CH13/14) to Alt 3/4.
- Connect **Alt 3/4 Out L/R** to **Arto’s 2ch power amp** XLR inputs, then amp to wedges.

## FOH / PA cabling
- Alesis **Main Out L/R (TRS)** → **Sub L/R (XLR in)**
- Sub **HPF/thru XLR out** → Top **XLR in**

## Cable checklist (prep)

### XLR mic/DI cables
- Erkko mic → Erkko monitor in: `XLR(F) -> XLR(M)`
- Erkko monitor thru → mixer CH1: `XLR(M) -> XLR(F)`
- Mika vocal mic → mixer CH2: `XLR(F) -> XLR(M)`
- Tomi vocal mic → mixer CH3: `XLR(F) -> XLR(M)`
- *(Optional)* Bass DI → mixer CH4: `XLR(F) -> XLR(M)`
- *(Optional)* Gerard vocal mic → mixer CH5: `XLR(F) -> XLR(M)`
- *(Optional)* Arto vocal mic → mixer CH6: `XLR(F) -> XLR(M)`
- *(Optional)* Gerard guitar mic → mixer CH7: `XLR(F) -> XLR(M)`
- *(Optional)* Mika guitar mic → mixer CH8: `XLR(F) -> XLR(M)`

### TRS → XLR(M) (from Alesis outputs)
- Main Out L/R: `2x TRS -> XLR(M)`
- Aux Send A: `1x TRS -> XLR(M)`
- Alt 3/4 Out L/R: `2x TRS -> XLR(M)`

### Drums mixer to Alesis stereo input
Assuming Arto drum mixer has **TRS main outs L/R** and Alesis stereo inputs accept **TRS**:
- Drums L/R: `2x TRS -> TRS`

### Keyboard to Alesis stereo input
Depending on keyboard outputs:
- Keys L/R: `2x 1/4" TS` (or `2x TRS` if balanced)

### PA interconnects
- Sub HPF/thru out → tops in: standard `XLR` cables (2)

### Wedges
- Power amp → wedges: speaker cables (2)

## Outputs routing sanity checks
- Confirm **Aux Send A** is set to **pre-fader** (preferred for monitors) if available.
- Confirm **Alt 3/4 to Main Mix** behavior:
  - Prefer: Alt 3/4 NOT added to mains.
  - If it must be enabled for signal flow on this model, keep any Alt-to-main return level controlled to avoid doubling.

## Diagram
- Source: `cabling.d2`
- Build outputs:
  - `make svg` → `cabling.svg`
  - `make html` → `plan.html`
  - `make pdf` → `plan.pdf`

![Cabling diagram](cabling.svg)
