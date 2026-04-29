package model;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class EmprestimoDAO {

    public void inserir(Emprestimo e) throws SQLException {
        String sql = "INSERT INTO emprestimos (id_usuario, id_livro, data_emprestimo, data_devolucao_prevista, status) VALUES (?,?,?,?,?)";
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, e.getIdUsuario());
            ps.setInt(2, e.getIdLivro());
            ps.setDate(3, new java.sql.Date(System.currentTimeMillis()));
            ps.setDate(4, java.sql.Date.valueOf(java.time.LocalDate.now().plusDays(14)));
            ps.setString(5, "ATIVO");
            ps.executeUpdate();
        }
        // Diminui quantidade disponível
        String upd = "UPDATE livros SET quantidade_disponivel = quantidade_disponivel - 1 WHERE id = ?";
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(upd)) {
            ps.setInt(1, e.getIdLivro());
            ps.executeUpdate();
        }
    }

    public List<Emprestimo> listarAtivos() throws SQLException {
        List<Emprestimo> lista = new ArrayList<>();
        String sql = "SELECT e.*, u.nome as nome_usuario, l.titulo as titulo_livro " +
                     "FROM emprestimos e JOIN usuarios u ON e.id_usuario=u.id JOIN livros l ON e.id_livro=l.id " +
                     "WHERE e.status = 'ATIVO'";
        try (Connection con = ConnectionFactory.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                Emprestimo emp = new Emprestimo();
                emp.setId(rs.getInt("id"));
                emp.setIdUsuario(rs.getInt("id_usuario"));
                emp.setIdLivro(rs.getInt("id_livro"));
                emp.setDataEmprestimo(rs.getDate("data_emprestimo"));
                emp.setDataDevolucaoPrevista(rs.getDate("data_devolucao_prevista"));
                emp.setStatus(rs.getString("status"));
                emp.setNomeUsuario(rs.getString("nome_usuario"));
                emp.setTituloLivro(rs.getString("titulo_livro"));
                lista.add(emp);
            }
        }
        return lista;
    }

    public void devolver(int id) throws SQLException {
        // Busca o id do livro
        String sel = "SELECT id_livro FROM emprestimos WHERE id = ?";
        int idLivro = 0;
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(sel)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) idLivro = rs.getInt("id_livro");
        }
        // Atualiza emprestimo
        String sql = "UPDATE emprestimos SET status='DEVOLVIDO', data_devolucao_real=? WHERE id=?";
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setDate(1, new java.sql.Date(System.currentTimeMillis()));
            ps.setInt(2, id);
            ps.executeUpdate();
        }
        // Devolve quantidade ao livro
        if (idLivro > 0) {
            String upd = "UPDATE livros SET quantidade_disponivel = quantidade_disponivel + 1 WHERE id = ?";
            try (Connection con = ConnectionFactory.getConnection();
                 PreparedStatement ps = con.prepareStatement(upd)) {
                ps.setInt(1, idLivro);
                ps.executeUpdate();
            }
        }
    }
}
