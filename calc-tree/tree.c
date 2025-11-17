

typedef struct no *ptno;

struct no {
    int valor;
    int tipo;
    ptno filho;
    ptno irmao;
};

ptno criaNo(int tipo, int valor) {
    ptno novo_no = (ptno)malloc(sizeof(struct no));
    novo_no->valor = valor;
    novo_no->tipo = tipo;
    novo_no->filho = NULL;
    novo_no->irmao = NULL;
    return novo_no;
}

void adicionaFilho(ptno pai, ptno filho) {
    if(filho) {
        filho->irmao = pai->filho;
        pai->filho = filho;
    }
}

void mostra(ptno Raiz, int nivel) {
    ptno p;
    for (int i = 0; i < nivel; i++) {
        printf("\t");
    }
    printf("[%c|%d]", Raiz->tipo, Raiz->valor);
    p = Raiz->filho;
    while(p) {
        mostra(p, nivel + 1);
        p = p->irmao;
    }
}

void geraNos(FILE *f, ptno Raiz) {
    ptno p;
    fprintf(f, "\tn%p [label=\"%c|%d\"]\n", Raiz, Raiz->tipo, Raiz->valor);
    p = Raiz->filho;
    while(p) {
        geraNos(f, p);
        p = p->irmao;
    }
}

void geraLigacoes(FILE *f, ptno Raiz) {
    ptno p;
    p = Raiz->filho;
    while(p) {
        fprintf(f, "\tn%p -> n%p\n", Raiz, p);
        geraLigacoes(f, p);
        p = p->irmao;
    }
}

void geraDot (ptno Raiz) {
    FILE *f = fopen("tree.dot", "wt");
    fprintf(f, "digraph {\n");
    fprintf(f, "\tnode [shape=record , height = .1];\n");
    geraNos(f, Raiz);
    geraLigacoes(f, Raiz);
    fprintf(f, "}\n");
    fclose(f);
    system("dot -Tpng tree.dot -o tree.png &");
    system("eog tree.png &");
}