# From the chain of Rincoin Core 1.1.0 to the 1.2 chain

Date: 2026-12-15. Build: `v1.2.1.0-127a1d070`, a development build of the branch for 1.2.1.

## What was tested

The data directory of a mainnet node that ran Rincoin Core 1.1.0 past height 840,000 was copied while
the node was stopped, and opened by the 1.2.1 build without `-reindex`. Its best block was 844,105 on the
chain of 1.1.0. The copy was compared with the original byte by byte before each run.

- **Run A:** the node was connected only to one 1.2.0 node.
- **Run B:** a fresh copy, with the node on the public network (DNS seed and the address list of the
  1.1.0 node, outbound connections only), observed for 25 minutes.

## Switch to the 1.2 chain

Both runs went the same way:

1. At its first start the node found 4,107 block index entries from height 840,000 on that were written
   by a client without the 1.2 rules, and disconnected its chain from 844,105 down to 839,999.
2. It connected the stored blocks of the 1.1.0 chain again up to 840,110, as they are valid under both
   sets of rules, and rejected block 840,111. That block holds the first ordinary transaction of
   the stored chain, with the transaction version `0x52494e33` ("RIN3") and signatures without
   `SIGHASH_FORKID`.
3. After it received the headers of the 1.2 chain from its peers, it reorganized to that chain from
   height 840,009 and followed it to the tip.

| Check | Run A | Run B |
|---|---|---|
| Height reached | 861,057 | 861,201 |
| `getblockhash 840009` (common to both chains) | `00000002a629e1a298eca19a8ce5ac711ae1792e0ef6ca68905afdb29942d966` | same |
| `getblockhash 840010` | `000000031c1c3b8017518e42e229583dc15ea943059435a8ae65431a8768a0bb` | same |
| 1.1.0 chain in `getchaintips` | `invalid`, branch length 4,096 | same |
| Errors in `debug.log` | only the rejection of block 840,111 and its descendants | same |
| Next start | no repeated check, no errors | same (started offline) |

Until a node has peers of the 1.2 chain, it stays on the common part and the blocks valid under both
sets of rules (here 840,110). `getblockhash 840010` shows which chain it is on.

## Peers on the public network (run B)

| Protocol version | Connections | Nodes | Result |
|---|---|---|---|
| 70018 | 15 | 5 | each disconnected at the version message: `using version 70018 below RinHash floor 70019; disconnecting` |
| 70019 | 9 | 9 | all kept; every snapshot of `getpeerinfo`, taken every 20 seconds, holds only such peers |
| not received | 2 | 1 | connection closed by the other side before its version message |

The node does not ban the disconnected peers and tried them again about every ten minutes.
