<#include "cabecalho.ftlh">
<h1>Entrar</h1>
<#if erro??>
    <p>${erro}</p>
</#if>
<form method="post" action="/login">
    <label>E-mail: <input type="email" name="email" value="${email!}" autocomplete="username" required></label><br>
    <label>Senha: <input type="password" name="senha" autocomplete="current-password" required></label><br>
    <button type="submit">Entrar</button>
</form>
