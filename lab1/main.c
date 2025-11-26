#include <stdio.h>

#define N 3
#define M 6

int sum_negative(int arr[N][M], int col) {
    int sum = 0;

    for (int i = 0; i < N; i++){
        int val = arr[i][col];
        if (val < 0) {
            sum += val;
        }
    }
    return sum;
}

int main(void) {
    int arr[N][M] = {
        {  1, -2,  3,  4, -5,  6 },
        { -7,  8, -9, 10, 11, -12 },
        { 13, -14, 15, -16, 17, 18 }
    };
    int col = 0;
    int result = sum_negative(arr, col);
    printf("%d\n", result);
    return 0;
}