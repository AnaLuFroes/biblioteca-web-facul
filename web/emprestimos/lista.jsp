<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, model.Emprestimo" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Empréstimos</title>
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
        <h1>Empréstimos Ativos</h1>
        <a href="${pageContext.request.contextPath}/emprestimos?acao=novo" class="btn btn-primary">+ Novo Empréstimo</a>
    </div>
    <div class="card">
        <table>
            <thead>
                <tr><th>ID</th><th>Usuário</th><th>Livro</th><th>Empréstimo</th><th>Devolução Prevista</th><th>Status</th><th>Ações</th></tr>
            </thead>
            <tbody>
            <%
                List<Emprestimo> emprestimos = (List<Emprestimo>) request.getAttribute("emprestimos");
                if (emprestimos != null) { for (Emprestimo e : emprestimos) { %>
            <tr>
                <td style="color:#94a3b8;">#<%= e.getId() %></td>
                <td style="font-weight:500;"><%= e.getNomeUsuario() %></td>
                <td style="color:#64748b;"><%= e.getTituloLivro() %></td>
                <td><%= e.getDataEmprestimo() %></td>
                <td><%= e.getDataDevolucaoPrevista() %></td>
                <td><span class="badge badge-blue"><%= e.getStatus() %></span></td>
                <td>
                    <a href="${pageContext.request.contextPath}/emprestimos?acao=devolver&id=<%= e.getId() %>" class="btn btn-danger btn-sm" onclick="return confirm('Confirmar devolução?')">Devolver</a>
                </td>
            </tr>
            <% } } %>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>