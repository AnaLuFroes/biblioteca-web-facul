<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Usuario" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Usuário</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/estilo.css"/>
<body>
<nav class="navbar">
    <a class="brand" href="${pageContext.request.contextPath}/index.jsp">&#128218; Biblioteca</a>
    <a href="${pageContext.request.contextPath}/usuarios">Usuários</a>
    <a href="${pageContext.request.contextPath}/livros">Livros</a>
    <a href="${pageContext.request.contextPath}/emprestimos">Empréstimos</a>
</nav>
<div class="container">
<%  Usuario u = (Usuario) request.getAttribute("usuario");
    boolean editando = (u != null); %>
    <div class="page-header">
        <h1><%= editando ? "Editar Usuário" : "Novo Usuário" %></h1>
        <a href="${pageContext.request.contextPath}/usuarios" class="btn btn-outline">&#8592; Voltar</a>
    </div>
    <div class="card" style="max-width:560px;">
        <form method="post" action="${pageContext.request.contextPath}/usuarios">
            <input type="hidden" name="acao" value="<%= editando ? "atualizar" : "inserir" %>"/>
            <% if (editando) { %><input type="hidden" name="id" value="<%= u.getId() %>"/><% } %>
            <div class="form-group">
                <label>Nome completo</label>
                <input type="text" name="nome" required value="<%= editando ? u.getNome() : "" %>"/>
            </div>
            <div class="form-group">
                <label>Email</label>
                <input type="email" name="email" required value="<%= editando ? u.getEmail() : "" %>"/>
            </div>
            <div class="form-group">
                <label>Telefone</label>
                <input type="text" name="telefone" value="<%= editando && u.getTelefone()!=null ? u.getTelefone() : "" %>"/>
            </div>
            <div class="form-group">
                <label>Endereço</label>
                <input type="text" name="endereco" value="<%= editando && u.getEndereco()!=null ? u.getEndereco() : "" %>"/>
            </div>
            <div class="form-group">
                <label>Tipo de Usuário</label>
                <select name="tipoUsuario">
                    <option value="ESTUDANTE" <%= editando && "ESTUDANTE".equals(u.getTipoUsuario()) ? "selected" : "" %>>Estudante</option>
                    <option value="PROFESSOR" <%= editando && "PROFESSOR".equals(u.getTipoUsuario()) ? "selected" : "" %>>Professor</option>
                    <option value="FUNCIONARIO" <%= editando && "FUNCIONARIO".equals(u.getTipoUsuario()) ? "selected" : "" %>>Funcionário</option>
                </select>
            </div>
            <div class="form-actions">
                <button type="submit" class="btn btn-success">&#10003; Salvar</button>
                <a href="${pageContext.request.contextPath}/usuarios" class="btn btn-outline">Cancelar</a>
            </div>
        </form>
    </div>
</div>
</body>
</html>