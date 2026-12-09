    package com.Stream.Stream;
    
    import org.springframework.web.bind.annotation.*;

    @RequestMapping ("/conteudos")
    @RestController

    public class ConteudoController {
    
        //Buscar conteudos
    
        @GetMapping
        public String listar() {
            return "Listando s conteudos aqui";
    
        }
        @GetMapping("/{id}")
        public String buscarPorId(@PathVariable Long id) {
            if (id < 100) {
                return "Id menor que 100";
            } else {
                return "Id é igual a 100 ou maior";
            }
        }

        @PostMapping
        public String cadastrar(@RequestBody Conteudo conteudo) {
            return "Cadastrando: " + conteudo.titulo();
        }

        // Alterar conteudo

        @PutMapping("/{id}")
        public String atualizar(@PathVariable Long id, @RequestBody Conteudo conteudo) {
            return "Alterando o conteúdo " + id + " para: " + conteudo.titulo();
        }

        @DeleteMapping("/{id}")
        public String deletar(@PathVariable Long id) {
            return "Deletando o conteúdo " + id;
        }
    }
    