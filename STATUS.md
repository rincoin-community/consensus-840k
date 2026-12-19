# Current status

Updated 2026-12-19.

- [x] Coordination invitation: published (2026-08-01)
- [x] Economic study summary: first publication (2026-08-02)
- [x] Economic study full: first publication (2026-08-07)
- [x] Technical overview: first publication (2026-08-16); revised 2026-09-19 ([`technology/`](technology/))
- [x] Scenario selection: **S6/b selected by Rincoin Community Forge for its implementation** (2026-09-19); see the [root README](README.md)
- [x] Coinbase commitment specification: published 2026-08-16, **withdrawn 2026-09-19** (no mandatory branch commitment; see [`technology/consensus-transition.md §4`](technology/consensus-transition.md#4-why-there-is-no-mandatory-branch-commitment))
- [x] Header isolation contingency: closed, not adopted (2026-09-19)
- [x] Replay-protection design: the `SIGHASH_FORKID` signature hash of Bitcoin Cash and Bitcoin Gold, specified 2026-09-21 ([`technology/consensus-transition.md §5`](technology/consensus-transition.md#5-transaction-replay-protection-sighash_forkid); it replaces the 16-byte identifier of Revisions 5.0 and 5.1); comparison with the version-marker approach published ([`technology/replay-protection-comparison.md`](technology/replay-protection-comparison.md))
- [x] Assessment of external RIP-0002/RIP-0009 proposals: published (2026-08-16, [`technology/response-to-rip-0009.md`](technology/response-to-rip-0009.md)); kept as published, dated status note added 2026-09-19
- [x] Block-840,000 coinbase condition: fixed 2026-09-19, exact claim `C == F + 4 RIN` ([`§3`](technology/consensus-transition.md#3-the-coinbase-condition-in-block-840000))
- [x] Replay-protection constants: fixed 2026-09-21: flag `0x40`, fork ID `840` (`0x000348`); a `SIGHASH_ALL` preimage ends in `41 48 03 00`; flag and fork ID as one number: `0x00034840` ([`§5.1`](technology/consensus-transition.md#51-flag-and-fork-id)); test vectors are part of the 1.2.0 source
- [x] Test-network parameters: fixed 2026-09-20 (every scheduled height scaled by the epoch ratio, deployment heights rounded down to the version-bits window; [`§2`](technology/consensus-transition.md#2-the-monetary-rule-s6b))
- [x] Testing-mode implementations of the three candidates: published August–September 2026 (historical; see [`verification/`](verification/))
- [x] Rincoin Community Core 1.2.0 development build (`v1.2.0-dev.2`): built and tested 2026-09-21, again 2026-09-26 from the project's release build, with an upgrade test from 1.1.0; evidence in [`verification/core-1.2.0-dev.2/`](verification/core-1.2.0-dev.2/)
- [x] Source of the 1.2.0 development build: published for testing 2026-09-22 as branch [`consensus/840k-s6b`](https://github.com/rincoin-community/rincoin-core/tree/consensus/840k-s6b) of `rincoin-community/rincoin-core` (not a release)
- [x] Release candidate `v1.2.0rc1`: published 2026-09-30 after the beta `v1.2.0-beta.1` of 2026-09-27
- [x] Operator runbook for the height: [`technology/transition-runbook.md`](technology/transition-runbook.md), 2026-10-11
- [x] Stable release [`v1.2.0`](https://github.com/rincoin-community/rincoin-core/releases/tag/v1.2.0): published 2026-10-11
- [x] Coordination with other implementations: no common rules were agreed before the height
- [x] Block 840,000: mined 2026-11-30 01:33:25 UTC (block time), `000000000b4c4f740de46f07bf228043a99c5c344e230d2d4fdd3ff2584aacd6`; the chains of Community Core 1.2.0 and of Rincoin Core 1.1.0 differ from block 840,010 on ([`§8`](technology/consensus-transition.md#8-release-status-and-safeguards))
- [x] Rincoin Community Core 1.2.0 merged into [Rin-coin/rincoin](https://github.com/Rin-coin/rincoin) (2026-12-15), where development continues
- [x] Final whitepaper in English: published 2026-12-15 ([`analysis/Rincoin_Whitepaper.pdf`](analysis/Rincoin_Whitepaper.pdf))
- [x] Japanese version added to the whitepaper (version 2.1): a machine translation, reviewed
- [x] Tests of the changes for 1.2.1, among them the switch from the chain of 1.1.0: [`verification/core-1.2.1/`](verification/core-1.2.1/)
- [x] Release [`v1.2.1`](https://github.com/Rin-coin/rincoin/releases/tag/v1.2.1) from Rin-coin/rincoin: published 2026-12-19; minimum peer protocol version 70019 from height 840,000, same consensus rules
- [x] Former development repository `rincoin-community/rincoin-core`: archived 2026-12-19
- [ ] Archiving of this repository, after that release
