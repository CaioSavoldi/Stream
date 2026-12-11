package com.Stream.Stream.controller;

import java.util.List;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import com.Stream.Stream.model.Conteudo;
import com.Stream.Stream.model.Video;
import com.Stream.Stream.service.ConteudoService;
import com.Stream.Stream.service.VideoService;

@RequestMapping("/conteudos")
@RestController
public class ConteudoController {

    private final ConteudoService conteudoService;
    private final VideoService videoService;

    public ConteudoController(ConteudoService conteudoService, VideoService videoService) {
        this.conteudoService = conteudoService;
        this.videoService = videoService;
    }

    @GetMapping
    public List<Conteudo> listar(@RequestParam(required = false) String genero) {
        return conteudoService.listar(genero);
    }

    @GetMapping("/{id}")
    public ResponseEntity<Conteudo> buscarPorId(@PathVariable Long id) {
        Conteudo conteudo = conteudoService.buscarPorId(id);
        if (conteudo == null) {
            return ResponseEntity.notFound().build();
        }

        return ResponseEntity.ok(conteudo);
    }

    @PostMapping
    public ResponseEntity<Conteudo> cadastrar(@RequestBody Conteudo conteudo) {
        Conteudo salvo = conteudoService.cadastrar(conteudo);
        return ResponseEntity.status(HttpStatus.CREATED).body(salvo);
    }

    @PutMapping("/{id}")
    public ResponseEntity<Conteudo> atualizar(@PathVariable Long id, @RequestBody Conteudo conteudo) {
        Conteudo atualizado = conteudoService.atualizar(id, conteudo);
        if (atualizado == null) {
            return ResponseEntity.notFound().build();
        }

        return ResponseEntity.ok(atualizado);
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> excluir(@PathVariable Long id) {
        boolean excluiu = conteudoService.excluir(id);
        if (!excluiu) {
            return ResponseEntity.notFound().build();
        }

        return ResponseEntity.noContent().build();
    }

    @GetMapping("/{conteudoId}/videos")
    public List<Video> listarVideos(@PathVariable Long conteudoId) {
        return videoService.listar(conteudoId);
    }

    @PostMapping("/{conteudoId}/videos")
    public ResponseEntity<Video> cadastrarVideo(@PathVariable Long conteudoId, @RequestBody Video video) {
        Video salvo = videoService.cadastrar(conteudoId, video);
        if (salvo == null) {
            return ResponseEntity.notFound().build();
        }

        return ResponseEntity.status(HttpStatus.CREATED).body(salvo);
    }

}
