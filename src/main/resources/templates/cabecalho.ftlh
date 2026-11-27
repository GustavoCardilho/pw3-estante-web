<header>
    <h2>EstanteWeb</h2>
    <a href="/">Início</a>
    <#if usuarioLogado??>
        <span>Olá, ${usuarioLogado.nome}</span>
        <form method="post" action="/logout" style="display:inline">
            <button type="submit">Sair</button>
        </form>
    <#else>
        <a href="/login">Entrar</a>
    </#if>
</header>
