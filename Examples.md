# Job Order Benchmark
## How AQO accelerates queries execution over constant dataset
### postgresql.conf custom options:
* shared_preload_libraries = 'aqo'
* aqo.mode = 'intelligent'
* min_parallel_table_scan_size = 0
* min_parallel_index_scan_size = 0
### Training of ML-core
Before measuring the query execution time, each of the 113 JOB queries was executed 20 times.
### Convergence issues
The planner uses cardinality == 1 in the cases, than it can't compute planned cardinality. AQO suggests cardinality estimations more precisely, where cardinality > 1. It is cause some type of 'convergence' process which can be observed as fluctuations in the query execution time from launch to launch. You can see [this](images/pg11_job_10c_conv.png), [this](images/pg11_job_13a_conv.png) or [this](images/pg11_job_13b_conv.png) pictures for example. In most cases convergence achieves at 3-5 iterations.
### Results
The test results are shown in the graph below. Here t<sub>vnl</sub> denotes execution time of PostgreSQL with disabled AQO extension; t<sub>AQO</sub> denotes execution time with enabled AQO extension after training; [This link](files/pg11_job_profit.txt) contains source data for the query graph.

For most queries, execution time does not changed significantly. But for some queries execution time was significantly improved up to 7 times.

Using AQO with one query, 27c.sql, lead to worsen execution time. This is a special case of zero-result queries, where most query plan nodes are never visited during execution. Features of the implementation of the PostgreSQL planner do not allow to detect such cases today and use them in the AQO extension.
[[images/pg11_job_profit.png]]