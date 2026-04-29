<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, model.Usuario" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Usuários</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/estilo.css"/>
<body>
<nav class="navbar">
    <a class="brand" href="${pageContext.request.contextPath}/index.jsp">&#128218; Biblioteca</a>
    <a href="${pageContext.request.contextPath}/usuarios">Usuários</a>
    <a href="${pageContext.request.contextPath}/livros">Livros</a>
    <a href="${pageContext.request.contextPath}/emprestimos">Empréstimos</a>
</nav>
<div class="container">
    <div class="page-header">
        <h1>Usuários</h1>
        <a href="${pageContext.request.contextPath}/usuarios?acao=novo" class="btn btn-primary">+ Novo Usuário</a>
    </div>
    <div class="card">
        <form method="get" action="${pageContext.request.contextPath}/usuarios" class="search-bar">
            <input type="hidden" name="acao" value="buscar"/>
            <input type="text" name="nome" placeholder="Buscar por nome..."/>
            <button type="submit" class="btn btn-outline">Buscar</button>
            <a href="${pageContext.request.contextPath}/usuarios" class="btn btn-outline">Ver todos</a>
        </form>
        <table>
            <thead>
                <tr><th>ID</th><th>Nome</th><th>Email</th><th>Telefone</th><th>Tipo</th><th>Ações</th></tr>
            </thead>
            <tbody>
            <%
                List<Usuario> usuarios = (List<Usuario>) request.getAttribute("usuarios");
                if (usuarios != null) {
                    for (Usuario u : usuarios) {
                        String tipo = u.getTipoUsuario();
                        String badgeClass = "PROFESSOR".equals(tipo) ? "badge-blue" : "FUNCIONARIO".equals(tipo) ? "badge-orange" : "badge-green";
            %>
            <tr>
                <td style="color:#94a3b8;">#<%= u.getId() %></td>
                <td style="font-weight:500;"><%= u.getNome() %></td>
                <td style="color:#64748b;"><%= u.getEmail() %></td>
                <td><%= u.getTelefone() != null ? u.getTelefone() : "-" %></td>
                <td><span class="badge <%= badgeClass %>"><%= tipo %></span></td>
                <td><a href="${pageContext.request.contextPath}/usuarios?acao=editar&id=<%= u.getId() %>" class="btn btn-outline btn-sm">Editar</a></td>
            </tr>
            <% } } %>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>
