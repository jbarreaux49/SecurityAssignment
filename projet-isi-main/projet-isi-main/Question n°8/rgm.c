#include "check_password.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <pwd.h>

int main(int argc, char *argv[]) {
    if (argc != 2) {
        exit(EXIT_FAILURE);
    }

    int group_id = getegid();

    if (group_id != 1004 && group_id != 1005) {
        fprintf(stderr, "Vous êtes dans le mauvais groupe.\n");
        exit(EXIT_FAILURE);
    }

    char password[256];
    printf("Merdi d'entrer votre mot de passe: ");
    if (fgets(password, sizeof(password), stdin) == NULL) {
        perror("Erreur mdp");
        exit(EXIT_FAILURE);
    }else {
        printf(password);
    }

    size_t len = strlen(password);
    if (len > 0 && password[len - 1] == '\n') {
        password[len - 1] = '\0';
    }

    char *username;
    struct passwd *pw = getpwuid(geteuid());
    if (pw == NULL) {
        perror("Username vide !");
        exit(EXIT_FAILURE);
    } else {
       username = pw->pw_name;
       printf("%s\n", username);
    }

   
    if (!check_password(username, password)) {
        fprintf(stderr, "Votre mdp est faux.\n");
        exit(EXIT_FAILURE);
    }

    if (remove(argv[1]) != 0) {
        perror("Impossible de supprimer le fichier");
        exit(EXIT_FAILURE);
    }

    printf("Le fichier %s a bien été supprimé.\n", argv[1]);

    return EXIT_SUCCESS;
}
