#define TAM_TAB 100

extern int yyerror(char *);

enum {
    INT,
    LOG
};

typedef struct elemTabSimb {
    char id[100];
    int end;
    int tipo;
} elemTabSimb;

elemTabSimb tabSimb[TAM_TAB], elemTab;
int topoTab = 0; // indica a última posição da tabela

void insereSimbolo(elemTabSimb elem) {
    if(topoTab == TAM_TAB) {
        yyerror("Tabela de símbolos cheia!");
    }
    int i;
    for (i = topoTab - 1; strcmp(tabSimb[i].id, elem.id) && i >= 0; i--);
    if(i != -1) {
        char msg[200];
        sprintf(msg, "O identificador [%s] é duplicado", elem.id);
        yyerror(msg);
    }
    tabSimb[topoTab++] = elem;
}

int buscaSimbolo(char *id) {
    int i;
    if(topoTab == 0) {
        yyerror("Não existem identificadores cadastradados.");
    }
    for (i = topoTab - 1; strcmp(tabSimb[i].id, id); i--);
    if(i == -1) {
        char msg[200];
        sprintf(msg, "O identificador [%s] foi encontrado", id);
    }
    // retorna a posição do valor encontrado na tabela de símbolos
    return i;
}

#define TAM_PIL 100

int Pilha[TAM_PIL];
int topo = -1;

void empilha(int valor) {
    if(topo == TAM_PIL - 1) {
        yyerror("Pilha cheia");
    }
    Pilha[++topo] = valor;
}

int desempilha() {
    if(topo == -1) {
        yyerror("Pilha vazia");
    }
    return Pilha[topo--];
}
