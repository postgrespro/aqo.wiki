# Job Order Benchmark
## How AQO accelerates queries execution over constant dataset
### postgresql.conf custom options:
* shared_preload_libraries = 'aqo'
* aqo.mode = 'intelligent'
* min_parallel_table_scan_size = 0
* min_parallel_index_scan_size = 0
### Training of ML-core
Before measuring the query execution time, each of the 113 JOB queries was executed ten times.
### Results
The test results are shown in the graph below. Here t<sub>vnl</sub> denotes execution time of PostgreSQL with disabled AQO extension; t<sub>AQO</sub> denotes execution time with enabled AQO extension after training.
For most queries, execution time does not changed significantly. But for some queries execution time was significantly improved up to 7 times.
Using AQO with one query, 27c.sql, lead to worsen execution time. This is a special case of zero-result queries, where most query plan nodes are never visited during execution.
![Profit of AQO extension](https://1.bp.blogspot.com/-_oy7mtPbaH8/XXDFIqbqf_I/AAAAAAAAAsM/SbkaxJJ5xzMpZWMtKFOfiCFlNHPTjUr8gCLcBGAs/s1600/profit.png)
