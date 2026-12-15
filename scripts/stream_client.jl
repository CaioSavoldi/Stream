#!/usr/bin/env julia
#
# stream_client.jl - cliente HTTP em Julia para a Stream API.
#
# O Stream continua em Java; este script é só um consumidor da API REST.
# Ele usa HTTP.jl para as requisições e JSON3.jl para ler/escrever JSON.
#
# Preparação (uma vez):
#   julia --project=scripts -e 'using Pkg; Pkg.instantiate()'
#
# Uso:
#   julia --project=scripts scripts/stream_client.jl <comando> [argumentos]
#   julia --project=scripts scripts/stream_client.jl            # roda o demo
#
# A base da API pode ser trocada com STREAM_API_URL
# (padrão: http://localhost:8080).

using HTTP, JSON3

const BASE_URL = get(ENV, "STREAM_API_URL", "http://localhost:8080")

# ---------------------------------------------------------------------------
# Núcleo: uma requisição HTTP + parse da resposta.
# Retorna (status, dados), onde dados é nothing quando o corpo vem vazio (204).
# ---------------------------------------------------------------------------
function api(method, path; query = Dict{String,Any}(), body = nothing)
    headers = ["Accept" => "application/json"]
    url = BASE_URL * path
    tem_query = !isempty(query)

    resp = try
        if body === nothing
            tem_query ?
                HTTP.request(method, url; headers = headers, query = query) :
                HTTP.request(method, url; headers = headers)
        else
            push!(headers, "Content-Type" => "application/json")
            payload = body isa AbstractString ? body : JSON3.write(body)
            tem_query ?
                HTTP.request(method, url; headers = headers, query = query, body = payload) :
                HTTP.request(method, url; headers = headers, body = payload)
        end
    catch e
        # 4xx/5xx viram exceção por padrão; devolvemos a resposta normalmente.
        e isa HTTP.StatusError ? e.response : rethrow()
    end

    texto = String(resp.body)
    dados = isempty(texto) ? nothing : JSON3.read(texto)

    return resp.status, dados
end

# ---------------------------------------------------------------------------
# Conteúdos
# ---------------------------------------------------------------------------
listar_conteudos(; genero = nothing) =
    api("GET", "/conteudos";
        query = genero === nothing ? Dict{String,Any}() : Dict("genero" => genero))

buscar_conteudo(id) = api("GET", "/conteudos/$id")
criar_conteudo(conteudo) = api("POST", "/conteudos"; body = conteudo)
atualizar_conteudo(id, conteudo) = api("PUT", "/conteudos/$id"; body = conteudo)
excluir_conteudo(id) = api("DELETE", "/conteudos/$id")

# ---------------------------------------------------------------------------
# Vídeos
# ---------------------------------------------------------------------------
videos_do_conteudo(conteudo_id) = api("GET", "/conteudos/$conteudo_id/videos")
criar_video_no_conteudo(conteudo_id, video) =
    api("POST", "/conteudos/$conteudo_id/videos"; body = video)

# Atenção: a rota real é /videos/conteudos?conteudoId= (o README está desatualizado).
listar_videos(conteudo_id) =
    api("GET", "/videos/conteudos"; query = Dict("conteudoId" => conteudo_id))

buscar_video(id) = api("GET", "/videos/$id")
criar_video(conteudo_id, video) =
    api("POST", "/videos"; query = Dict("conteudoId" => conteudo_id), body = video)
atualizar_video(id, video) = api("PUT", "/videos/$id"; body = video)
atualizar_progresso(id, segundos) =
    api("PUT", "/videos/$id/progresso"; body = Dict("segundosAssistidos" => segundos))
excluir_video(id) = api("DELETE", "/videos/$id")

# ---------------------------------------------------------------------------
# CLI
# ---------------------------------------------------------------------------
const USO = """
Uso: julia --project=scripts scripts/stream_client.jl <comando> [argumentos]

Comandos:
  demo                                             Mostra a API em ação (somente leitura)
  listar [genero]                                  GET    /conteudos
  buscar <id>                                      GET    /conteudos/{id}
  criar <arquivo.json>                             POST   /conteudos
  atualizar <id> <arquivo.json>                     PUT    /conteudos/{id}
  excluir <id>                                     DELETE /conteudos/{id}
  videos <conteudoId>                              GET    /conteudos/{conteudoId}/videos
  criar-video-conteudo <conteudoId> <arquivo.json>  POST   /conteudos/{conteudoId}/videos
  listar-videos <conteudoId>                        GET    /videos/conteudos?conteudoId=
  buscar-video <id>                                GET    /videos/{id}
  criar-video <conteudoId> <arquivo.json>           POST   /videos?conteudoId=
  atualizar-video <id> <arquivo.json>               PUT    /videos/{id}
  progresso <videoId> <segundos>                    PUT    /videos/{videoId}/progresso
  excluir-video <id>                               DELETE /videos/{id}

Variável de ambiente:
  STREAM_API_URL   base da API (padrão: http://localhost:8080)

Exemplos:
  julia --project=scripts scripts/stream_client.jl listar
  julia --project=scripts scripts/stream_client.jl listar "Ficção científica"
  julia --project=scripts scripts/stream_client.jl criar scripts/exemplos/conteudo.json
  julia --project=scripts scripts/stream_client.jl criar-video 1 scripts/exemplos/video.json
  julia --project=scripts scripts/stream_client.jl progresso 1 120
"""

function imprimir((status, dados))
    println("HTTP $status")
    dados === nothing || println(JSON3.write(dados))
end

function erro(msg)
    println(stderr, "erro: ", msg)
    println(stderr, USO)
    exit(1)
end

ler_json(caminho) = JSON3.read(read(caminho, String))

function demo()
    println("Stream API em ", BASE_URL)
    status, conteudos = listar_conteudos()
    imprimir((status, conteudos))

    if status == 200 && !isempty(conteudos)
        primeiro = conteudos[1]
        println("\nVídeos de \"", primeiro.titulo, "\" (id ", primeiro.id, "):")
        imprimir(videos_do_conteudo(primeiro.id))
    end
end

function comando(args)
    cmd = args[1]
    resto = args[2:end]

    if cmd == "demo"
        demo()
    elseif cmd in ("ajuda", "-h", "--help")
        println(USO)
    elseif cmd == "listar"
        imprimir(listar_conteudos(; genero = isempty(resto) ? nothing : resto[1]))
    elseif cmd == "buscar"
        isempty(resto) && erro("informe o id")
        imprimir(buscar_conteudo(parse(Int, resto[1])))
    elseif cmd == "criar"
        isempty(resto) && erro("informe o arquivo JSON")
        imprimir(criar_conteudo(ler_json(resto[1])))
    elseif cmd == "atualizar"
        length(resto) < 2 && erro("informe o id e o arquivo JSON")
        imprimir(atualizar_conteudo(parse(Int, resto[1]), ler_json(resto[2])))
    elseif cmd == "excluir"
        isempty(resto) && erro("informe o id")
        imprimir(excluir_conteudo(parse(Int, resto[1])))
    elseif cmd == "videos"
        isempty(resto) && erro("informe o id do conteúdo")
        imprimir(videos_do_conteudo(parse(Int, resto[1])))
    elseif cmd == "criar-video-conteudo"
        length(resto) < 2 && erro("informe o id do conteúdo e o arquivo JSON")
        imprimir(criar_video_no_conteudo(parse(Int, resto[1]), ler_json(resto[2])))
    elseif cmd == "listar-videos"
        isempty(resto) && erro("informe o id do conteúdo")
        imprimir(listar_videos(parse(Int, resto[1])))
    elseif cmd == "buscar-video"
        isempty(resto) && erro("informe o id")
        imprimir(buscar_video(parse(Int, resto[1])))
    elseif cmd == "criar-video"
        length(resto) < 2 && erro("informe o id do conteúdo e o arquivo JSON")
        imprimir(criar_video(parse(Int, resto[1]), ler_json(resto[2])))
    elseif cmd == "atualizar-video"
        length(resto) < 2 && erro("informe o id e o arquivo JSON")
        imprimir(atualizar_video(parse(Int, resto[1]), ler_json(resto[2])))
    elseif cmd == "progresso"
        length(resto) < 2 && erro("informe o id do vídeo e os segundos")
        imprimir(atualizar_progresso(parse(Int, resto[1]), parse(Int, resto[2])))
    elseif cmd == "excluir-video"
        isempty(resto) && erro("informe o id")
        imprimir(excluir_video(parse(Int, resto[1])))
    else
        erro("comando desconhecido: $cmd")
    end
end

function main(args)
    try
        isempty(args) ? demo() : comando(args)
    catch e
        if e isa HTTP.ConnectError || e isa HTTP.RequestError || e isa Base.IOError
            println(stderr, "não foi possível falar com a API em ", BASE_URL)
            println(stderr, sprint(showerror, e))
            exit(1)
        end
        rethrow()
    end
end

main(ARGS)
