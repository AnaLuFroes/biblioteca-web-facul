<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Livro" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Livro</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/estilo.css"/>
<body>
<nav class="navbar">
    <a class="brand" href="${pageContext.request.contextPath}/index.jsp">&#128218; Biblioteca</a>
    <a href="${pageContext.request.contextPath}/usuarios">Usuários</a>
    <a href="${pageContext.request.contextPath}/livros">Livros</a>
    <a href="${pageContext.request.contextPath}/emprestimos">Empréstimos</a>
</nav>
<div class="container">
<%  Livro l = (Livro) request.getAttribute("livro");
    boolean editando = (l != null); %>
    <div class="page-header">
        <h1><%= editando ? "Editar Livro" : "Novo Livro" %></h1>
        <a href="${pageContext.request.contextPath}/livros" class="btn btn-outline">&#8592; Voltar</a>
    </div>
    <div class="card" style="max-width:560px;">
        <form method="post" action="${pageContext.request.contextPath}/livros">
            <input type="hidden" name="acao" value="<%= editando ? "atualizar" : "inserir" %>"/>
            <% if (editando) { %><input type="hidden" name="id" value="<%= l.getId() %>"/><% } %>
            <div class="form-group">
                <label>Título</label>
                <input type="text" name="titulo" required value="<%= editando ? l.getTitulo() : "" %>"/>
            </div>
            <div class="form-group">
                <label>Autor</label>
                <input type="text" name="autor" required value="<%= editando ? l.getAutor() : "" %>"/>
            </div>
            <div class="form-group">
                <label>Editora</label>
                <input type="text" name="editora" value="<%= editando && l.getEditora()!=null ? l.getEditora() : "" %>"/>
            </div>
            <div style="display:grid; grid-template-columns:1fr 1fr; gap:16px;">
                <div class="form-group">
                    <label>Ano de Publicação</label>
                    <input type="number" name="anoPublicacao" value="<%= editando ? l.getAnoPublicacao() : "" %>"/>
                </div>
                <div class="form-group">
                    <label>Quantidade Disponível</label>
                    <input type="number" name="quantidade" required value="<%= editando ? l.getQuantidadeDisponivel() : "0" %>"/>
                </div>
            </div>
            <div style="display:grid; grid-template-columns:1fr 1fr; gap:16px;">
                <div class="form-group">
                    <label>ISBN</label>
                    <input type="text" name="isbn" value="<%= editando && l.getIsbn()!=null ? l.getIsbn() : "" %>"/>
                </div>
                <div class="form-group">
                    <label>Categoria</label>
                    <input type="text" name="categoria" value="<%= editando && l.getCategoria()!=null ? l.getCategoria() : "" %>"/>
                </div>
            </div>
            <div class="form-group">
                <label>Descrição</label>
                <textarea name="descricao" rows="3"><%= editando && l.getDescricao()!=null ? l.getDescricao() : "" %></textarea>
            </div>
            <div class="form-actions">
                <button type="submit" class="btn btn-success">&#10003; Salvar</button>
                <a href="${pageContext.request.contextPath}/livros" class="btn btn-outline">Cancelar</a>
            </div>
            </div>
        </form>
    </div>
</div>
</body>
</html>