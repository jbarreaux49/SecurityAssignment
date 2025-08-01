#include "check_password.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define PASSWD_FILE "./dir_c/passwd"


bool check_password(const char *username, const char *password) {
    FILE *passwd_file = fopen(PASSWD_FILE, "r");
    if (passwd_file == NULL) {
        perror("Impossible d'ouvrir le fichier");
        exit(EXIT_FAILURE);
    }

    char line[256];
    while (fgets(line, sizeof(line), passwd_file) != NULL) {
    //Attention il faut supprimer le dernier caractère de saut de ligne !
    size_t line_len = strlen(line);
    if (line_len > 0 && line[line_len - 1] == '\n') {
        line[line_len - 1] = '\0';
    }

    char *token = strtok(line, ":");
    if (token != NULL && strcmp(token, username) == 0) {
        token = strtok(NULL, ":");
        if (token != NULL && strcmp(token, password) == 0) {
            fclose(passwd_file);
            return true;
        }
    }
}

    fclose(passwd_file);
    return false;
}
