<#include "cabecalho.ftlh">
<h1>Excluir livro</h1>
<p>Confirma a exclusão de ${livro.titulo}?</p>
<form method="post" action="/livros/${livro.id?c}/excluir">
    <button type="submit">Excluir</button>
    <a href="/livros/${livro.id?c}">Cancelar</a>
</form>
