package com.example.web.repository;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.example.web.model.Livro;

@Repository
public class LivroRepository {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    public List<Livro> listarTodos() {
        return buscar(null, null);
    }

    public int contarLivros() {
        String sql = "SELECT COUNT(*) FROM livro";
        return jdbcTemplate.queryForObject(sql, Integer.class);
    }

    public List<Livro> buscarPorTitulo(String termo) {
        return buscar(termo, null);
    }

    public List<Livro> listarAtePreco(double precoMaximo) {
        String sql = "SELECT * FROM livro WHERE preco <= ?";
        List<Livro> resultado = new ArrayList<>();

        for (Map<String, Object> linha : jdbcTemplate.queryForList(sql, precoMaximo)) {
            resultado.add(Livro.deMap(linha));
        }

        return resultado;
    }

    public void salvar(Livro livro) {
        String sql = "INSERT INTO livro (titulo, autor, ano, preco) VALUES (?, ?, ?, ?)";
        jdbcTemplate.update(sql, livro.getTitulo(), livro.getAutor(), livro.getAno(), livro.getPreco());
    }

    public double somarValorAcervo() {
        String sql = "SELECT SUM(preco) FROM livro";
        return jdbcTemplate.queryForObject(sql, Double.class);
    }

    public Livro buscarPorId(Long id) {
        String sql = "SELECT * FROM livro WHERE id = ?";
        List<Map<String, Object>> linhas = jdbcTemplate.queryForList(sql, id);

        if (linhas.isEmpty()) {
            return null;
        }

        return Livro.deMap(linhas.get(0));
    }

    public List<Livro> listarOrdenadoPor(String coluna) {
        return buscar(null, null, coluna);
    }

    public List<Livro> buscar(String termo, String autor) {
        return buscar(termo, autor, null);
    }

    public List<Livro> buscar(String termo, String autor, String ordem) {
        String sql = "SELECT * FROM livro";
        List<String> condicoes = new ArrayList<>();
        List<Object> parametros = new ArrayList<>();

        if (termo != null && !termo.isBlank()) {
            condicoes.add("titulo LIKE ?");
            parametros.add("%" + termo + "%");
        }
        if (autor != null && !autor.isBlank()) {
            condicoes.add("autor LIKE ?");
            parametros.add("%" + autor + "%");
        }
        if (!condicoes.isEmpty()) {
            sql += " WHERE " + String.join(" AND ", condicoes);
        }
        if (ordem != null && List.of("titulo", "autor", "ano", "preco").contains(ordem)) {
            sql += " ORDER BY " + ordem;
        }

        List<Livro> resultado = new ArrayList<>();
        for (Map<String, Object> linha : jdbcTemplate.queryForList(sql, parametros.toArray())) {
            resultado.add(Livro.deMap(linha));
        }

        return resultado;
    }

    public List<Livro> listarDoMesmoAutor(String autor, Long idAtual) {
        String sql = "SELECT * FROM livro WHERE autor = ? AND id <> ?";
        List<Livro> resultado = new ArrayList<>();

        for (Map<String, Object> linha : jdbcTemplate.queryForList(sql, autor, idAtual)) {
            resultado.add(Livro.deMap(linha));
        }

        return resultado;
    }

    public void atualizar(Livro livro) {
        String sql = "UPDATE livro SET titulo = ?, autor = ?, ano = ?, preco = ? WHERE id = ?";
        jdbcTemplate.update(sql, livro.getTitulo(), livro.getAutor(), livro.getAno(), livro.getPreco(), livro.getId());
    }

    public void delete(Long id) {
        String sql = "DELETE FROM livro WHERE id = ?";
        jdbcTemplate.update(sql, id);
    }
}
