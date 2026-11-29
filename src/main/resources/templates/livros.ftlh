<#include "cabecalho.ftlh">
<h1>Acervo EstanteWeb</h1>
<#if usuarioLogado??>
    <p><a href="/livros/novo">Cadastrar livro</a></p>
</#if>
<form method="get" action="/livros/html">
    <label>Título <input type="search" name="q" value="${q!}"></label>
    <label>Autor <input type="search" name="autor" value="${autor!}"></label>
    <#if ordem?has_content>
        <input type="hidden" name="ordem" value="${ordem}">
    </#if>
    <button type="submit">Buscar</button>
</form>
<#assign urlBusca = "/livros/html?q=" + (q!)?url("UTF-8") + "&autor=" + (autor!)?url("UTF-8")>
<p>
    Ordenar por:
    <a href="${urlBusca}&amp;ordem=titulo">título</a> |
    <a href="${urlBusca}&amp;ordem=autor">autor</a> |
    <a href="${urlBusca}&amp;ordem=ano">ano</a> |
    <a href="${urlBusca}&amp;ordem=preco">preço</a> |
    <a href="${urlBusca}">padrão</a>
</p>
<#assign quantidade = livros?size>
<p>${quantidade?c} <#if quantidade == 1>livro encontrado<#else>livros encontrados</#if>.</p>
<#if quantidade == 0>
    <#assign temTitulo = (q?blank_to_null)??>
    <#assign temAutor = (autor?blank_to_null)??>
    <#if temTitulo || temAutor>
        <p>Nenhum livro encontrado<#if temTitulo> com título “${q}”</#if><#if temAutor> de autor “${autor}”</#if>.</p>
    <#else>
        <p>Nenhum livro no acervo no momento.</p>
    </#if>
<#else>
    <ul>
    <#list livros as livro>
        <li>
            <a href="/livros/${livro.id?c}">${livro.titulo}</a>, de ${livro.autor} (R$ ${livro.preco?c})
            <#if usuarioLogado??>
                <a href="/livros/${livro.id?c}/editar">Editar</a>
                <a href="/livros/${livro.id?c}/excluir">Excluir</a>
            </#if>
        </li>
    </#list>
    </ul>
</#if>
