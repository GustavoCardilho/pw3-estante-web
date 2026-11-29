<#include "cabecalho.ftlh">
<h1>Sugestões de leitura</h1>
<#if enviada?? && enviada>
    <p>Sugestão enviada com sucesso!</p>
</#if>
<form method="get" action="/sugestoes">
    <label>Nome do cliente <input type="search" name="nomeCliente" value="${nomeCliente!}"></label>
    <label>Livro sugerido <input type="search" name="livroSugerido" value="${livroSugerido!}"></label>
    <button type="submit">Buscar</button>
</form>
<#assign quantidade = sugestoes?size>
<p>${quantidade?c} <#if quantidade == 1>sugestão encontrada<#else>sugestões encontradas</#if>.</p>
<#if quantidade == 0>
    <#assign temCliente = (nomeCliente?blank_to_null)??>
    <#assign temLivro = (livroSugerido?blank_to_null)??>
    <#if temCliente || temLivro>
        <p>Nenhuma sugestão encontrada<#if temCliente> para o cliente “${nomeCliente}”</#if><#if temLivro> com o livro “${livroSugerido}”</#if>.</p>
    <#else>
        <p>Nenhuma sugestão recebida ainda.</p>
    </#if>
<#else>
    <ul>
    <#list sugestoes as sugestao>
        <li>${sugestao.nomeCliente} sugeriu: ${sugestao.livroSugerido}</li>
    </#list>
    </ul>
</#if>
