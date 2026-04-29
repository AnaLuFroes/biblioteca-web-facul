package controller;

import java.io.*;
import java.sql.SQLException;
import java.util.List;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.Livro;
import model.LivroDAO;

@WebServlet("/livros")
public class LivroServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String acao = request.getParameter("acao");
        LivroDAO dao = new LivroDAO();

        try {
            if ("novo".equals(acao)) {
                request.getRequestDispatcher("/livros/form.jsp").forward(request, response);

            } else if ("editar".equals(acao)) {
                int id = Integer.parseInt(request.getParameter("id"));
                Livro l = dao.buscarPorId(id);
                request.setAttribute("livro", l);
                request.getRequestDispatcher("/livros/form.jsp").forward(request, response);

            } else if ("buscar".equals(acao)) {
                String termo = request.getParameter("termo");
                List<Livro> lista = dao.buscar(termo);
                request.setAttribute("livros", lista);
                request.getRequestDispatcher("/livros/lista.jsp").forward(request, response);

            } else {
                List<Livro> lista = dao.listarTodos();
                request.setAttribute("livros", lista);
                request.getRequestDispatcher("/livros/lista.jsp").forward(request, response);
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String acao = request.getParameter("acao");
        LivroDAO dao = new LivroDAO();
        Livro l = new Livro();
        l.setTitulo(request.getParameter("titulo"));
        l.setAutor(request.getParameter("autor"));
        l.setEditora(request.getParameter("editora"));
        l.setIsbn(request.getParameter("isbn"));
        l.setCategoria(request.getParameter("categoria"));
        l.setDescricao(request.getParameter("descricao"));
        try {
            l.setAnoPublicacao(Integer.parseInt(request.getParameter("anoPublicacao")));
            l.setQuantidadeDisponivel(Integer.parseInt(request.getParameter("quantidade")));
        } catch (NumberFormatException e) { }

        try {
            if ("atualizar".equals(acao)) {
                l.setId(Integer.parseInt(request.getParameter("id")));
                dao.atualizar(l);
            } else {
                dao.inserir(l);
            }
            response.sendRedirect("livros");
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}