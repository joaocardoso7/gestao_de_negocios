int buscar_produto_por_id(const Produto estoque[], int total, int id) {
    for (int i = 0; i < total; i++) {
        if (estoque[i].id == id && estoque[i].ativo) {
            return i;
        }
    }
    return -1;
}

int atualizar_estoque(Produto estoque[], int total, int id, int delta) {
    int idx = buscar_produto_por_id(estoque, total, id);
    if (idx < 0) {
        return 0;
    }

    int novo_saldo = estoque[idx].quantidade_estoque + delta;
    if (novo_saldo < 0) {
        return -1;
    }

    estoque[idx].quantidade_estoque = novo_saldo;
    return 1;
}

int inativar_produto(Produto estoque[], int total, int id) {
    int idx = buscar_produto_por_id(estoque, total, id);
    if (idx < 0) {
        return 0;
    }

    estoque[idx].ativo = 0;
    return 1;
}
