<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, model.Usuario, model.Livro" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Novo Empréstimo</title>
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
        <h1>Novo Empréstimo</h1>
        <a href="${pageContext.request.contextPath}/emprestimos" class="btn btn-outline">&#8592; Voltar</a>
    </div>
    <div class="card" style="max-width:560px;">
        <div class="alert alert-info">O prazo de devolução será de 14 dias a partir de hoje.</div>
        <form method="post" action="${pageContext.request.contextPath}/emprestimos">
            <div class="form-group">
                <label>Usuário</label>
                <select name="idUsuario" required>
                    <option value="">-- Selecione um usuário --</option>
                    <%
                        List<Usuario> usuarios = (List<Usuario>) request.getAttribute("usuarios");
                        if (usuarios != null) { for (Usuario u : usuarios) { %>
                    <option value="<%= u.getId() %>"><%= u.getNome() %> &mdash; <%= u.getTipoUsuario() %></option>
                    <% } } %>
                </select>
            </div>
            <div class="form-group">
                <label>Livro</label>
                <select name="idLivro" required>
                    <option value="">-- Selecione um livro --</option>
                    <%
                        List<Livro> livros = (List<Livro>) request.getAttribute("livros");
                        if (livros != null) { for (Livro l : livros) {
                            if (l.getQuantidadeDisponivel() > 0) { %>
                    <option value="<%= l.getId() %>"><%= l.getTitulo() %> &mdash; <%= l.getAutor() %> (<%= l.getQuantidadeDisponivel() %> disponível)</option>
                    <% } } } %>
                </select>
            </div>
            <div class="form-actions">
                <button type="submit" class="btn btn-success">&#10003; Registrar Empréstimo</button>
                <a href="${pageContext.request.contextPath}/emprestimos" class="btn btn-outline">Cancelar</a>
            </div>
        </form>
    </div>
</div>
</body>
</html>