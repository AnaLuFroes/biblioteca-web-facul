package model;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class LivroDAO {

    public void inserir(Livro l) throws SQLException {
        String sql = "INSERT INTO livros (titulo, autor, editora, ano_publicacao, isbn, quantidade_disponivel, categoria, descricao) VALUES (?,?,?,?,?,?,?,?)";
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, l.getTitulo());
            ps.setString(2, l.getAutor());
            ps.setString(3, l.getEditora());
            ps.setInt(4, l.getAnoPublicacao());
            ps.setString(5, l.getIsbn());
            ps.setInt(6, l.getQuantidadeDisponivel());
            ps.setString(7, l.getCategoria());
            ps.setString(8, l.getDescricao());
            ps.executeUpdate();
        }
    }

    public List<Livro> listarTodos() throws SQLException {
        List<Livro> lista = new ArrayList<>();
        String sql = "SELECT * FROM livros";
        try (Connection con = ConnectionFactory.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                Livro l = new Livro();
                l.setId(rs.getInt("id"));
                l.setTitulo(rs.getString("titulo"));
                l.setAutor(rs.getString("autor"));
                l.setEditora(rs.getString("editora"));
                l.setQuantidadeDisponivel(rs.getInt("quantidade_disponivel"));
                l.setCategoria(rs.getString("categoria"));
                lista.add(l);
            }
        }
        return lista;
    }

    public List<Livro> buscar(String termo) throws SQLException {
        List<Livro> lista = new ArrayList<>();
        String sql = "SELECT * FROM livros WHERE titulo LIKE ? OR autor LIKE ? OR categoria LIKE ?";
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            String t = "%" + termo + "%";
            ps.setString(1, t);
            ps.setString(2, t);
            ps.setString(3, t);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Livro l = new Livro();
                l.setId(rs.getInt("id"));
                l.setTitulo(rs.getString("titulo"));
                l.setAutor(rs.getString("autor"));
                l.setQuantidadeDisponivel(rs.getInt("quantidade_disponivel"));
                l.setCategoria(rs.getString("categoria"));
                lista.add(l);
            }
        }
        return lista;
    }

    public Livro buscarPorId(int id) throws SQLException {
        String sql = "SELECT * FROM livros WHERE id = ?";
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Livro l = new Livro();
                l.setId(rs.getInt("id"));
                l.setTitulo(rs.getString("titulo"));
                l.setAutor(rs.getString("autor"));
                l.setEditora(rs.getString("editora"));
                l.setAnoPublicacao(rs.getInt("ano_publicacao"));
                l.setIsbn(rs.getString("isbn"));
                l.setQuantidadeDisponivel(rs.getInt("quantidade_disponivel"));
                l.setCategoria(rs.getString("categoria"));
                l.setDescricao(rs.getString("descricao"));
                return l;
            }
        }
        return null;
    }

    public void atualizar(Livro l) throws SQLException {
        String sql = "UPDATE livros SET titulo=?, autor=?, editora=?, ano_publicacao=?, quantidade_disponivel=?, categoria=? WHERE id=?";
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, l.getTitulo());
            ps.setString(2, l.getAutor());
            ps.setString(3, l.getEditora());
            ps.setInt(4, l.getAnoPublicacao());
            ps.setInt(5, l.getQuantidadeDisponivel());
            ps.setString(6, l.getCategoria());
            ps.setInt(7, l.getId());
            ps.executeUpdate();
        }
    }
}