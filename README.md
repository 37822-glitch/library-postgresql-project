# Library

Advanced Database Theory, PostgreSQL. Yerlan Zhumabayev and Nurmukhammed Keshubayev.

Group: IT3-2304.

## Files

- `report/`: final report and defense presentation.
- `sql/`: schema and the executed commands for Parts 1–11.
- `data/`: the two CSV and two JSON exports from the initial data.
- `backup/library_project.dump`: the verified custom-format database archive.
- `evidence/` and `results/`: actual execution screenshots and text output.

## Execution order

Use PostgreSQL 16 and psql with an administrative account on an empty project database/cluster. Run `sql/00_schema.sql` from a connection to `postgres`, then run the `p01` through `p11` files in the order recorded in the report. Files within a part follow the report's task order. Parts 1–2 require a server-side `/exports` directory writable by the PostgreSQL server account. The Part 2 file-view commands use Python 3 in the psql client environment.

Part 6 deliberately produces two permission-denied errors. Each affected script resets the role afterward. Part 7 commits the return and fine payment for loan 1. Later parts use that changed state.

For Part 10, run the configuration and pending-restart checks first. Restart the PostgreSQL server, reconnect, then execute the loaded-module check, extension creation, workload and statistics queries. The report records the local container name used during execution.

Follow the pgAdmin Backup and Restore steps in Part 11. The archive uses Custom format, compression level 6 and UTF8. Restore into the separate empty `library_restored` database. On another PostgreSQL cluster, create the roles from Part 5 before restoring the archive's grants, because a database dump does not include cluster roles.

The export files describe the initial state. The backup describes the state after Part 7. Performance timings are the recorded measurements and can vary on another run.
