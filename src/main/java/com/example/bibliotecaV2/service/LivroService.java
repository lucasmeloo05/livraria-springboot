package com.example.bibliotecaV2.service;

import com.example.bibliotecaV2.model.Livro;
import com.example.bibliotecaV2.repository.LivroRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.UUID;

@Service
public class LivroService {

    private final LivroRepository repository;

    public LivroService(LivroRepository repository) {
        this.repository = repository;
    }

    public List<Livro> listar() {
        return repository.findAll();
    }

    public Livro salvar(Livro livro) {
        return repository.save(livro);
    }

    public Livro atualizar(UUID id, Livro livroAtualizado) {
        return repository.findById(id)
                .map(livro -> {
                    livro.setNome(livroAtualizado.getNome());
                    livro.setAutor(livroAtualizado.getAutor());
                    livro.setDataLancamento(livroAtualizado.getDataLancamento());
                    livro.setGenero(livroAtualizado.getGenero());
                    return repository.save(livro);
                }).orElse(null);
    }

    public void deletar(UUID id) {
        repository.deleteById(id);
    }

    public List<Livro> buscarPorNome(String nome){
        return repository.findByNomeContainingIgnoreCase(nome);
    }
}
