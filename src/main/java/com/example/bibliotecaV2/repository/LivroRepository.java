package com.example.bibliotecaV2.repository;

import com.example.bibliotecaV2.model.Livro;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.UUID;

public interface LivroRepository extends JpaRepository<Livro, UUID> {

    List<Livro> findByNomeContainingIgnoreCase(String nome);

}
