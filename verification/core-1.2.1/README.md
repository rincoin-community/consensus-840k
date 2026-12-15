# Rincoin Community Core 1.2.1 — evidence for the development branch

Date: 2026-12-15

This directory records the tests of the changes between Rincoin Community Core 1.2.0 and 1.2.1. The
consensus rules of 1.2.1 are those of 1.2.0, so the evidence in
[`../core-1.2.0-dev.2/`](../core-1.2.0-dev.2/) remains the reference for the rules themselves.

**What this is, and is not.** The builds tested here are development builds of the branch proposed for
1.2.1 in [pull request 15 of Rin-coin/rincoin](https://github.com/Rin-coin/rincoin/pull/15), not the
release binaries. At the date above, 1.2.1 was not released.

## What was tested

| What | Commit | Result |
|---|---|---|
| Re-validation of the whole mainnet block chain (`-reindex-chainstate -assumevalid=0`) | `8e318de04` | all blocks through 856,391 accepted, against the checkpoints through 854,227, which include 840,000 and 840,010; no error |
| UTXO set at height 856,391 compared with a 1.2.0 node | `8e318de04` | identical (`hash_serialized_2` `53bf2d9d222f590f41ce6fffdc85fe88160f5b766baa77b99f11c75951661a03`) |
| Coin supply at height 856,391 | `8e318de04` | 19,753,018 RIN: the 19,753,068 RIN of the schedule without the 50 RIN of the genesis block, which are not spendable |
| Unit tests and the functional tests of the CI list (167), including `feature_s6b_foreign_upgrade.py` and `feature_min_peer_proto_floor.py` | `226ff7571` | passed in the [project's CI](https://github.com/Rin-coin/rincoin/actions/runs/49626616205), also under ASan and UBSan (unit tests) |
| Data directory of a Rincoin Core 1.1.0 node that ran past 840,000 | `127a1d070` | moved to the 1.2 chain by itself, see [`migration-test.md`](migration-test.md) |
| Peer protocol floor of 70019 on the public network | `127a1d070` | peers announcing 70018 disconnected, peers announcing 70019 kept, see [`migration-test.md`](migration-test.md) |

Between `8e318de04` and `226ff7571` the node source changed only in the peer protocol floor and the
user-agent name.

## Not tested

- The release binaries of 1.2.1.
- A pruned data directory that no longer holds the blocks from 840,000 on. The node is written to stop
  and ask for `-reindex` in that case.
- Opening a wallet file of 1.1.0 as part of the migration; the tested data directory has no wallet.
