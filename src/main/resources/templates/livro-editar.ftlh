<#include "cabecalho.ftlh">
<h1>Atualizar livro</h1>
<#if erro??>
    <p>${erro}</p>
</#if>
<form method="post" action="/livros/${id?c}">
    <label>Título: <input type="text" name="titulo" value="${titulo!}"></label><br>
    <label>Autor: <input type="text" name="autor" value="${autor!}"></label><br>
    <label>Ano: <input type="text" name="ano" value="${(ano?c)!}"></label><br>
    <label>Preço: <input type="text" name="preco" value="${(preco?c)!}"></label><br>
    <button type="submit">Atualizar</button>
</form>

<p><a href="/livros/${id?c}/excluir">Excluir</a></p>
<p><a href="/livros/html">Voltar para o acervo</a></p>
