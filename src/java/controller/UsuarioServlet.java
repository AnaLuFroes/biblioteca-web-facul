package controller;

import java.io.*;
import java.sql.SQLException;
import java.util.List;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.Usuario;
import model.UsuarioDAO;

@WebServlet("/usuarios")
public class UsuarioServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String acao = request.getParameter("acao");
        UsuarioDAO dao = new UsuarioDAO();

        try {
            if ("novo".equals(acao)) {
                request.getRequestDispatcher("/usuarios/form.jsp").forward(request, response);

            } else if ("editar".equals(acao)) {
                int id = Integer.parseInt(request.getParameter("id"));
                Usuario u = dao.buscarPorId(id);
                request.setAttribute("usuario", u);
                request.getRequestDispatcher("/usuarios/form.jsp").forward(request, response);

            } else if ("buscar".equals(acao)) {
                String nome = request.getParameter("nome");
                List<Usuario> lista = dao.buscarPorNome(nome);
                request.setAttribute("usuarios", lista);
                request.getRequestDispatcher("/usuarios/lista.jsp").forward(request, response);

            } else {
                List<Usuario> lista = dao.listarTodos();
                request.setAttribute("usuarios", lista);
                request.getRequestDispatcher("/usuarios/lista.jsp").forward(request, response);
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String acao = request.getParameter("acao");
        UsuarioDAO dao = new UsuarioDAO();
        Usuario u = new Usuario();
        u.setNome(request.getParameter("nome"));
        u.setEmail(request.getParameter("email"));
        u.setTelefone(request.getParameter("telefone"));
        u.setEndereco(request.getParameter("endereco"));
        u.setTipoUsuario(request.getParameter("tipoUsuario"));

        try {
            if ("atualizar".equals(acao)) {
                u.setId(Integer.parseInt(request.getParameter("id")));
                dao.atualizar(u);
            } else {
                dao.inserir(u);
            }
            response.sendRedirect("usuarios");
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}
