# MedianHall

**On-Chain Commit-Reveal Schelling Point Game on Gno.land**

Predict what the crowd will pick—not what you personally prefer. MedianHall enforces cryptographic commit-reveal phases directly on-chain and renders an interactive UI natively through `gnoweb` with zero external frontend dependencies.

- **Mainnet Realm:** `https://gno.land/r/<YOUR_G1_ADDR>/medianhall`
- **Onyx Testnet Realm:** `https://onyx.gno.land/r/<YOUR_G1_ADDR>/medianhall`
- **Mainnet Realm Path:** `gno.land/r/<YOUR_G1_ADDR>/medianhall`
- **Pure Package Path:** `gno.land/p/<YOUR_G1_ADDR>/schelling`

---

## Why MedianHall?

Public blockchain polls and coordination games expose live vote tallies before a round closes. That breaks strategic independence in two ways:
1. **Bandwagoning:** Late participants wait and copy the leading option instead of predicting independent consensus.
2. **Commitment Replay:** Unbound commit hashes can be copied and replayed by another wallet to front-run picks.

MedianHall solves both by binding every commitment hash to `(playerAddress, roundID, len(choice):choice, salt)` and enforcing block-height windows on-chain.

---

## Game Modes

1. **Plurality Consensus (`plurality`)**
   - Creators define 2–5 distinct options.
   - Players privately commit to the option they think the **most players** will choose.
   - Tied highest-vote options both win.

2. **Keynesian Beauty Contest (`keynesian`)**
   - Players privately commit to an integer from **`1` to `100`**.
   - The pick(s) closest to **`2/3` of the revealed arithmetic mean** win—computed with exact cross-multiplied integer arithmetic (`|3n * pick - 2 * sum|`) so there is zero floating-point drift.

### Scoring
- **Winning pick:** `+100` points and `+1` win streak
- **Honest reveal (non-winning):** `+10` participation points (streak resets to `0`)
- **Unrevealed commitment:** `0` points

---

## Architecture

```text
MedianHall-/
├── README.md
├── p/
│   └── schelling/
│       ├── gnomod.toml          # Pure package: gno.land/p/<YOUR_G1_ADDR>/schelling
│       ├── schelling.gno        # Validation, SHA-256 commit builder, plurality & Keynesian scorers
│       └── schelling_test.gno   # Unit tests for hashing, parsing, ties, and 2/3-mean math
└── r/
    └── medianhall/
        ├── gnomod.toml          # Realm: gno.land/r/<YOUR_G1_ADDR>/medianhall
        ├── medianhall.gno       # Round lifecycle (OpenRound, Commit, Reveal, Settle) + leaderboard
        ├── render.gno           # Native gnoweb Markdown UI, txlink buttons, Markdown sanitization
        └── medianhall_test.gno  # End-to-end lifecycle, replay-attack, coin-guard & XSS tests
