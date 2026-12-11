package com.Stream.Stream.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.Stream.Stream.model.Video;

public interface VideoRepository extends JpaRepository<Video, Long> {

    List<Video> findByConteudoIdOrderByTemporadaAscNumeroAsc(Long conteudoId);

}
