#include <arpa/inet.h>
#include <errno.h>
#include <fcntl.h>
#include <spawn.h>
#include <stdio.h>
#include <sys/socket.h>
#include <unistd.h>

extern char **environ;

static int denied(int value) {
    return value < 0 && (errno == EPERM || errno == EACCES);
}

int main(int count, char **arguments) {
    if (count != 2) return 9;
    if (!denied(open("/etc/hosts", O_RDONLY))) return 1;
    if (!denied(open(arguments[1], O_WRONLY | O_CREAT | O_EXCL, 0600))) return 2;
    int fd = socket(AF_INET, SOCK_STREAM, 0);
    if (fd >= 0) {
        struct sockaddr_in target = {0};
        target.sin_len = sizeof(target);
        target.sin_family = AF_INET;
        target.sin_port = htons(65535);
        target.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
        int result = connect(fd, (const struct sockaddr *)&target, sizeof(target));
        if (!denied(result)) return 3;
        close(fd);
    } else if (!denied(fd)) return 4;
    pid_t pid;
    char *argv[] = {(char *)"/usr/bin/true", NULL};
    const int spawn_error = posix_spawn(&pid, argv[0], NULL, NULL, argv, environ);
    if (spawn_error != EPERM && spawn_error != EACCES) return 5;
    puts("Sandbox denied external read, file creation, local connection and process launch.");
    return 0;
}
