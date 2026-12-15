package com.Stream.Stream.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.Stream.Stream.model.Conteudo;

public interface ConteudoRepository extends JpaRepository<Conteudo, Long> {

    List<Conteudo> findByGeneroContainingIgnoreCase(String genero);

}
