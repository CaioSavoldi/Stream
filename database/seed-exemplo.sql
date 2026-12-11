begin;

insert into public.conteudo (titulo, descricao, tipo, genero, url_capa, url_banner)
select 'A Volta dos que Não Foram', 'Depois de vinte anos sem sair da cidade, dois irmãos retornam ao lugar de onde nunca partiram. A estrada é longa. A distância, nenhuma.', 'FILME', 'Sátira · Drama', 'imagens/road-film.jpg', 'imagens/road-film.jpg'
where not exists (select 1 from public.conteudo where titulo = 'A Volta dos que Não Foram');

insert into public.conteudo (titulo, descricao, tipo, genero, url_capa, url_banner)
select 'A Trança do Rei Careca', 'O trono está por um fio. Quando a trança real desaparece, um monarca sem cabelos precisa descobrir quem ousou cortar sua linhagem.', 'FILME', 'Sátira · Drama histórico', 'imagens/rei-careca.jpg', 'imagens/rei-careca.jpg'
where not exists (select 1 from public.conteudo where titulo = 'A Trança do Rei Careca');

insert into public.conteudo (titulo, descricao, tipo, genero, url_capa, url_banner)
select 'Poeira em Alto Mar', 'A mil quilômetros da costa, uma capitã enfrenta uma tempestade de poeira. Sem terra à vista e sem um pano úmido, a tripulação precisa acertar as contas com o que varreu para debaixo do convés.', 'FILME', 'Sátira · Suspense', 'imagens/poeira-mar.jpg', 'imagens/poeira-mar.jpg'
where not exists (select 1 from public.conteudo where titulo = 'Poeira em Alto Mar');

insert into public.conteudo (titulo, descricao, tipo, genero, url_capa, url_banner)
select 'A Ida dos que Não Vieram', 'Uma cidade se despede de visitantes que nunca chegaram. Uma investigadora segue os rastros de uma ausência e descobre que o último a sair também não estava lá.', 'FILME', 'Sátira · Mistério', 'imagens/series.jpg', 'imagens/series.jpg'
where not exists (select 1 from public.conteudo where titulo = 'A Ida dos que Não Vieram');

insert into public.conteudo (titulo, descricao, tipo, genero, url_capa, url_banner)
select 'O Mudo que Gritou Alto', 'A única testemunha não disse uma palavra. Mesmo assim, seu depoimento acordou a cidade inteira. Agora, um tribunal precisa ouvir o silêncio antes que ele faça mais barulho.', 'FILME', 'Sátira · Suspense jurídico', 'imagens/mudo-gritou.jpg', 'imagens/mudo-gritou.jpg'
where not exists (select 1 from public.conteudo where titulo = 'O Mudo que Gritou Alto');

insert into public.conteudo (titulo, descricao, tipo, genero, url_capa, url_banner)
select 'A Trança da Vovó Careca', 'Uma herança sem testamento. Uma trança sem dona. Quando o único fio de verdade desaparece, Dona Norma precisa encarar os segredos de uma família que não tem um cabelo de inocente.', 'FILME', 'Sátira · Suspense', 'imagens/tranca-vovo.jpg', 'imagens/tranca-vovo.jpg'
where not exists (select 1 from public.conteudo where titulo = 'A Trança da Vovó Careca');

insert into public.conteudo (titulo, descricao, tipo, genero, url_capa, url_banner)
select 'Além do Horizonte', 'Em uma missão sem volta, uma astronauta descobre que a maior distância não está entre as estrelas, mas entre o que deixamos e o que buscamos.', 'FILME', 'Ficção científica', 'imagens/horizon.jpg', 'imagens/horizon.jpg'
where not exists (select 1 from public.conteudo where titulo = 'Além do Horizonte');

insert into public.conteudo (titulo, descricao, tipo, genero, url_capa, url_banner)
select 'A Última Estrada', 'Uma estrada, duas vidas e tudo aquilo que ficou por dizer. Uma viagem inesperada pelo coração do deserto.', 'FILME', 'Drama', 'imagens/road-film.jpg', 'imagens/road-film.jpg'
where not exists (select 1 from public.conteudo where titulo = 'A Última Estrada');

insert into public.conteudo (titulo, descricao, tipo, genero, url_capa, url_banner)
select 'Dias de Sol', 'Em uma pequena cidade à beira-mar, dois desconhecidos encontram um verão que muda a maneira de olhar para o mundo.', 'FILME', 'Romance', 'imagens/scene-1.jpg', 'imagens/scene-1.jpg'
where not exists (select 1 from public.conteudo where titulo = 'Dias de Sol');

insert into public.conteudo (titulo, descricao, tipo, genero, url_capa, url_banner)
select 'Azul Profundo', 'Uma jornada extraordinária pelas histórias silenciosas e pela vida imensa que habita nossos oceanos.', 'FILME', 'Natureza', 'imagens/scene-2.jpg', 'imagens/scene-2.jpg'
where not exists (select 1 from public.conteudo where titulo = 'Azul Profundo');

insert into public.conteudo (titulo, descricao, tipo, genero, url_capa, url_banner)
select 'Onde o Vento Nos Leva', 'Entre trens, encontros e cidades que guardam segredos, Hana embarca em uma jornada para descobrir o lugar a que realmente pertence.', 'ANIME', 'Drama · Fantasia', 'imagens/anime.jpg', 'imagens/anime.jpg'
where not exists (select 1 from public.conteudo where titulo = 'Onde o Vento Nos Leva');

insert into public.conteudo (titulo, descricao, tipo, genero, url_capa, url_banner)
select 'Lâmina de Outono', 'Sob as folhas vermelhas de um reino esquecido, um jovem guardião enfrenta o peso de uma promessa.', 'ANIME', 'Ação · Aventura', 'imagens/scene-3.jpg', 'imagens/scene-3.jpg'
where not exists (select 1 from public.conteudo where titulo = 'Lâmina de Outono');

insert into public.conteudo (titulo, descricao, tipo, genero, url_capa, url_banner)
select 'O Jardim Suspenso', 'Uma menina encontra um jardim entre as nuvens e a chave para um mundo que desapareceu.', 'ANIME', 'Fantasia', 'imagens/scene-4.jpg', 'imagens/scene-4.jpg'
where not exists (select 1 from public.conteudo where titulo = 'O Jardim Suspenso');

insert into public.conteudo (titulo, descricao, tipo, genero, url_capa, url_banner)
select 'Depois da Chuva', 'Nas ruas de uma cidade que nunca dorme, cada chuva traz de volta uma memória perdida.', 'ANIME', 'Mistério · Drama', 'imagens/scene-5.jpg', 'imagens/scene-5.jpg'
where not exists (select 1 from public.conteudo where titulo = 'Depois da Chuva');

insert into public.conteudo (titulo, descricao, tipo, genero, url_capa, url_banner)
select 'Maré Silenciosa', 'O desaparecimento de uma jovem leva uma investigadora de volta à sua cidade natal. À medida que a maré recua, segredos antigos vêm à superfície.', 'SERIE', 'Mistério · Drama', 'imagens/series.jpg', 'imagens/series.jpg'
where not exists (select 1 from public.conteudo where titulo = 'Maré Silenciosa');

insert into public.conteudo (titulo, descricao, tipo, genero, url_capa, url_banner)
select 'Arquivo Zero', 'Um arquivo sem nome. Uma investigação sem respostas. Um detetive que não pode mais confiar na própria memória.', 'SERIE', 'Suspense', 'imagens/scene-6.jpg', 'imagens/scene-6.jpg'
where not exists (select 1 from public.conteudo where titulo = 'Arquivo Zero');

insert into public.conteudo (titulo, descricao, tipo, genero, url_capa, url_banner)
select 'Órbita', 'Uma tripulação isolada recebe um sinal da Terra. O problema é que a Terra já não existe.', 'SERIE', 'Ficção científica', 'imagens/scene-7.jpg', 'imagens/scene-7.jpg'
where not exists (select 1 from public.conteudo where titulo = 'Órbita');

insert into public.conteudo (titulo, descricao, tipo, genero, url_capa, url_banner)
select 'Último Serviço', 'Entre o calor da cozinha e a pressão de recomeçar, uma chef busca o ingrediente que falta em sua própria história.', 'SERIE', 'Drama', 'imagens/scene-8.jpg', 'imagens/scene-8.jpg'
where not exists (select 1 from public.conteudo where titulo = 'Último Serviço');

insert into public.video (titulo, temporada, numero, url_youtube, fim_abertura_segundos, segundos_assistidos, conteudo_id)
select 'A Volta dos que Não Foram', NULL, NULL, 'https://www.youtube.com/watch?v=aqz-KE-bpKQ', NULL, 0, (select id from public.conteudo where titulo = 'A Volta dos que Não Foram' order by id limit 1)
where not exists (select 1 from public.video v join public.conteudo c on c.id = v.conteudo_id where c.titulo = 'A Volta dos que Não Foram' and v.titulo = 'A Volta dos que Não Foram' and v.temporada is not distinct from NULL and v.numero is not distinct from NULL);

insert into public.video (titulo, temporada, numero, url_youtube, fim_abertura_segundos, segundos_assistidos, conteudo_id)
select 'A Trança do Rei Careca', NULL, NULL, 'https://www.youtube.com/watch?v=eRsGyueVLvQ', NULL, 0, (select id from public.conteudo where titulo = 'A Trança do Rei Careca' order by id limit 1)
where not exists (select 1 from public.video v join public.conteudo c on c.id = v.conteudo_id where c.titulo = 'A Trança do Rei Careca' and v.titulo = 'A Trança do Rei Careca' and v.temporada is not distinct from NULL and v.numero is not distinct from NULL);

insert into public.video (titulo, temporada, numero, url_youtube, fim_abertura_segundos, segundos_assistidos, conteudo_id)
select 'Poeira em Alto Mar', NULL, NULL, 'https://www.youtube.com/watch?v=R6MlUcmOul8', NULL, 0, (select id from public.conteudo where titulo = 'Poeira em Alto Mar' order by id limit 1)
where not exists (select 1 from public.video v join public.conteudo c on c.id = v.conteudo_id where c.titulo = 'Poeira em Alto Mar' and v.titulo = 'Poeira em Alto Mar' and v.temporada is not distinct from NULL and v.numero is not distinct from NULL);

insert into public.video (titulo, temporada, numero, url_youtube, fim_abertura_segundos, segundos_assistidos, conteudo_id)
select 'A Ida dos que Não Vieram', NULL, NULL, 'https://www.youtube.com/watch?v=TLkA0RELQ1g', NULL, 0, (select id from public.conteudo where titulo = 'A Ida dos que Não Vieram' order by id limit 1)
where not exists (select 1 from public.video v join public.conteudo c on c.id = v.conteudo_id where c.titulo = 'A Ida dos que Não Vieram' and v.titulo = 'A Ida dos que Não Vieram' and v.temporada is not distinct from NULL and v.numero is not distinct from NULL);

insert into public.video (titulo, temporada, numero, url_youtube, fim_abertura_segundos, segundos_assistidos, conteudo_id)
select 'O Mudo que Gritou Alto', NULL, NULL, 'https://www.youtube.com/watch?v=WhWc3b3KhnY', NULL, 0, (select id from public.conteudo where titulo = 'O Mudo que Gritou Alto' order by id limit 1)
where not exists (select 1 from public.video v join public.conteudo c on c.id = v.conteudo_id where c.titulo = 'O Mudo que Gritou Alto' and v.titulo = 'O Mudo que Gritou Alto' and v.temporada is not distinct from NULL and v.numero is not distinct from NULL);

insert into public.video (titulo, temporada, numero, url_youtube, fim_abertura_segundos, segundos_assistidos, conteudo_id)
select 'A Trança da Vovó Careca', NULL, NULL, 'https://www.youtube.com/watch?v=Y-rmzh0PI3c', NULL, 0, (select id from public.conteudo where titulo = 'A Trança da Vovó Careca' order by id limit 1)
where not exists (select 1 from public.video v join public.conteudo c on c.id = v.conteudo_id where c.titulo = 'A Trança da Vovó Careca' and v.titulo = 'A Trança da Vovó Careca' and v.temporada is not distinct from NULL and v.numero is not distinct from NULL);

insert into public.video (titulo, temporada, numero, url_youtube, fim_abertura_segundos, segundos_assistidos, conteudo_id)
select 'Além do Horizonte', NULL, NULL, 'https://www.youtube.com/watch?v=mN0zPOpADL4', NULL, 0, (select id from public.conteudo where titulo = 'Além do Horizonte' order by id limit 1)
where not exists (select 1 from public.video v join public.conteudo c on c.id = v.conteudo_id where c.titulo = 'Além do Horizonte' and v.titulo = 'Além do Horizonte' and v.temporada is not distinct from NULL and v.numero is not distinct from NULL);

insert into public.video (titulo, temporada, numero, url_youtube, fim_abertura_segundos, segundos_assistidos, conteudo_id)
select 'A Última Estrada', NULL, NULL, 'https://www.youtube.com/watch?v=PVGeM40dABA', NULL, 0, (select id from public.conteudo where titulo = 'A Última Estrada' order by id limit 1)
where not exists (select 1 from public.video v join public.conteudo c on c.id = v.conteudo_id where c.titulo = 'A Última Estrada' and v.titulo = 'A Última Estrada' and v.temporada is not distinct from NULL and v.numero is not distinct from NULL);

insert into public.video (titulo, temporada, numero, url_youtube, fim_abertura_segundos, segundos_assistidos, conteudo_id)
select 'Dias de Sol', NULL, NULL, 'https://www.youtube.com/watch?v=_cMxraX_5RE', NULL, 0, (select id from public.conteudo where titulo = 'Dias de Sol' order by id limit 1)
where not exists (select 1 from public.video v join public.conteudo c on c.id = v.conteudo_id where c.titulo = 'Dias de Sol' and v.titulo = 'Dias de Sol' and v.temporada is not distinct from NULL and v.numero is not distinct from NULL);

insert into public.video (titulo, temporada, numero, url_youtube, fim_abertura_segundos, segundos_assistidos, conteudo_id)
select 'Azul Profundo', NULL, NULL, 'https://www.youtube.com/watch?v=UXqq0ZvbOnk', NULL, 0, (select id from public.conteudo where titulo = 'Azul Profundo' order by id limit 1)
where not exists (select 1 from public.video v join public.conteudo c on c.id = v.conteudo_id where c.titulo = 'Azul Profundo' and v.titulo = 'Azul Profundo' and v.temporada is not distinct from NULL and v.numero is not distinct from NULL);

insert into public.video (titulo, temporada, numero, url_youtube, fim_abertura_segundos, segundos_assistidos, conteudo_id)
select 'Episódio 1', 1, 1, 'https://www.youtube.com/watch?v=aqz-KE-bpKQ', 20, 0, (select id from public.conteudo where titulo = 'Onde o Vento Nos Leva' order by id limit 1)
where not exists (select 1 from public.video v join public.conteudo c on c.id = v.conteudo_id where c.titulo = 'Onde o Vento Nos Leva' and v.titulo = 'Episódio 1' and v.temporada is not distinct from 1 and v.numero is not distinct from 1);

insert into public.video (titulo, temporada, numero, url_youtube, fim_abertura_segundos, segundos_assistidos, conteudo_id)
select 'Episódio 2', 1, 2, 'https://www.youtube.com/watch?v=eRsGyueVLvQ', 20, 0, (select id from public.conteudo where titulo = 'Onde o Vento Nos Leva' order by id limit 1)
where not exists (select 1 from public.video v join public.conteudo c on c.id = v.conteudo_id where c.titulo = 'Onde o Vento Nos Leva' and v.titulo = 'Episódio 2' and v.temporada is not distinct from 1 and v.numero is not distinct from 2);

insert into public.video (titulo, temporada, numero, url_youtube, fim_abertura_segundos, segundos_assistidos, conteudo_id)
select 'Episódio 3', 1, 3, 'https://www.youtube.com/watch?v=R6MlUcmOul8', 20, 0, (select id from public.conteudo where titulo = 'Onde o Vento Nos Leva' order by id limit 1)
where not exists (select 1 from public.video v join public.conteudo c on c.id = v.conteudo_id where c.titulo = 'Onde o Vento Nos Leva' and v.titulo = 'Episódio 3' and v.temporada is not distinct from 1 and v.numero is not distinct from 3);

insert into public.video (titulo, temporada, numero, url_youtube, fim_abertura_segundos, segundos_assistidos, conteudo_id)
select 'Episódio 1', 1, 1, 'https://www.youtube.com/watch?v=TLkA0RELQ1g', 20, 0, (select id from public.conteudo where titulo = 'Lâmina de Outono' order by id limit 1)
where not exists (select 1 from public.video v join public.conteudo c on c.id = v.conteudo_id where c.titulo = 'Lâmina de Outono' and v.titulo = 'Episódio 1' and v.temporada is not distinct from 1 and v.numero is not distinct from 1);

insert into public.video (titulo, temporada, numero, url_youtube, fim_abertura_segundos, segundos_assistidos, conteudo_id)
select 'Episódio 2', 1, 2, 'https://www.youtube.com/watch?v=WhWc3b3KhnY', 20, 0, (select id from public.conteudo where titulo = 'Lâmina de Outono' order by id limit 1)
where not exists (select 1 from public.video v join public.conteudo c on c.id = v.conteudo_id where c.titulo = 'Lâmina de Outono' and v.titulo = 'Episódio 2' and v.temporada is not distinct from 1 and v.numero is not distinct from 2);

insert into public.video (titulo, temporada, numero, url_youtube, fim_abertura_segundos, segundos_assistidos, conteudo_id)
select 'Episódio 3', 1, 3, 'https://www.youtube.com/watch?v=Y-rmzh0PI3c', 20, 0, (select id from public.conteudo where titulo = 'Lâmina de Outono' order by id limit 1)
where not exists (select 1 from public.video v join public.conteudo c on c.id = v.conteudo_id where c.titulo = 'Lâmina de Outono' and v.titulo = 'Episódio 3' and v.temporada is not distinct from 1 and v.numero is not distinct from 3);

insert into public.video (titulo, temporada, numero, url_youtube, fim_abertura_segundos, segundos_assistidos, conteudo_id)
select 'O Jardim Suspenso', NULL, NULL, 'https://www.youtube.com/watch?v=mN0zPOpADL4', NULL, 0, (select id from public.conteudo where titulo = 'O Jardim Suspenso' order by id limit 1)
where not exists (select 1 from public.video v join public.conteudo c on c.id = v.conteudo_id where c.titulo = 'O Jardim Suspenso' and v.titulo = 'O Jardim Suspenso' and v.temporada is not distinct from NULL and v.numero is not distinct from NULL);

insert into public.video (titulo, temporada, numero, url_youtube, fim_abertura_segundos, segundos_assistidos, conteudo_id)
select 'Episódio 1', 1, 1, 'https://www.youtube.com/watch?v=PVGeM40dABA', 20, 0, (select id from public.conteudo where titulo = 'Depois da Chuva' order by id limit 1)
where not exists (select 1 from public.video v join public.conteudo c on c.id = v.conteudo_id where c.titulo = 'Depois da Chuva' and v.titulo = 'Episódio 1' and v.temporada is not distinct from 1 and v.numero is not distinct from 1);

insert into public.video (titulo, temporada, numero, url_youtube, fim_abertura_segundos, segundos_assistidos, conteudo_id)
select 'Episódio 2', 1, 2, 'https://www.youtube.com/watch?v=_cMxraX_5RE', 20, 0, (select id from public.conteudo where titulo = 'Depois da Chuva' order by id limit 1)
where not exists (select 1 from public.video v join public.conteudo c on c.id = v.conteudo_id where c.titulo = 'Depois da Chuva' and v.titulo = 'Episódio 2' and v.temporada is not distinct from 1 and v.numero is not distinct from 2);

insert into public.video (titulo, temporada, numero, url_youtube, fim_abertura_segundos, segundos_assistidos, conteudo_id)
select 'Episódio 3', 1, 3, 'https://www.youtube.com/watch?v=UXqq0ZvbOnk', 20, 0, (select id from public.conteudo where titulo = 'Depois da Chuva' order by id limit 1)
where not exists (select 1 from public.video v join public.conteudo c on c.id = v.conteudo_id where c.titulo = 'Depois da Chuva' and v.titulo = 'Episódio 3' and v.temporada is not distinct from 1 and v.numero is not distinct from 3);

insert into public.video (titulo, temporada, numero, url_youtube, fim_abertura_segundos, segundos_assistidos, conteudo_id)
select 'Episódio 1', 1, 1, 'https://www.youtube.com/watch?v=aqz-KE-bpKQ', 20, 0, (select id from public.conteudo where titulo = 'Maré Silenciosa' order by id limit 1)
where not exists (select 1 from public.video v join public.conteudo c on c.id = v.conteudo_id where c.titulo = 'Maré Silenciosa' and v.titulo = 'Episódio 1' and v.temporada is not distinct from 1 and v.numero is not distinct from 1);

insert into public.video (titulo, temporada, numero, url_youtube, fim_abertura_segundos, segundos_assistidos, conteudo_id)
select 'Episódio 2', 1, 2, 'https://www.youtube.com/watch?v=eRsGyueVLvQ', 20, 0, (select id from public.conteudo where titulo = 'Maré Silenciosa' order by id limit 1)
where not exists (select 1 from public.video v join public.conteudo c on c.id = v.conteudo_id where c.titulo = 'Maré Silenciosa' and v.titulo = 'Episódio 2' and v.temporada is not distinct from 1 and v.numero is not distinct from 2);

insert into public.video (titulo, temporada, numero, url_youtube, fim_abertura_segundos, segundos_assistidos, conteudo_id)
select 'Episódio 3', 1, 3, 'https://www.youtube.com/watch?v=R6MlUcmOul8', 20, 0, (select id from public.conteudo where titulo = 'Maré Silenciosa' order by id limit 1)
where not exists (select 1 from public.video v join public.conteudo c on c.id = v.conteudo_id where c.titulo = 'Maré Silenciosa' and v.titulo = 'Episódio 3' and v.temporada is not distinct from 1 and v.numero is not distinct from 3);

insert into public.video (titulo, temporada, numero, url_youtube, fim_abertura_segundos, segundos_assistidos, conteudo_id)
select 'Episódio 1', 1, 1, 'https://www.youtube.com/watch?v=TLkA0RELQ1g', 20, 0, (select id from public.conteudo where titulo = 'Arquivo Zero' order by id limit 1)
where not exists (select 1 from public.video v join public.conteudo c on c.id = v.conteudo_id where c.titulo = 'Arquivo Zero' and v.titulo = 'Episódio 1' and v.temporada is not distinct from 1 and v.numero is not distinct from 1);

insert into public.video (titulo, temporada, numero, url_youtube, fim_abertura_segundos, segundos_assistidos, conteudo_id)
select 'Episódio 2', 1, 2, 'https://www.youtube.com/watch?v=WhWc3b3KhnY', 20, 0, (select id from public.conteudo where titulo = 'Arquivo Zero' order by id limit 1)
where not exists (select 1 from public.video v join public.conteudo c on c.id = v.conteudo_id where c.titulo = 'Arquivo Zero' and v.titulo = 'Episódio 2' and v.temporada is not distinct from 1 and v.numero is not distinct from 2);

insert into public.video (titulo, temporada, numero, url_youtube, fim_abertura_segundos, segundos_assistidos, conteudo_id)
select 'Episódio 3', 1, 3, 'https://www.youtube.com/watch?v=Y-rmzh0PI3c', 20, 0, (select id from public.conteudo where titulo = 'Arquivo Zero' order by id limit 1)
where not exists (select 1 from public.video v join public.conteudo c on c.id = v.conteudo_id where c.titulo = 'Arquivo Zero' and v.titulo = 'Episódio 3' and v.temporada is not distinct from 1 and v.numero is not distinct from 3);

insert into public.video (titulo, temporada, numero, url_youtube, fim_abertura_segundos, segundos_assistidos, conteudo_id)
select 'Episódio 1', 1, 1, 'https://www.youtube.com/watch?v=mN0zPOpADL4', 20, 0, (select id from public.conteudo where titulo = 'Órbita' order by id limit 1)
where not exists (select 1 from public.video v join public.conteudo c on c.id = v.conteudo_id where c.titulo = 'Órbita' and v.titulo = 'Episódio 1' and v.temporada is not distinct from 1 and v.numero is not distinct from 1);

insert into public.video (titulo, temporada, numero, url_youtube, fim_abertura_segundos, segundos_assistidos, conteudo_id)
select 'Episódio 2', 1, 2, 'https://www.youtube.com/watch?v=PVGeM40dABA', 20, 0, (select id from public.conteudo where titulo = 'Órbita' order by id limit 1)
where not exists (select 1 from public.video v join public.conteudo c on c.id = v.conteudo_id where c.titulo = 'Órbita' and v.titulo = 'Episódio 2' and v.temporada is not distinct from 1 and v.numero is not distinct from 2);

insert into public.video (titulo, temporada, numero, url_youtube, fim_abertura_segundos, segundos_assistidos, conteudo_id)
select 'Episódio 3', 1, 3, 'https://www.youtube.com/watch?v=_cMxraX_5RE', 20, 0, (select id from public.conteudo where titulo = 'Órbita' order by id limit 1)
where not exists (select 1 from public.video v join public.conteudo c on c.id = v.conteudo_id where c.titulo = 'Órbita' and v.titulo = 'Episódio 3' and v.temporada is not distinct from 1 and v.numero is not distinct from 3);

insert into public.video (titulo, temporada, numero, url_youtube, fim_abertura_segundos, segundos_assistidos, conteudo_id)
select 'Episódio 1', 1, 1, 'https://www.youtube.com/watch?v=UXqq0ZvbOnk', 20, 0, (select id from public.conteudo where titulo = 'Último Serviço' order by id limit 1)
where not exists (select 1 from public.video v join public.conteudo c on c.id = v.conteudo_id where c.titulo = 'Último Serviço' and v.titulo = 'Episódio 1' and v.temporada is not distinct from 1 and v.numero is not distinct from 1);

insert into public.video (titulo, temporada, numero, url_youtube, fim_abertura_segundos, segundos_assistidos, conteudo_id)
select 'Episódio 2', 1, 2, 'https://www.youtube.com/watch?v=aqz-KE-bpKQ', 20, 0, (select id from public.conteudo where titulo = 'Último Serviço' order by id limit 1)
where not exists (select 1 from public.video v join public.conteudo c on c.id = v.conteudo_id where c.titulo = 'Último Serviço' and v.titulo = 'Episódio 2' and v.temporada is not distinct from 1 and v.numero is not distinct from 2);

insert into public.video (titulo, temporada, numero, url_youtube, fim_abertura_segundos, segundos_assistidos, conteudo_id)
select 'Episódio 3', 1, 3, 'https://www.youtube.com/watch?v=eRsGyueVLvQ', 20, 0, (select id from public.conteudo where titulo = 'Último Serviço' order by id limit 1)
where not exists (select 1 from public.video v join public.conteudo c on c.id = v.conteudo_id where c.titulo = 'Último Serviço' and v.titulo = 'Episódio 3' and v.temporada is not distinct from 1 and v.numero is not distinct from 3);

commit;
