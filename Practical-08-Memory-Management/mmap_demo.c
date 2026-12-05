#include <stdio.h>
#include <string.h>
#include <sys/mman.h>   // For mmap() and munmap()

int main() {
    size_t length = 1024 * 1024;   // 1 MB
    // Anonymous private mapping: memory not backed by any file
    char *region = mmap(NULL, length, PROT_READ | PROT_WRITE,
                        MAP_ANONYMOUS | MAP_PRIVATE, -1, 0);
    if (region == MAP_FAILED) {
        perror("mmap failed");
        return 1;
    }
    printf("mmap() returned address: %p (length %zu bytes)\n", (void *)region, length);

    strcpy(region, "Data stored in an anonymous mmap region");
    printf("Stored text: %s\n", region);

    if (munmap(region, length) == 0)
        printf("munmap() released the region back to the OS\n");
    return 0;
}
