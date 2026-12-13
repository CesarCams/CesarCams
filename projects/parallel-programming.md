# Parallel programming in C

**Tecnológico de Monterrey · Exchange coursework** · [Source and build instructions](https://github.com/CesarCams/parallel-programming-ITESM)

## Which work can run independently?

For matrix multiplication, each output cell is a dot product. The inputs are read-only and each output row has its own destination. That makes the outer loop a natural place to distribute work.

| Implementation | What to inspect |
| --- | --- |
| [Serial C](https://github.com/CesarCams/parallel-programming-ITESM/blob/main/matrix_basic.c) | Each iteration computes a row using local accumulators and writes into a caller-owned matrix. |
| [OpenMP](https://github.com/CesarCams/parallel-programming-ITESM/blob/main/matrix.c) | The parallel loop distributes rows across workers. No two workers need to write the same cell. |
| [POSIX threads](https://github.com/CesarCams/parallel-programming-ITESM/blob/main/factory.c) | A separate exercise uses explicit thread creation and joins. |

## Checking the result

The example multiplies a 2 × 3 matrix by a 3 × 2 matrix. The first entry is `1×7 + 2×9 + 3×11 = 58`. The [run instructions](https://github.com/CesarCams/parallel-programming-ITESM#compare-the-two-versions) include the complete expected output. Measuring speedup would require larger inputs and repeated timings.

[All projects](../README.md)
