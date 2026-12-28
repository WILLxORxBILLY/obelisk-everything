/* Optional sparse Cholesky backend for the large replay on macOS. */
#include <Accelerate/Accelerate.h>
#include <stdlib.h>

void *factor(int n, long *cols, int *rows, double *values) {
    SparseMatrix_Double matrix = {
        .structure = {.rowCount = n, .columnCount = n, .columnStarts = cols,
                      .rowIndices = rows, .blockSize = 1,
                      .attributes = {.kind = SparseSymmetric, .triangle = SparseLowerTriangle}},
        .data = values
    };
    SparseOpaqueFactorization_Double *handle = malloc(sizeof *handle);
    if (!handle) return NULL;
    *handle = SparseFactor(SparseFactorizationCholesky, matrix);
    if (handle->status != SparseStatusOK) {
        SparseCleanup(*handle);
        free(handle);
        return NULL;
    }
    return handle;
}

void solve(void *handle, int n, double *rhs, double *result) {
    SparseSolve(*(SparseOpaqueFactorization_Double *)handle,
                (DenseVector_Double){n, rhs}, (DenseVector_Double){n, result});
}

void release(void *handle) {
    SparseCleanup(*(SparseOpaqueFactorization_Double *)handle);
    free(handle);
}
