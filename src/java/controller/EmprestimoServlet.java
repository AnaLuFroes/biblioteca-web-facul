package controller;

import java.io.*;
import java.sql.SQLException;
import java.util.List;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.Emprestimo;
import model.EmprestimoDAO;
import model.LivroDAO;
import model.UsuarioDAO;

@WebServlet("/emprestimos")
public class EmprestimoServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String acao = request.getParameter("acao");
        EmprestimoDAO dao = new EmprestimoDAO();

        try {
            if ("novo".equals(acao)) {
                request.setAttribute("usuarios", new UsuarioDAO().listarTodos());
                request.setAttribute("livros", new LivroDAO().listarTodos());
                request.getRequestDispatcher("/emprestimos/form.jsp").forward(request, response);

            } else if ("devolver".equals(acao)) {
                int id = Integer.parseInt(request.getParameter("id"));
                dao.devolver(id);
                response.sendRedirect("emprestimos");

            } else {
                List<Emprestimo> lista = dao.listarAtivos();
                request.setAttribute("emprestimos", lista);
                request.getRequestDispatcher("/emprestimos/lista.jsp").forward(request, response);
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        EmprestimoDAO dao = new EmprestimoDAO();
        Emprestimo e = new Emprestimo();
        e.setIdUsuario(Integer.parseInt(request.getParameter("idUsuario")));
        e.setIdLivro(Integer.parseInt(request.getParameter("idLivro")));

        try {
            dao.inserir(e);
            response.sendRedirect("emprestimos");
        } catch (SQLException ex) {
            throw new ServletException(ex);
        }
    }
}