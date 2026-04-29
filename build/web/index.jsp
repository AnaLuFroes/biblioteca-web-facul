<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Sistema de Biblioteca</title>
    <link rel="stylesheet" href="estilo.css"/>
</head>
<body>
<nav class="navbar">
    <a class="brand" href="index.jsp">&#128218; Biblioteca</a>
    <a href="usuarios" class="ativo">Usuários</a>
    <a href="livros">Livros</a>
    <a href="emprestimos">Empréstimos</a>
</nav>

<div class="container">
    <h1 style="font-size:26px; font-weight:700; color:#1e293b; margin-bottom:8px;">Sistema de Biblioteca</h1>
    <p style="color:#64748b;">Gerencie usuários, livros e empréstimos em um só lugar.</p>

    <div class="home-grid">
        <a href="usuarios" class="home-card">
            <div class="icon icon-blue">&#128100;</div>
            <h2>Usuários</h2>
            <p>Cadastre e consulte estudantes, professores e funcionários.</p>
        </a>
        <a href="livros" class="home-card">
            <div class="icon icon-purple">&#128218;</div>
            <h2>Livros</h2>
            <p>Gerencie o acervo, categorias e disponibilidade dos livros.</p>
        </a>
        <a href="emprestimos" class="home-card">
            <div class="icon icon-orange">&#128257;</div>
            <h2>Empréstimos</h2>
            <p>Registre empréstimos e devoluções de forma simples.</p>
        </a>
    </div>
</div>
</body>
</html>