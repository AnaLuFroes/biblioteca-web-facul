<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, model.Livro" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Livros</title>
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
        <h1>Livros</h1>
        <a href="${pageContext.request.contextPath}/livros?acao=novo" class="btn btn-primary">+ Novo Livro</a>
    </div>
    <div class="card">
        <form method="get" action="${pageContext.request.contextPath}/livros" class="search-bar">
            <input type="hidden" name="acao" value="buscar"/>
            <input type="text" name="termo" placeholder="Título, autor ou categoria..."/>
            <button type="submit" class="btn btn-outline">Buscar</button>
            <a href="${pageContext.request.contextPath}/livros" class="btn btn-outline">Ver todos</a>
        </form>
        <table>
            <thead>
                <tr><th>ID</th><th>Título</th><th>Autor</th><th>Categoria</th><th>Disponível</th><th>Ações</th></tr>
            </thead>
            <tbody>
            <%
                List<Livro> livros = (List<Livro>) request.getAttribute("livros");
                if (livros != null) { for (Livro l : livros) { %>
            <tr>
                <td style="color:#94a3b8;">#<%= l.getId() %></td>
                <td style="font-weight:500;"><%= l.getTitulo() %></td>
                <td style="color:#64748b;"><%= l.getAutor() %></td>
                <td><span class="badge badge-gray"><%= l.getCategoria() != null ? l.getCategoria() : "-" %></span></td>
                <td class="<%= l.getQuantidadeDisponivel() > 0 ? "disponivel" : "indisponivel" %>">
                    <%= l.getQuantidadeDisponivel() %> exemplar(es)
                </td>
                <td><a href="${pageContext.request.contextPath}/livros?acao=editar&id=<%= l.getId() %>" class="btn btn-outline btn-sm">Editar</a></td>
            </tr>
            <% } } %>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>