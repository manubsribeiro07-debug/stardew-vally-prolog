/* ======================================================================
   SISTEMA DE GERENCIAMENTO AGRÍCOLA, PROGRESSÃO E TOMADA DE DECISÕES
   EM STARDEW VALLEY UTILIZANDO PROGRAMAÇÃO LÓGICA
   %:- https://swish.swi-prolog.org/p/StardewVally.pl
   Linguagem: Prolog (SWI-Prolog 9.x - https://www.swi-prolog.org)
   Base de referência: Stardew Valley 1.6 (dados do material da disciplina)

   Como usar:
     1. Abra o SWI-Prolog.
     2. Carregue o arquivo:   ?- consult('stardew_sistema.pl').
     3. Veja o menu de ajuda: ?- ajuda.
     4. Rode todos os testes: ?- testes.

   Organização do arquivo:
     PARTE A - BASE DE FATOS
       A1. Estações e calendário
       A2. Cultivos (Módulo 1 - Agricultura)
       A3. Árvores frutíferas
       A4. Produtos artesanais (Módulo 2 - Economia)
       A5. Animais de fazenda (Módulo 3)
       A6. Amizade e presentes (Módulo 4)
       A7. Habilidades e profissões (Módulo 5)
       A8. Ferramentas e melhorias (Módulo 5)
       A9. Fabricação/Artesanato e culinária (Módulo 5)
       A10. Minas (Módulo 5)
       A11. Centro Comunitário (Módulo 5)
       A12. Dependências de progressão
     PARTE B - REGRAS (das mais simples às mais complexas)
       B1. Regras simples (consulta direta)
       B2. Regras intermediárias (cálculo e combinação de fatos)
       B3. Regras complexas (recursão, listas, agregação e decisão)
       B4. Sistema de aconselhamento (tomada de decisões)
     PARTE C - RELATÓRIOS, AJUDA E TESTES
   ====================================================================== */

%:- encoding(utf8).
:- discontiguous receita/3.
:- discontiguous conjunto/5.

/* ======================================================================
   PARTE A - BASE DE FATOS
   ====================================================================== */

/* ---------------- A1. Estações e calendário ---------------- */

% estacao_do_ano(Estacao).
estacao_do_ano(primavera).
estacao_do_ano(verao).
estacao_do_ano(outono).
estacao_do_ano(inverno).

% proxima_estacao(Atual, Proxima).
proxima_estacao(primavera, verao).
proxima_estacao(verao, outono).
proxima_estacao(outono, inverno).
proxima_estacao(inverno, primavera).

% Cada estação tem 28 dias.
dias_por_estacao(28).

/* ---------------- A2. Cultivos (Módulo 1) ----------------
   cultivo(Id, NomeExibicao, Categoria).
   Categoria: fruta | vegetal | flor | outro                         */

cultivo(jasmim_azul,       'Jasmim-azul',        flor).
cultivo(cenoura,           'Cenoura',            vegetal).
cultivo(couve_flor,        'Couve-flor',         vegetal).
cultivo(grao_de_cafe,      'Grão de café',       outro).
cultivo(alho,              'Alho',               vegetal).
cultivo(vagem,             'Vagem',              vegetal).
cultivo(couve,             'Couve',              vegetal).
cultivo(chirivia,          'Chirívia',           vegetal).
cultivo(batata,            'Batata',             vegetal).
cultivo(ruibarbo,          'Ruibarbo',           fruta).
cultivo(morango,           'Morango',            fruta).
cultivo(tulipa,            'Tulipa',             flor).
cultivo(arroz_nao_moido,   'Arroz não moído',    vegetal).
cultivo(mirtilo,           'Mirtilo',            fruta).
cultivo(milho,             'Milho',              vegetal).
cultivo(lupulo,            'Lúpulo',             outro).
cultivo(pimenta,           'Pimenta',            fruta).
cultivo(melao,             'Melão',              fruta).
cultivo(papoula,           'Papoula',            flor).
cultivo(rabanete,          'Rabanete',           vegetal).
cultivo(repolho_roxo,      'Repolho roxo',       vegetal).
cultivo(fruta_estrela,     'Fruta-estrela',      fruta).
cultivo(flor_de_verao,     'Flor-de-verão',      flor).
cultivo(abobora_de_verao,  'Abóbora de verão',   vegetal).
cultivo(girassol,          'Girassol',           flor).
cultivo(tomate,            'Tomate',             vegetal).
cultivo(trigo,             'Trigo',              outro).
cultivo(amaranto,          'Amaranto',           vegetal).
cultivo(alcachofra,        'Alcachofra',         vegetal).
cultivo(beterraba,         'Beterraba',          vegetal).
cultivo(couve_chinesa,     'Couve-chinesa',      vegetal).
cultivo(brocolis,          'Brócolis',           vegetal).
cultivo(oxicoco,           'Oxicoco',            fruta).
cultivo(berinjela,         'Berinjela',          vegetal).
cultivo(rosa_de_fada,      'Rosa-de-fada',       flor).
cultivo(uva,               'Uva',                fruta).
cultivo(abobora,           'Abóbora',            vegetal).
cultivo(inhame,            'Inhame',             vegetal).
cultivo(melao_em_po,       'Melão em pó',        fruta).
cultivo(fruta_antiga,      'Fruta antiga',       fruta).
cultivo(fruta_de_cacto,    'Fruta de cacto',     fruta).
cultivo(abacaxi,           'Abacaxi',            fruta).
cultivo(raiz_de_taro,      'Raiz de taro',       vegetal).
cultivo(fruta_doce_de_joia,'Fruta doce de joia', outro).
cultivo(fibra,             'Fibra',              outro).

% estacao(Cultivo, Estacao) - estações em que o cultivo cresce na fazenda.
estacao(jasmim_azul, primavera).
estacao(cenoura, primavera).
estacao(couve_flor, primavera).
estacao(grao_de_cafe, primavera).
estacao(grao_de_cafe, verao).
estacao(alho, primavera).
estacao(vagem, primavera).
estacao(couve, primavera).
estacao(chirivia, primavera).
estacao(batata, primavera).
estacao(ruibarbo, primavera).
estacao(morango, primavera).
estacao(tulipa, primavera).
estacao(arroz_nao_moido, primavera).
estacao(mirtilo, verao).
estacao(milho, verao).
estacao(milho, outono).
estacao(lupulo, verao).
estacao(pimenta, verao).
estacao(melao, verao).
estacao(papoula, verao).
estacao(rabanete, verao).
estacao(repolho_roxo, verao).
estacao(fruta_estrela, verao).
estacao(flor_de_verao, verao).
estacao(abobora_de_verao, verao).
estacao(girassol, verao).
estacao(girassol, outono).
estacao(tomate, verao).
estacao(trigo, verao).
estacao(trigo, outono).
estacao(amaranto, outono).
estacao(alcachofra, outono).
estacao(beterraba, outono).
estacao(couve_chinesa, outono).
estacao(brocolis, outono).
estacao(oxicoco, outono).
estacao(berinjela, outono).
estacao(rosa_de_fada, outono).
estacao(uva, outono).
estacao(abobora, outono).
estacao(inhame, outono).
estacao(melao_em_po, inverno).
estacao(fruta_antiga, primavera).
estacao(fruta_antiga, verao).
estacao(fruta_antiga, outono).
estacao(abacaxi, verao).
estacao(raiz_de_taro, verao).
estacao(fruta_doce_de_joia, outono).
estacao(fibra, primavera).
estacao(fibra, verao).
estacao(fibra, outono).
estacao(fibra, inverno).

% local_especial(Cultivo, Local) - locais onde cresce o ano todo.
local_especial(fruta_de_cacto, estufa).
local_especial(fruta_de_cacto, ilha_gengibre).
local_especial(fruta_de_cacto, vaso_de_jardim_interno).
local_especial(abacaxi, estufa).
local_especial(abacaxi, ilha_gengibre).
local_especial(raiz_de_taro, estufa).
local_especial(raiz_de_taro, ilha_gengibre).

% crescimento(Cultivo, DiasAtePrimeiraColheita).
crescimento(jasmim_azul, 7).
crescimento(cenoura, 3).
crescimento(couve_flor, 12).
crescimento(grao_de_cafe, 10).
crescimento(alho, 4).
crescimento(vagem, 10).
crescimento(couve, 6).
crescimento(chirivia, 4).
crescimento(batata, 6).
crescimento(ruibarbo, 13).
crescimento(morango, 8).
crescimento(tulipa, 6).
crescimento(arroz_nao_moido, 8).
crescimento(mirtilo, 13).
crescimento(milho, 14).
crescimento(lupulo, 11).
crescimento(pimenta, 5).
crescimento(melao, 12).
crescimento(papoula, 7).
crescimento(rabanete, 6).
crescimento(repolho_roxo, 9).
crescimento(fruta_estrela, 13).
crescimento(flor_de_verao, 8).
crescimento(abobora_de_verao, 6).
crescimento(girassol, 8).
crescimento(tomate, 11).
crescimento(trigo, 4).
crescimento(amaranto, 7).
crescimento(alcachofra, 8).
crescimento(beterraba, 6).
crescimento(couve_chinesa, 4).
crescimento(brocolis, 8).
crescimento(oxicoco, 7).
crescimento(berinjela, 5).
crescimento(rosa_de_fada, 12).
crescimento(uva, 10).
crescimento(abobora, 13).
crescimento(inhame, 10).
crescimento(melao_em_po, 7).
crescimento(fruta_antiga, 28).
crescimento(fruta_de_cacto, 12).
crescimento(abacaxi, 14).
crescimento(raiz_de_taro, 10).
crescimento(fruta_doce_de_joia, 24).
crescimento(fibra, 7).

% rebrota(Cultivo, Dias) - intervalo entre colheitas; 0 = não rebrota.
rebrota(grao_de_cafe, 2).
rebrota(vagem, 3).
rebrota(morango, 4).
rebrota(mirtilo, 4).
rebrota(milho, 4).
rebrota(lupulo, 1).
rebrota(pimenta, 3).
rebrota(abobora_de_verao, 3).
rebrota(tomate, 4).
rebrota(brocolis, 4).
rebrota(oxicoco, 5).
rebrota(berinjela, 5).
rebrota(uva, 3).
rebrota(fruta_antiga, 7).
rebrota(fruta_de_cacto, 3).
rebrota(abacaxi, 7).
rebrota(C, 0) :- cultivo(C, _, _), \+ rebrota_positiva(C).

rebrota_positiva(C) :- member(C, [grao_de_cafe, vagem, morango, mirtilo, milho,
    lupulo, pimenta, abobora_de_verao, tomate, brocolis, oxicoco, berinjela,
    uva, fruta_antiga, fruta_de_cacto, abacaxi]).

% semente(Cultivo, Vendedor, PrecoEmOuro).
semente(jasmim_azul, pierre, 30).       semente(jasmim_azul, jojamart, 37).
semente(couve_flor, pierre, 80).        semente(couve_flor, jojamart, 100).
semente(grao_de_cafe, carrinho_de_viagem, 2500).
semente(alho, pierre, 40).
semente(vagem, pierre, 60).             semente(vagem, jojamart, 75).
semente(couve, pierre, 70).             semente(couve, jojamart, 87).
semente(chirivia, pierre, 20).          semente(chirivia, jojamart, 25).
semente(batata, pierre, 50).            semente(batata, jojamart, 62).
semente(ruibarbo, oasis, 100).
semente(morango, festival_do_ovo, 100).
semente(tulipa, pierre, 20).            semente(tulipa, jojamart, 25).
semente(arroz_nao_moido, pierre, 40).
semente(mirtilo, pierre, 80).
semente(milho, pierre, 150).            semente(milho, jojamart, 187).
semente(lupulo, pierre, 60).            semente(lupulo, jojamart, 75).
semente(pimenta, pierre, 40).           semente(pimenta, jojamart, 50).
semente(melao, pierre, 80).             semente(melao, jojamart, 100).
semente(papoula, pierre, 100).          semente(papoula, jojamart, 125).
semente(rabanete, pierre, 40).          semente(rabanete, jojamart, 50).
semente(repolho_roxo, pierre, 100).
semente(fruta_estrela, oasis, 400).
semente(flor_de_verao, pierre, 50).     semente(flor_de_verao, jojamart, 62).
semente(girassol, pierre, 200).         semente(girassol, jojamart, 125).
semente(tomate, pierre, 50).            semente(tomate, jojamart, 62).
semente(trigo, pierre, 10).             semente(trigo, jojamart, 12).
semente(amaranto, pierre, 70).          semente(amaranto, jojamart, 87).
semente(alcachofra, pierre, 30).
semente(beterraba, oasis, 20).
semente(couve_chinesa, pierre, 50).     semente(couve_chinesa, jojamart, 62).
semente(oxicoco, pierre, 240).          semente(oxicoco, jojamart, 300).
semente(berinjela, pierre, 20).         semente(berinjela, jojamart, 25).
semente(rosa_de_fada, pierre, 200).     semente(rosa_de_fada, jojamart, 250).
semente(uva, pierre, 60).               semente(uva, jojamart, 75).
semente(abobora, pierre, 100).          semente(abobora, jojamart, 125).
semente(inhame, pierre, 60).            semente(inhame, jojamart, 75).
semente(fruta_de_cacto, oasis, 150).
semente(fruta_doce_de_joia, carrinho_de_viagem, 1000).

% Sementes que não são compradas com ouro (vêm de saque, troca ou artefato).
semente_sem_ouro(cenoura).
semente_sem_ouro(abobora_de_verao).
semente_sem_ouro(brocolis).
semente_sem_ouro(melao_em_po).
semente_sem_ouro(fruta_antiga).
semente_sem_ouro(abacaxi).
semente_sem_ouro(raiz_de_taro).
semente_sem_ouro(fibra).

% preco_venda(Cultivo, Qualidade, Preco). Qualidade: normal|prata|ouro|iridio.
preco_venda(C, Q, P) :- precos(C, N, Pr, O, I), qualidade_valor(Q, N, Pr, O, I, P).

qualidade_valor(normal, N, _, _, _, N).
qualidade_valor(prata,  _, P, _, _, P).
qualidade_valor(ouro,   _, _, O, _, O).
qualidade_valor(iridio, _, _, _, I, I).

% precos(Cultivo, Normal, Prata, Ouro, Iridio).
precos(jasmim_azul, 50, 62, 75, 100).
precos(cenoura, 35, 43, 52, 70).
precos(couve_flor, 175, 218, 262, 350).
precos(grao_de_cafe, 15, 18, 22, 30).
precos(alho, 60, 75, 90, 120).
precos(vagem, 40, 50, 60, 80).
precos(couve, 110, 137, 165, 220).
precos(chirivia, 35, 43, 52, 70).
precos(batata, 80, 100, 120, 160).
precos(ruibarbo, 220, 275, 330, 440).
precos(morango, 120, 150, 180, 240).
precos(tulipa, 30, 37, 45, 60).
precos(arroz_nao_moido, 30, 37, 45, 60).
precos(mirtilo, 50, 62, 75, 100).
precos(milho, 50, 62, 75, 100).
precos(lupulo, 25, 31, 37, 50).
precos(pimenta, 40, 50, 60, 80).
precos(melao, 250, 312, 375, 500).
precos(papoula, 140, 175, 210, 280).
precos(rabanete, 90, 112, 135, 180).
precos(repolho_roxo, 260, 325, 390, 520).
precos(fruta_estrela, 750, 937, 1125, 1500).
precos(flor_de_verao, 90, 112, 135, 180).
precos(abobora_de_verao, 45, 56, 67, 90).
precos(girassol, 80, 100, 120, 160).
precos(tomate, 60, 75, 90, 120).
precos(trigo, 25, 31, 37, 50).
precos(amaranto, 150, 187, 225, 300).
precos(alcachofra, 160, 200, 240, 320).
precos(beterraba, 100, 125, 150, 200).
precos(couve_chinesa, 80, 100, 120, 160).
precos(brocolis, 70, 87, 105, 140).
precos(oxicoco, 75, 93, 112, 150).
precos(berinjela, 60, 75, 90, 120).
precos(rosa_de_fada, 290, 362, 435, 580).
precos(uva, 80, 100, 120, 160).
precos(abobora, 320, 400, 480, 640).
precos(inhame, 160, 200, 240, 320).
precos(melao_em_po, 60, 75, 90, 120).
precos(fruta_antiga, 550, 687, 825, 1100).
precos(fruta_de_cacto, 75, 93, 112, 150).
precos(abacaxi, 300, 375, 450, 600).
precos(raiz_de_taro, 100, 125, 150, 200).
precos(fruta_doce_de_joia, 3000, 3750, 4500, 6000).
precos(fibra, 1, 1, 1, 1).

% rendimento(Cultivo, UnidadesPorColheita). Padrão = 1.
rendimento(mirtilo, 3).
rendimento(oxicoco, 2).
rendimento(grao_de_cafe, 4).
rendimento(C, 1) :- cultivo(C, _, _), \+ member(C, [mirtilo, oxicoco, grao_de_cafe]).

% rega(Cultivo, Tipo). Tipo: diaria | nenhuma | perto_de_agua.
rega(arroz_nao_moido, perto_de_agua).
rega(raiz_de_taro, perto_de_agua).
rega(fibra, nenhuma).
rega(C, diaria) :- cultivo(C, _, _), \+ member(C, [arroz_nao_moido, raiz_de_taro, fibra]).

% Crescimento reduzido quando plantado perto de água natural.
crescimento_perto_de_agua(arroz_nao_moido, 6).
crescimento_perto_de_agua(raiz_de_taro, 7).

% Cultivos que exigem treliça (bloqueiam a passagem).
trelica(vagem).
trelica(lupulo).
trelica(uva).

% Cultivos que podem formar cultivo gigante em arranjo 3x3.
gigante(couve_flor).
gigante(melao).
gigante(abobora).
gigante(melao_em_po).

% Colhidos com foice.
colhe_com_foice(couve).
colhe_com_foice(arroz_nao_moido).
colhe_com_foice(trigo).
colhe_com_foice(amaranto).
colhe_com_foice(fibra).

% A profissão Cultivador não afeta este item.
nao_afetado_por_cultivador(fruta_doce_de_joia).
nao_afetado_por_cultivador(fibra).

/* ---------------- A3. Árvores frutíferas ----------------
   arvore(Arvore, Fruta, Estacao, PrecoMudaPierre, PrecoFrutaNormal).
   PrecoMuda = 0 quando a muda é obtida por troca (Ilha Gengibre).      */

arvore(damasqueiro,  damasco, primavera, 2000, 50).
arvore(cerejeira,    cereja,  primavera, 3400, 80).
arvore(bananeira,    banana,  verao,        0, 150).
arvore(mangueira,    manga,   verao,        0, 130).
arvore(laranjeira,   laranja, verao,     4000, 100).
arvore(pessegueiro,  pessego, verao,     6000, 140).
arvore(macieira,     maca,    outono,    4000, 100).
arvore(romanzeira,   roma,    outono,    6000, 140).

dias_maturacao_arvore(28).

/* ---------------- A4. Produtos artesanais (Módulo 2) ----------------
   tempo_maquina(Produto, DiasAproximados).                               */

tempo_maquina(geleia, 2.5).
tempo_maquina(picles, 2.5).
tempo_maquina(vinho, 6.25).
tempo_maquina(suco, 4).

maquina_do_produto(geleia, jarra_de_conserva).
maquina_do_produto(picles, jarra_de_conserva).
maquina_do_produto(vinho, barril).
maquina_do_produto(suco, barril).

% Bebidas especiais de valor fixo.
bebida_especial(lupulo, pale_ale, 300).
bebida_especial(trigo,  cerveja,  200).

/* ---------------- A5. Animais de fazenda (Módulo 3) ----------------
   animal(Especie, MoradiaMinima, CustoNoRancho). Custo 0 = não vendido.  */

animal(galinha,           galinheiro,          800).
animal(galinha_do_vazio,  galinheiro,            0).
animal(pato,              galinheiro_grande,  1200).
animal(coelho,            galinheiro_luxuoso, 8000).
animal(dinossauro,        galinheiro_grande,     0).
animal(vaca,              celeiro,            1500).
animal(cabra,             celeiro_grande,     4000).
animal(ovelha,            celeiro_luxuoso,    8000).
animal(porco,             celeiro_luxuoso,   16000).
animal(avestruz,          celeiro,               0).

% tipo_animal(Especie, galinheiro|celeiro).
tipo_animal(A, galinheiro) :- animal(A, M, _), nivel_construcao(M, galinheiro, _).
tipo_animal(A, celeiro)    :- animal(A, M, _), nivel_construcao(M, celeiro, _).

% nivel_construcao(Construcao, Familia, Nivel).
nivel_construcao(galinheiro,          galinheiro, 1).
nivel_construcao(galinheiro_grande,   galinheiro, 2).
nivel_construcao(galinheiro_luxuoso,  galinheiro, 3).
nivel_construcao(celeiro,             celeiro,    1).
nivel_construcao(celeiro_grande,      celeiro,    2).
nivel_construcao(celeiro_luxuoso,     celeiro,    3).

% produto_animal(Especie, Produto, PrecoBase, FrequenciaEmDias, Tipo).
produto_animal(galinha,          ovo,                 50, 1, normal).
produto_animal(galinha,          ovo_grande,          95, 1, especial).
produto_animal(galinha_do_vazio, ovo_do_vazio,        65, 1, normal).
produto_animal(pato,             ovo_de_pato,         95, 2, normal).
produto_animal(pato,             pena_de_pato,       250, 2, especial).
produto_animal(coelho,           la,                 340, 4, normal).
produto_animal(coelho,           pe_de_coelho,       565, 4, especial).
produto_animal(dinossauro,       ovo_de_dinossauro,  350, 7, normal).
produto_animal(vaca,             leite,              125, 1, normal).
produto_animal(vaca,             leite_grande,       190, 1, especial).
produto_animal(cabra,            leite_de_cabra,     225, 2, normal).
produto_animal(cabra,            leite_de_cabra_grande, 345, 2, especial).
produto_animal(ovelha,           la,                 340, 3, normal).
produto_animal(porco,            trufa,              625, 1, normal).
produto_animal(avestruz,         ovo_de_avestruz,    600, 7, normal).

% ferramenta_de_coleta(Especie, Ferramenta).
ferramenta_de_coleta(vaca,   balde_de_leite).
ferramenta_de_coleta(cabra,  balde_de_leite).
ferramenta_de_coleta(ovelha, tesoura).

% Tufos de grama por dia para alimentar fora da construção.
tufos_de_grama(galinheiro, 2).
tufos_de_grama(celeiro, 4).

% Variações de amizade do animal (por dia).
amizade_animal(acariciar, 15).
amizade_animal(ordenhar_ou_tosquiar, 5).
amizade_animal(comer_grama_fora, 8).
amizade_animal(nao_alimentado, -20).
amizade_animal(preso_fora_a_noite, -20).

/* ---------------- A6. Amizade e presentes (Módulo 4) ---------------- */

pontos_por_coracao(250).

% pontos_preferencia(Preferencia, Pontos).
pontos_preferencia(amado, 80).
pontos_preferencia(gostado, 45).
pontos_preferencia(neutro, 20).
pontos_preferencia(nao_gostado, -20).
pontos_preferencia(odiado, -40).

% multiplicador_ocasiao(Ocasiao, Multiplicador).
multiplicador_ocasiao(dia_normal, 1).
multiplicador_ocasiao(aniversario, 8).
multiplicador_ocasiao(estrela_invernal, 5).

% multiplicador_qualidade(Qualidade, Multiplicador) - só para amado/gostado.
multiplicador_qualidade(normal, 1.0).
multiplicador_qualidade(prata, 1.1).
multiplicador_qualidade(ouro, 1.25).
multiplicador_qualidade(iridio, 1.5).

% acao_amizade(Acao, Pontos).
acao_amizade(conversar, 20).
acao_amizade(pedido_de_entrega, 150).
acao_amizade(bonus_dois_presentes_semana, 10).
acao_amizade(cinema_filme_amado, 200).
acao_amizade(cinema_filme_gostado, 100).
acao_amizade(dancar_festival_das_flores, 250).

% Moradores. candidato(Morador) = pode casar.
candidato(alex).     candidato(elliott).  candidato(harvey).
candidato(sam).      candidato(sebastian). candidato(shane).
candidato(abigail).  candidato(emily).    candidato(haley).
candidato(leah).     candidato(maru).     candidato(penny).

morador(M) :- candidato(M).
morador(M) :- member(M, [caroline, clint, demetrius, anao, evelyn, george, gus,
    jodi, kent, krobus, leo, marnie, pam, robin, sandy, vincent, jas, lewis,
    linus, pierre, willy, mago]).

% ama(Morador, Item) - presentes amados individuais (Módulo 4).
ama(alex, cafe_da_manha_completo).   ama(alex, jantar_de_salmao).
ama(elliott, bolinhos_de_caranguejo). ama(elliott, pena_de_pato).
ama(elliott, lagosta).               ama(elliott, roma).
ama(elliott, tinta_de_lula).         ama(elliott, sopa_tom_kha).
ama(harvey, cafe).                   ama(harvey, picles).
ama(harvey, super_prato).            ama(harvey, oleo_de_trufa).
ama(harvey, vinho).
ama(sam, fruta_de_cacto).            ama(sam, pizza).
ama(sam, olho_de_tigre).
ama(sebastian, lagrima_congelada).   ama(sebastian, obsidiana).
ama(sebastian, sopa_de_abobora).     ama(sebastian, sashimi).
ama(sebastian, ovo_do_vazio).
ama(shane, cerveja).                 ama(shane, pimenta).
ama(shane, pimentoes_recheados).     ama(shane, pizza).
ama(abigail, ametista).              ama(abigail, pudim_de_banana).
ama(abigail, torta_de_amora).        ama(abigail, bolo_de_chocolate).
ama(abigail, abobora).               ama(abigail, enguia_picante).
ama(emily, ametista).                ama(emily, agua_marinha).
ama(emily, tecido).                  ama(emily, esmeralda).
ama(emily, jade).                    ama(emily, rubi).
ama(emily, topazio).                 ama(emily, la).
ama(emily, hamburguer_de_sobrevivencia).
ama(haley, coco).                    ama(haley, salada_de_frutas).
ama(haley, bolo_rosa).               ama(haley, girassol).
ama(leah, queijo_de_cabra).          ama(leah, bolinho_de_papoula).
ama(leah, salada).                   ama(leah, refogado).
ama(leah, trufa).                    ama(leah, vinho).
ama(maru, bateria).                  ama(maru, couve_flor).
ama(maru, couve_flor_com_queijo).    ama(maru, diamante).
ama(maru, barra_de_ouro).            ama(maru, barra_de_iridio).
ama(maru, torta_de_ruibarbo).        ama(maru, morango).
ama(maru, barra_radioativa).
ama(penny, diamante).                ama(penny, esmeralda).
ama(penny, melao).                   ama(penny, bolinho_de_papoula).
ama(penny, prato_vermelho).          ama(penny, prato_de_raizes).
ama(penny, sopa_tom_kha).
ama(caroline, cha_verde).            ama(caroline, taco_de_peixe).
ama(caroline, curry_tropical).       ama(caroline, flor_de_verao).
ama(clint, ametista).                ama(clint, agua_marinha).
ama(clint, esmeralda).               ama(clint, jade).
ama(clint, rubi).                    ama(clint, topazio).
ama(clint, molho_de_alcachofra).
ama(demetrius, sorvete).             ama(demetrius, arroz_doce).
ama(demetrius, morango).
ama(anao, ametista).                 ama(anao, agua_marinha).
ama(anao, esmeralda).                ama(anao, jade).
ama(anao, rubi).                     ama(anao, topazio).
ama(evelyn, beterraba).              ama(evelyn, bolo_de_chocolate).
ama(evelyn, diamante).               ama(evelyn, rosa_de_fada).
ama(evelyn, tulipa).
ama(george, cogumelo_frito).         ama(george, alho_poro).
ama(gus, diamante).                  ama(gus, escargot).
ama(gus, taco_de_peixe).             ama(gus, laranja).
ama(gus, curry_tropical).
ama(jodi, bolo_de_chocolate).        ama(jodi, achiga_crocante).
ama(jodi, diamante).                 ama(jodi, berinjela_a_parmegiana).
ama(jodi, panquecas).                ama(jodi, torta_de_ruibarbo).
ama(kent, risoto_de_samambaia).      ama(kent, avelas_torradas).
ama(krobus, diamante).               ama(krobus, barra_de_iridio).
ama(krobus, abobora).                ama(krobus, ovo_do_vazio).
ama(leo, pena_de_pato).              ama(leo, manga).
ama(leo, ovo_de_avestruz).           ama(leo, poi).
ama(marnie, diamante).               ama(marnie, almoco_de_fazendeiro).
ama(marnie, bolo_rosa).              ama(marnie, torta_de_abobora).
ama(pam, cerveja).                   ama(pam, fruta_de_cacto).
ama(pam, pale_ale).                  ama(pam, chirivia).
ama(pam, sopa_de_chirivia).          ama(pam, hidromel).
ama(robin, queijo_de_cabra).         ama(robin, pessego).
ama(robin, espaguete).
ama(sandy, acafrao).                 ama(sandy, narciso).
ama(sandy, ervilha_de_cheiro).
ama(vincent, uva).                   ama(vincent, bolo_rosa).
ama(vincent, ginger_ale).
ama(jas, rosa_de_fada).              ama(jas, bolo_rosa).
ama(jas, pudim_de_ameixa).
ama(lewis, pimenta).                 ama(lewis, cha_verde).
ama(linus, torta_de_mirtilo).        ama(linus, fruta_de_cacto).
ama(linus, coco).                    ama(linus, prato_do_mar).
ama(linus, inhame).
ama(pierre, lula_frita).
ama(willy, bagre).                   ama(willy, diamante).
ama(willy, barra_de_ouro).           ama(willy, barra_de_iridio).
ama(willy, hidromel).                ama(willy, polvo).
ama(willy, abobora).                 ama(willy, pepino_do_mar).
ama(willy, esturjao).
ama(mago, cogumelo_roxo).            ama(mago, essencia_solar).
ama(mago, essencia_do_vazio).        ama(mago, super_pepino).

% universal(Item, Preferencia) - preferências universais.
universal(abobora_dourada, amado).
universal(doce_de_pedra_magica, amado).
universal(perola, amado).
universal(fragmento_prismatico, amado).
universal(pe_de_coelho, amado).
universal(cha_de_fruta_estrela, amado).
universal(oleo, nao_gostado).
universal(maionese_do_vazio, odiado).
universal(papoula, odiado).
universal(pao, neutro).
universal(ovo_frito, neutro).
universal(pudim_de_espuma_do_mar, odiado).
universal(pao_estranho, odiado).
universal(arroz_nao_moido, nao_gostado).
universal(lupulo, neutro).
universal(folhas_de_cha, neutro).
universal(trigo, neutro).

% excecao(Morador, Item, Preferencia) - exceções às regras universais.
excecao(haley, fragmento_prismatico, odiado).
excecao(penny, pe_de_coelho, odiado).
excecao(krobus, maionese_do_vazio, amado).
excecao(penny, papoula, amado).
excecao(anao, diamante, gostado).

/* ---------------- A7. Habilidades e profissões (Módulo 5) ---------------- */

habilidade(cultivo).
habilidade(mineracao).
habilidade(coleta).
habilidade(pesca).
habilidade(combate).

% xp_nivel(Nivel, XPAcumulado).
xp_nivel(1, 100).
xp_nivel(2, 380).
xp_nivel(3, 770).
xp_nivel(4, 1300).
xp_nivel(5, 2150).
xp_nivel(6, 3300).
xp_nivel(7, 4800).
xp_nivel(8, 6900).
xp_nivel(9, 10000).
xp_nivel(10, 15000).

% profissao(Habilidade, Nivel, Profissao, Requisito, Efeito).
profissao(cultivo, 5, rancheiro,  nenhum, 'Produtos animais valem 20% a mais').
profissao(cultivo, 5, cultivador, nenhum, 'Plantações valem 10% a mais').
profissao(cultivo, 10, mestre_do_galinheiro, rancheiro, 'Amizade mais rápida com animais de galinheiro').
profissao(cultivo, 10, pastor,    rancheiro,  'Amizade mais rápida com animais de celeiro; lã mais rápida').
profissao(cultivo, 10, artesao,   cultivador, 'Produtos artesanais valem 40% a mais').
profissao(cultivo, 10, agricultor, cultivador, 'Plantações crescem 10% mais rápido').
profissao(mineracao, 5, minerador, nenhum, '+1 minério por veia').
profissao(mineracao, 5, geologo,   nenhum, 'Gemas podem aparecer em pares').
profissao(mineracao, 10, ferreiro,   minerador, 'Barras de metal valem 50% a mais').
profissao(mineracao, 10, garimpeiro, minerador, 'Chance de carvão dobrada').
profissao(mineracao, 10, escavador,  geologo,   'Chance de geodos dobrada').
profissao(mineracao, 10, gemologo,   geologo,   'Gemas valem 30% a mais').
profissao(coleta, 5, silvicultor, nenhum, '+25% de madeira').
profissao(coleta, 5, coletor,     nenhum, 'Chance de coleta dupla').
profissao(coleta, 10, lenhador,    silvicultor, 'Árvores podem dar madeira de lei').
profissao(coleta, 10, torneirinha, silvicultor, 'Xaropes valem 25% a mais').
profissao(coleta, 10, botanista,   coletor,     'Itens coletados com qualidade máxima').
profissao(coleta, 10, rastreador,  coletor,     'Mostra a localização dos coletáveis').
profissao(pesca, 5, pescador,     nenhum, 'Peixes valem 25% a mais').
profissao(pesca, 5, armadilheiro, nenhum, 'Covos mais baratos').
profissao(pesca, 10, mestre_pescador, pescador, 'Peixes valem 50% a mais').
profissao(pesca, 10, pirata,          pescador, 'Chance de tesouro dobrada').
profissao(pesca, 10, marinheiro,      armadilheiro, 'Covos não pegam lixo').
profissao(pesca, 10, mestre_da_isca,  armadilheiro, 'Covos não precisam de isca').
profissao(combate, 5, lutador,   nenhum, '+10% de dano').
profissao(combate, 5, escoteiro, nenhum, '+50% de chance crítica').
profissao(combate, 10, barbaro,   lutador,   '+15% de dano').
profissao(combate, 10, defensor,  lutador,   '+25 de vida').
profissao(combate, 10, acrobata,  escoteiro, 'Habilidade especial recarrega na metade do tempo').
profissao(combate, 10, salteador, escoteiro, 'Críticos mais fortes').

% Pontos de maestria acumulados por nível de maestria.
maestria_nivel(1, 10000).
maestria_nivel(2, 25000).
maestria_nivel(3, 45000).
maestria_nivel(4, 70000).
maestria_nivel(5, 100000).

% recompensa_maestria(Habilidade, Recompensa).
recompensa_maestria(cultivo,   foice_de_iridio).
recompensa_maestria(cultivo,   estatua_das_bencaos).
recompensa_maestria(mineracao, estatua_do_rei_anao).
recompensa_maestria(mineracao, alto_forno).
recompensa_maestria(coleta,    semente_de_arvore_mistica).
recompensa_maestria(coleta,    totem_de_tesouro).
recompensa_maestria(pesca,     vara_de_iridio_avancada).
recompensa_maestria(pesca,     isca_de_desafio).
recompensa_maestria(combate,   bigorna).
recompensa_maestria(combate,   miniforja).

/* ---------------- A8. Ferramentas e melhorias (Módulo 5) ---------------- */

% ordem_nivel(Nivel, Indice).
ordem_nivel(basica, 0).
ordem_nivel(cobre, 1).
ordem_nivel(aco, 2).
ordem_nivel(ouro, 3).
ordem_nivel(iridio, 4).

% Ferramentas que o Clint melhora.
ferramenta_melhoravel(enxada).
ferramenta_melhoravel(picareta).
ferramenta_melhoravel(machado).
ferramenta_melhoravel(regador).
ferramenta_melhoravel(lixeira).

% custo_melhoria(NivelDestino, Ouro, Barra) - enxada, picareta, machado e regador.
custo_melhoria(cobre,  2000,  barra_de_cobre).
custo_melhoria(aco,    5000,  barra_de_ferro).
custo_melhoria(ouro,   10000, barra_de_ouro).
custo_melhoria(iridio, 25000, barra_de_iridio).

barras_por_melhoria(5).
dias_por_melhoria(2).

% Capacidade do regador por nível.
capacidade_regador(basica, 40).
capacidade_regador(cobre, 80).
capacidade_regador(aco, 100).
capacidade_regador(ouro, 185).
capacidade_regador(iridio, 334).

% Percentual devolvido pela lixeira.
retorno_lixeira(basica, 0).
retorno_lixeira(cobre, 15).
retorno_lixeira(aco, 30).
retorno_lixeira(ouro, 45).
retorno_lixeira(iridio, 60).

% obstaculo(Obstaculo, NivelMinimoDaPicaretaOuMachado, Ferramenta).
obstaculo(pedra_grande_da_mina, cobre, picareta).
obstaculo(pedregulho_da_fazenda, aco, picareta).
obstaculo(barreira_do_anao, aco, picareta).
obstaculo(meteorito, ouro, picareta).
obstaculo(toco_grande, cobre, machado).
obstaculo(tronco_grande, aco, machado).

% vara_de_pesca(Vara, Preco, NivelPescaExigido, Recurso).
vara_de_pesca(treinamento, 25, 0, 'Mais fácil de usar').
vara_de_pesca(bambu, 500, 0, 'Básica').
vara_de_pesca(fibra_de_vidro, 1800, 2, 'Aceita isca').
vara_de_pesca(iridio, 7500, 6, 'Isca + 1 anzol').

/* ---------------- A9. Fabricação (Artesanato) e culinária ----------------
   receita(Item, [Ingrediente-Quantidade, ...], Desbloqueio).
   Desbloqueio: habilidade(Hab, Nivel) | loja(Loja, Preco) | inicio      */

receita(aspersor, [barra_de_cobre-1, barra_de_ferro-1], habilidade(cultivo, 2)).
receita(aspersor_de_qualidade, [barra_de_ferro-1, barra_de_ouro-1, quartzo_refinado-1], habilidade(cultivo, 6)).
receita(aspersor_de_iridio, [barra_de_ouro-1, barra_de_iridio-1, conjunto_de_pilhas-1], habilidade(cultivo, 9)).
receita(maquina_de_maionese, [madeira-15, pedra-15, cristal_de_terra-1, barra_de_cobre-1], habilidade(cultivo, 2)).
receita(apiario, [madeira-40, carvao-8, barra_de_ferro-1, xarope_de_acer-1], habilidade(cultivo, 3)).
receita(jarra_de_conserva, [madeira-50, pedra-40, carvao-8], habilidade(cultivo, 4)).
receita(prensa_de_queijo, [madeira-45, pedra-45, madeira_de_lei-10, barra_de_cobre-1], habilidade(cultivo, 6)).
receita(tear, [madeira-60, fibra-30, alcatrao_de_pinho-1], habilidade(cultivo, 7)).
receita(barril, [madeira-30, barra_de_cobre-1, barra_de_ferro-1, resina_de_carvalho-1], habilidade(cultivo, 8)).
receita(gerador_de_oleo, [gosma-50, madeira_de_lei-20, barra_de_ouro-1], habilidade(cultivo, 8)).
receita(defumador_de_peixes, [madeira_de_lei-10, geleia_do_mar-1, geleia_do_rio-1, geleia_da_caverna-1], loja(peixaria, 10000)).
receita(desidratador, [madeira-30, argila-2, quartzo_de_fogo-1], loja(pierre, 10000)).
receita(bombinha, [minerio_de_cobre-4, carvao-1], habilidade(mineracao, 1)).
receita(bomba, [minerio_de_ferro-4, carvao-1], habilidade(mineracao, 6)).
receita(megabomba, [minerio_de_ouro-4, essencia_solar-1, essencia_nula-1], habilidade(mineracao, 8)).
receita(escadaria, [pedra-99], habilidade(mineracao, 2)).
receita(fertilizante_basico, [seiva-2], habilidade(cultivo, 1)).
receita(fertilizante_de_qualidade, [seiva-4, peixe-1], habilidade(cultivo, 9)).
receita(solo_foliar, [alcatrao_de_pinho-1, musgo-5], habilidade(cultivo, 3)).
receita(solo_retentor, [pedra-2], habilidade(cultivo, 4)).
receita(fertilizante_de_arvore, [fibra-5, pedra-5], habilidade(coleta, 7)).
receita(cerca_de_madeira, [madeira-2], inicio).
receita(cerca_de_pedra, [pedra-2], habilidade(cultivo, 2)).
receita(cerca_de_ferro, [barra_de_ferro-1], habilidade(cultivo, 4)).
receita(cerca_de_madeira_de_lei, [madeira_de_lei-1], habilidade(cultivo, 6)).
receita(sementes_silvestres_primavera, [raiz_forte-1, narciso-1, alho_poro-1, dente_de_leao-1], habilidade(coleta, 1)).
receita(sementes_silvestres_verao, [cafe_de_jardim-1, uva-1, ervilha_de_cheiro-1], habilidade(coleta, 4)).
receita(sementes_silvestres_outono, [cogumelo_comum-1, ameixa_selvagem-1, avela-1, amora-1], habilidade(coleta, 6)).
receita(sementes_silvestres_inverno, [raiz_de_inverno-1, fruta_de_cristal-1, inhame_da_neve-1, acafrao-1], habilidade(coleta, 7)).

% fundicao(Produto, Ingredientes) - itens feitos na fornalha (matéria-prima).
fundicao(barra_de_cobre,   [minerio_de_cobre-5, carvao-1]).
fundicao(barra_de_ferro,   [minerio_de_ferro-5, carvao-1]).
fundicao(barra_de_ouro,    [minerio_de_ouro-5, carvao-1]).
fundicao(barra_de_iridio,  [minerio_de_iridio-5, carvao-1]).
fundicao(quartzo_refinado, [quartzo-1, carvao-1]).

% receita_culinaria(Prato, Ingredientes, Fonte, Bonus).
receita_culinaria(ovo_frito, [ovo-1], 'Já vem com a cozinha', nenhum).
receita_culinaria(omelete, [ovo-1, leite-1], 'Rainha do Molho ou Saloon (500g)', nenhum).
receita_culinaria(pizza, [farinha_de_trigo-1, tomate-1, queijo-1], 'Rainha do Molho ou Saloon (150g)', nenhum).
receita_culinaria(hash_brown, [batata-1, oleo-1], 'Rainha do Molho ou Saloon (50g)', cultivo(1)).
receita_culinaria(panquecas, [farinha_de_trigo-1, ovo-1], 'Rainha do Molho ou Saloon (500g)', coleta(2)).
receita_culinaria(cafe_da_manha_completo, [ovo_frito-1, leite-1, hash_brown-1, panquecas-1], 'Rainha do Molho', cultivo(2)).
receita_culinaria(almoco_da_sorte, [pepino_do_mar-1, tortilha-1, jasmim_azul-1], 'Rainha do Molho', sorte(3)).
receita_culinaria(cogumelo_frito, [cogumelo_comum-1, morel-1, oleo-1], 'Demetrius (3 corações)', ataque(2)).
receita_culinaria(enroladinhos_de_pimenta, [pimenta-1, queijo-1], 'Shane (3 corações)', cultivo(2)).
receita_culinaria(taco_de_peixe, [atum-1, tortilha-1, repolho_roxo-1, maionese-1], 'Linus (7 corações)', pesca(2)).
receita_culinaria(sopa_tom_kha, [coco-1, camarao-1, cogumelo_comum-1], 'Sandy (7 corações)', cultivo(2)).

/* ---------------- A10. Minas (Módulo 5) ---------------- */

% faixa_mina(AndarInicial, AndarFinal, Tema, Recursos).
faixa_mina(1, 39, terra, [cobre, ametista, topazio, cristal_de_terra]).
faixa_mina(40, 79, gelo, [ferro, geodo_congelado, agua_marinha, jade, lagrima_congelada]).
faixa_mina(80, 119, lava, [ouro, geodo_de_magma, esmeralda, rubi, quartzo_de_fogo]).
faixa_mina(120, 120, fundo, []).

% recompensa_andar(Andar, Recompensa).
recompensa_andar(10, botas_de_couro).
recompensa_andar(20, espada_de_aco).
recompensa_andar(40, estilingue).
recompensa_andar(50, botas_de_tundra).
recompensa_andar(60, adaga_de_cristal).
recompensa_andar(70, estilingue_mestre).
recompensa_andar(80, botas_de_salamandra).
recompensa_andar(90, espada_de_obsidiana).
recompensa_andar(100, fruta_estrela).
recompensa_andar(110, botas_espaciais).
recompensa_andar(120, chave_da_caveira).

/* ---------------- A11. Centro Comunitário (Módulo 5) ----------------
   sala(Sala, RecompensaDaSala).
   conjunto(Id, Sala, Itens, QuantidadeNecessaria, Recompensa).           */

sala(sala_de_artesanato, ponte_para_pedreira).
sala(copa, estufa).
sala(aquario, peneira_de_cobre).
sala(sala_da_caldeira, carrinhos_da_mina).
sala(mural_de_recados, amizade_dois_coracoes).
sala(cofre, onibus_consertado).

conjunto(coletaveis_primavera, sala_de_artesanato, [raiz_forte, narciso, alho_poro, dente_de_leao], 4, sementes_de_primavera).
conjunto(coletaveis_verao, sala_de_artesanato, [uva, cafe_de_jardim, ervilha_de_cheiro], 3, sementes_de_verao).
conjunto(coletaveis_outono, sala_de_artesanato, [cogumelo_comum, ameixa_selvagem, avela, amora], 4, sementes_de_outono).
conjunto(coletaveis_inverno, sala_de_artesanato, [raiz_de_inverno, fruta_de_cristal, inhame_da_neve, acafrao], 4, sementes_de_inverno).
conjunto(construcao, sala_de_artesanato, [madeira_99, madeira_99_b, pedra_99, madeira_de_lei_10], 4, carvoaria).
conjunto(recursos_exoticos, sala_de_artesanato, [coco, fruta_de_cacto, cenoura_subterranea, cogumelo_vermelho, cogumelo_roxo, xarope_de_acer, resina_de_carvalho, alcatrao_de_pinho, morel], 5, prato_de_outono).
conjunto(plantacoes_primavera, copa, [chirivia, vagem, couve_flor, batata], 4, solo_foliar).
conjunto(plantacoes_verao, copa, [tomate, pimenta, mirtilo, melao], 4, aspersor_de_qualidade).
conjunto(plantacoes_outono, copa, [milho, berinjela, abobora, inhame], 4, apiario).
conjunto(plantacoes_qualidade, copa, [chirivia_ouro_5, melao_ouro_5, abobora_ouro_5, milho_ouro_5], 4, jarra_de_conserva).
conjunto(animal, copa, [leite_grande, ovo_grande_marrom, ovo_grande, leite_de_cabra_grande, la, ovo_de_pato], 5, prensa_de_queijo).
conjunto(artesao, copa, [oleo_de_trufa, tecido, queijo_de_cabra, queijo, mel, geleia, maca, damasco, laranja, pessego, roma, cereja], 6, barril).
conjunto(peixes_de_rio, aquario, [peixe_sol, bagre, alocine, salmao_hibrido], 4, isca).
conjunto(peixes_de_lago, aquario, [achiga, carpa, peixe_gato_cabecudo, esturjao], 4, isca_artificial).
conjunto(peixes_de_oceano, aquario, [sardinha, atum, cioba, tilapia], 4, totem_praia).
conjunto(pesca_noturna, aquario, [picao_verde, brema, enguia], 3, anel_de_brilho_pequeno).
conjunto(covo, aquario, [lagosta, lagostim, caranguejo, berbigao, mexilhao, camarao, lesma, caramujo, ostra, concha], 5, covo).
conjunto(peixes_especializados, aquario, [baiacu, peixe_fantasma, areinha, madeirao], 4, prato_do_mar).
conjunto(ferreiro, sala_da_caldeira, [barra_de_cobre, barra_de_ferro, barra_de_ouro], 3, fornalha).
conjunto(geologo, sala_da_caldeira, [quartzo, cristal_de_terra, lagrima_congelada, quartzo_de_fogo], 4, omnigeodo).
conjunto(aventureiro, sala_da_caldeira, [gosma_99, asa_de_morcego_10, essencia_solar, essencia_nula], 2, anel_de_ima_pequeno).
conjunto(cozinheiro, mural_de_recados, [xarope_de_acer, broto_de_samambaia, trufa, papoula, hossomaki, ovo_frito], 6, bolo_rosa).
conjunto(tinta, mural_de_recados, [cogumelo_vermelho, ourico_do_mar, girassol, pena_de_pato, agua_marinha, repolho_roxo], 6, gerador_de_sementes).
conjunto(pesquisa_de_campo, mural_de_recados, [cogumelo_roxo, concha_de_nautilo, esqualio, geodo_congelado], 4, maquina_de_reciclagem).
conjunto(forragem, mural_de_recados, [trigo_10, palha_10, maca_3], 3, aquecedor).
conjunto(encantador, mural_de_recados, [resina_de_carvalho, vinho, pe_de_coelho, roma], 4, barras_de_ouro_5).
conjunto(cofre_2500, cofre, [ouro_2500], 1, bolo_de_chocolate).
conjunto(cofre_5000, cofre, [ouro_5000], 1, fertilizante_de_qualidade).
conjunto(cofre_10000, cofre, [ouro_10000], 1, para_raios).
conjunto(cofre_25000, cofre, [ouro_25000], 1, cristalario).

/* ---------------- A12. Dependências de progressão ----------------
   requer(Objetivo, ListaDePreRequisitos).                              */

requer(minas, [dia_5_da_primavera]).
requer(dia_5_da_primavera, []).
requer(andar_120, [minas]).
requer(chave_da_caveira, [andar_120]).
requer(sala_de_artesanato, [centro_comunitario_aberto]).
requer(centro_comunitario_aberto, []).
requer(copa, [centro_comunitario_aberto]).
requer(sala_da_caldeira, [centro_comunitario_aberto, minas]).
requer(mural_de_recados, [centro_comunitario_aberto]).
requer(cofre, [centro_comunitario_aberto]).
requer(onibus, [cofre]).
requer(deserto, [onibus]).
requer(areinha, [deserto]).
requer(aquario, [centro_comunitario_aberto, areinha]).
requer(pedreira, [sala_de_artesanato]).
requer(estufa, [copa]).
requer(carrinhos_da_mina, [sala_da_caldeira]).
requer(peneira_de_cobre, [aquario]).
requer(caverna_da_caveira, [deserto, chave_da_caveira]).
requer(centro_comunitario_completo, [sala_de_artesanato, copa, aquario, sala_da_caldeira, mural_de_recados, cofre]).
requer(conjunto_a_desaparecida, [centro_comunitario_completo]).
requer(cinema, [conjunto_a_desaparecida]).
requer(cultivo_10, []).
requer(mineracao_10, []).
requer(coleta_10, []).
requer(pesca_10, []).
requer(combate_10, []).
requer(caverna_de_maestria, [cultivo_10, mineracao_10, coleta_10, pesca_10, combate_10]).
requer(maestria_de_pesca, [caverna_de_maestria]).
requer(vara_de_iridio_avancada, [maestria_de_pesca]).

/* ======================================================================
   PARTE B - REGRAS
   ====================================================================== */

/* ---------------- B1. Regras simples ---------------- */

% O cultivo pode ser plantado nessa estação?
pode_plantar(Cultivo, Estacao) :- estacao(Cultivo, Estacao).

% O cultivo pode ser plantado nesse local o ano todo?
pode_plantar_em(Cultivo, estufa) :- cultivo(Cultivo, _, _), Cultivo \== fibra.
pode_plantar_em(Cultivo, ilha_gengibre) :- cultivo(Cultivo, _, _), Cultivo \== fibra.
pode_plantar_em(Cultivo, Local) :- local_especial(Cultivo, Local).

% O cultivo volta a produzir depois da primeira colheita?
tem_rebrota(Cultivo) :- rebrota(Cultivo, D), D > 0.

% Precisa de água todos os dias?
precisa_rega_diaria(Cultivo) :- rega(Cultivo, diaria).

% Pode dispensar a rega quando plantado perto de água natural?
dispensa_rega_perto_de_agua(Cultivo) :- rega(Cultivo, perto_de_agua).

% Não precisa de rega nenhuma?
nao_precisa_rega(Cultivo) :- rega(Cultivo, nenhuma).

% A semente pode ser comprada com ouro?
compravel_com_ouro(Cultivo) :- cultivo(Cultivo, _, _), once(semente(Cultivo, _, _)).

% Animal que precisa de ferramenta para a coleta.
precisa_ferramenta(Animal, Ferramenta) :- ferramenta_de_coleta(Animal, Ferramenta).

% O morador é candidato a casamento?
casavel(Morador) :- candidato(Morador).

% O andar das minas tem elevador?
tem_elevador(Andar) :- integer(Andar), Andar >= 5, Andar =< 120, Andar mod 5 =:= 0.

% Qual recompensa fixa existe no andar?
recompensa_mina(Andar, Recompensa) :- recompensa_andar(Andar, Recompensa).

/* ---------------- B2. Regras intermediárias ---------------- */

% Sobrevive à virada de estação? (só se estiver crescendo ou rebrotando)
sobrevive_transicao(Cultivo, De, Para) :-
    proxima_estacao(De, Para),
    estacao(Cultivo, De),
    estacao(Cultivo, Para).

% Vai murchar na virada da estação.
murcha_na_virada(Cultivo, De) :-
    estacao(Cultivo, De),
    proxima_estacao(De, Para),
    \+ estacao(Cultivo, Para).

% Menor preço de semente entre os vendedores.
custo_semente(Cultivo, Custo) :-
    compravel_com_ouro(Cultivo),
    aggregate_all(min(P), semente(Cultivo, _, P), Custo).

% Onde comprar mais barato.
melhor_vendedor(Cultivo, Vendedor, Preco) :-
    custo_semente(Cultivo, Preco),
    semente(Cultivo, Vendedor, Preco), !.

% Crescimento efetivo considerando irrigação perto de água natural.
crescimento_efetivo(Cultivo, perto_de_agua, Dias) :-
    crescimento_perto_de_agua(Cultivo, Dias), !.
crescimento_efetivo(Cultivo, _, Dias) :- crescimento(Cultivo, Dias).

% Dia da primeira colheita.
dia_primeira_colheita(Cultivo, DiaPlantio, DiaColheita) :-
    crescimento(Cultivo, D),
    DiaColheita is DiaPlantio + D.

% A primeira colheita acontece antes do fim da estação?
colhe_antes_do_fim(Cultivo, DiaPlantio, DiaColheita) :-
    dia_primeira_colheita(Cultivo, DiaPlantio, DiaColheita),
    dias_por_estacao(Max),
    DiaColheita =< Max.

% Último dia em que ainda dá tempo de plantar na estação.
ultimo_dia_plantio(Cultivo, Estacao, Dia) :-
    estacao(Cultivo, Estacao),
    dias_disponiveis(Cultivo, Estacao, Disp),
    crescimento(Cultivo, G),
    Dia is Disp - G,
    Dia >= 1.

% Preço de venda com bônus de profissão.
preco_com_profissao(Cultivo, Qualidade, Profissoes, Preco) :-
    preco_venda(Cultivo, Qualidade, Base),
    (   possui_profissao(Profissoes, cultivador),
        \+ nao_afetado_por_cultivador(Cultivo)
    ->  Preco is Base * 11 // 10
    ;   Preco = Base
    ).

% Nível de habilidade a partir do XP.
nivel_habilidade(XP, Nivel) :-
    aggregate_all(max(N), (xp_nivel(N, X), X =< XP), Nivel0), !,
    ( Nivel0 == -inf -> Nivel = 0 ; Nivel = Nivel0 ).
nivel_habilidade(_, 0).

% XP que falta para o próximo nível.
xp_para_proximo(XP, Falta) :-
    nivel_habilidade(XP, N),
    N < 10,
    Prox is N + 1,
    xp_nivel(Prox, Meta),
    Falta is Meta - XP.

% Profissões disponíveis ao atingir um nível.
profissoes_disponiveis(Habilidade, Nivel, EscolhaAnterior, Opcoes) :-
    findall(P, ( profissao(Habilidade, Nivel, P, Req, _),
                 ( Req == nenhum ; Req == EscolhaAnterior ) ), Opcoes).

% Coração a partir dos pontos de amizade.
coracoes(Pontos, Coracoes) :-
    pontos_por_coracao(PPC),
    Coracoes is Pontos // PPC.

% Limite de corações conforme o estado do relacionamento.
limite_coracoes(M, _, 10) :- morador(M), \+ candidato(M), !.
limite_coracoes(M, solteiro, 8) :- candidato(M), !.
limite_coracoes(M, namorando, 10) :- candidato(M), !.
limite_coracoes(M, casado, 14) :- candidato(M).

% Preferência de um morador por um item (exceção > individual > universal).
% Itens não cadastrados são tratados como neutros (simplificação).
preferencia(M, Item, Pref) :- excecao(M, Item, Pref), !.
preferencia(M, Item, amado) :- ama(M, Item), !.
preferencia(_, Item, Pref) :- universal(Item, Pref), !.
preferencia(_, _, neutro).

% Quem ama determinado item.
quem_ama(Item, Morador) :-
    morador(Morador),
    preferencia(Morador, Item, amado).

% Faixa de humor do animal.
faixa_humor(H, muito_feliz) :- H >= 200, !.
faixa_humor(H, bem) :- H >= 30, !.
faixa_humor(_, triste).

% O animal pode morar na construção?
pode_morar(Animal, Construcao) :-
    animal(Animal, Minima, _),
    nivel_construcao(Minima, Familia, NMin),
    nivel_construcao(Construcao, Familia, N),
    N >= NMin.

% Preço de revenda do animal.
preco_venda_animal(Animal, Amizade, Preco) :-
    animal(Animal, _, Custo), Custo > 0,
    Preco is floor(Custo * (Amizade / 1000 + 0.3)).

% Lucro diário médio de um animal (produto normal / frequência).
renda_diaria_animal(Animal, Renda) :-
    produto_animal(Animal, _, Preco, Freq, normal),
    Renda is Preco / Freq.

% Dias para o animal pagar o próprio custo.
dias_para_pagar_animal(Animal, Dias) :-
    animal(Animal, _, Custo), Custo > 0,
    renda_diaria_animal(Animal, R),
    Dias is ceiling(Custo / R).

% A picareta/machado do nível atual quebra o obstáculo?
pode_quebrar(NivelAtual, Obstaculo) :-
    obstaculo(Obstaculo, Minimo, _),
    ordem_nivel(NivelAtual, A),
    ordem_nivel(Minimo, B),
    A >= B.

% Tema e recursos de um andar das minas.
andar_info(Andar, Tema, Recursos) :-
    faixa_mina(Ini, Fim, Tema, Recursos),
    Andar >= Ini, Andar =< Fim, !.

% Em que andares procurar um recurso.
onde_minerar(Recurso, Ini, Fim) :-
    faixa_mina(Ini, Fim, _, Recursos),
    member(Recurso, Recursos).

% Vara de pesca que o jogador pode comprar.
pode_comprar_vara(Vara, NivelPesca, Ouro) :-
    vara_de_pesca(Vara, Preco, NivelMin, _),
    NivelPesca >= NivelMin,
    Ouro >= Preco.

/* ---------------- B3. Regras complexas ---------------- */

% --- Profissões: herança pela árvore de especialização ---
% Ter uma profissão de nível 10 implica ter a de nível 5 que a liberou.
possui_profissao(Lista, P) :- member(P, Lista).
possui_profissao(Lista, P) :-
    member(X, Lista),
    profissao(_, 10, X, P, _).

% Caminho completo da profissão (nível 5 -> nível 10).
caminho_profissao(Habilidade, Profissao10, [P5, Profissao10]) :-
    profissao(Habilidade, 10, Profissao10, P5, _).

% --- Estações consecutivas (recursão) ---
% Quantas estações seguidas o cultivo vive a partir de Estacao.
estacoes_seguidas(Cultivo, Estacao, N) :-
    estacao(Cultivo, Estacao),
    (   Estacao \== inverno,
        proxima_estacao(Estacao, Prox),
        estacao(Cultivo, Prox)
    ->  estacoes_seguidas(Cultivo, Prox, N0),
        N is N0 + 1
    ;   N = 1
    ).

% Dias disponíveis para crescer a partir do início da estação.
dias_disponiveis(Cultivo, Estacao, Dias) :-
    estacoes_seguidas(Cultivo, Estacao, N),
    dias_por_estacao(D),
    Dias is N * D.

% Número de colheitas plantando no dia DiaPlantio da estação.
colheitas(Cultivo, Estacao, DiaPlantio, N) :-
    estacao(Cultivo, Estacao),
    crescimento(Cultivo, G),
    dias_disponiveis(Cultivo, Estacao, Disp),
    PrimeiraColheita is DiaPlantio + G,
    PrimeiraColheita =< Disp,
    rebrota(Cultivo, R),
    (   R > 0
    ->  N is 1 + (Disp - PrimeiraColheita) // R
    ;   N = 1
    ).

% Lucro por dia (fórmula do Módulo 2):
% ((colheitas x rendimento x preço) - semente) / dias de cultivo
lucro_por_dia(Cultivo, Estacao, DiaPlantio, Valor) :-
    custo_semente(Cultivo, S),
    preco_venda(Cultivo, normal, P),
    rendimento(Cultivo, Y),
    colheitas(Cultivo, Estacao, DiaPlantio, N),
    crescimento(Cultivo, G),
    rebrota(Cultivo, R),
    DiasCultivo is G + (N - 1) * R,
    DiasCultivo > 0,
    Valor0 is (N * Y * P - S) / DiasCultivo,
    Valor is round(Valor0 * 100) / 100.

% Lucro total de uma semente até o fim do período,
% replantando os cultivos que não rebrotam.
lucro_estacao(Cultivo, Estacao, DiaPlantio, Lucro) :-
    custo_semente(Cultivo, S),
    preco_venda(Cultivo, normal, P),
    rendimento(Cultivo, Y),
    crescimento(Cultivo, G),
    rebrota(Cultivo, R),
    dias_disponiveis(Cultivo, Estacao, Disp),
    (   R > 0
    ->  colheitas(Cultivo, Estacao, DiaPlantio, N),
        Lucro is N * Y * P - S
    ;   Ciclos is (Disp - DiaPlantio) // G,
        Ciclos >= 1,
        Lucro is Ciclos * (Y * P - S)
    ).

% Ranking de cultivos por lucro/dia (maior primeiro).
ranking_lucro(Estacao, DiaPlantio, Ranking) :-
    findall(V-C, lucro_por_dia(C, Estacao, DiaPlantio, V), L),
    sort(1, @>=, L, Ranking).

% Melhor cultivo da estação.
melhor_cultivo(Estacao, DiaPlantio, Cultivo, Valor) :-
    ranking_lucro(Estacao, DiaPlantio, [Valor-Cultivo|_]).

% Recomendação com orçamento: quantas sementes comprar e lucro total.
recomendar_plantio(Estacao, DiaPlantio, Orcamento, Top) :-
    findall(LucroTotal-rec(C, Qtd, LucroTotal),
            ( lucro_estacao(C, Estacao, DiaPlantio, LucroSemente),
              LucroSemente > 0,
              custo_semente(C, S),
              S =< Orcamento,
              Qtd is Orcamento // S,
              LucroTotal is Qtd * LucroSemente ),
            L),
    sort(1, @>=, L, Ordenado),
    pegar(3, Ordenado, Top0),
    findall(R, member(_-R, Top0), Top).

pegar(0, _, []) :- !.
pegar(_, [], []) :- !.
pegar(N, [X|Xs], [X|Ys]) :- N1 is N - 1, pegar(N1, Xs, Ys).

% --- Produtos artesanais (Módulo 2) ---
% valor_artesanal(Cultivo, Produto, Valor).
valor_artesanal(C, geleia, V) :- cultivo(C, _, fruta), preco_venda(C, normal, P), V is 2 * P + 50.
valor_artesanal(C, vinho, V)  :- cultivo(C, _, fruta), preco_venda(C, normal, P), V is 3 * P.
valor_artesanal(C, picles, V) :- cultivo(C, _, vegetal), preco_venda(C, normal, P), V is 2 * P + 50.
valor_artesanal(C, suco, V)   :- cultivo(C, _, vegetal), preco_venda(C, normal, P), V is floor(2.25 * P).
valor_artesanal(C, Bebida, V) :- bebida_especial(C, Bebida, V).

% Valor com a profissão Artesão (+40%).
valor_artesanal_com_artesao(C, Produto, Profissoes, V) :-
    valor_artesanal(C, Produto, Base),
    (   possui_profissao(Profissoes, artesao)
    ->  V is Base * 14 // 10
    ;   V = Base
    ).

% Lucro por dia de máquina = (produto - ingrediente) / tempo.
lucro_maquina_dia(C, Produto, Valor) :-
    valor_artesanal(C, Produto, V),
    tempo_maquina(Produto, T),
    preco_venda(C, normal, P),
    Valor is round((V - P) / T * 100) / 100.

% Decisão: o que fazer com o cultivo (maior valor por unidade e por dia).
melhor_processamento(C, MelhorUnidade, MelhorPorDia) :-
    findall(V-Prod, valor_artesanal(C, Prod, V), L1),
    L1 \== [],
    max_member(_-MelhorUnidade, L1),
    findall(D-Prod, lucro_maquina_dia(C, Prod, D), L2),
    (   L2 == []
    ->  MelhorPorDia = MelhorUnidade
    ;   max_member(_-MelhorPorDia, L2)
    ).

% --- Qualidade dos produtos animais (Módulo 3) ---
% pontuação = (amizade/1000) - (1 - humor/225) [+0,333 com Pastor/Mestre do Galinheiro]
pontuacao_qualidade_animal(Animal, Amizade, Humor, Profissoes, Pontuacao) :-
    tipo_animal(Animal, Tipo),
    Base is Amizade / 1000 - (1 - Humor / 225),
    (   ( Tipo == celeiro, possui_profissao(Profissoes, pastor)
        ; Tipo == galinheiro, possui_profissao(Profissoes, mestre_do_galinheiro) )
    ->  Pontuacao is Base + 0.333
    ;   Pontuacao = Base
    ).

% Chances de cada qualidade a partir da pontuação.
chances_qualidade(Pontuacao, chances(Iridio, Ouro, Prata, Normal)) :-
    S is max(0, Pontuacao),
    ( S > 0.95 -> Iridio is min(1, S / 2) ; Iridio = 0 ),
    Ouro is (1 - Iridio) * min(1, S / 2),
    Prata is (1 - Iridio - Ouro) * min(1, S),
    Normal is 1 - Iridio - Ouro - Prata.

% Chance de o animal produzir no dia.
chance_produzir(Alimentado, _, 0) :- Alimentado == nao, !.
chance_produzir(_, Humor, 1) :- Humor >= 70, !.
chance_produzir(_, Humor, P) :- P is Humor / 70.

% Chance de produto Grande (exige amizade >= 200).
chance_produto_grande(Amizade, _, 0) :- Amizade < 200, !.
chance_produto_grande(Amizade, Humor, Chance) :-
    modificador_humor(Humor, Mod),
    Chance0 is (Amizade + Humor * Mod) / 1200,
    Chance is max(0, min(1, Chance0)).

modificador_humor(H, 1.5) :- H > 200, !.
modificador_humor(H, M) :- H =< 100, !, M is H - 100.
modificador_humor(_, 0).

% --- Amizade com moradores (Módulo 4) ---
% Pontos de um presente considerando preferência, qualidade e ocasião.
pontos_presente(Morador, Item, Qualidade, Ocasiao, Pontos) :-
    preferencia(Morador, Item, Pref),
    pontos_preferencia(Pref, Base),
    multiplicador_ocasiao(Ocasiao, MO),
    (   memberchk(Pref, [amado, gostado])
    ->  multiplicador_qualidade(Qualidade, MQ)
    ;   MQ = 1
    ),
    Pontos is round(Base * MO * MQ).

% Melhor presente entre os itens que o jogador possui.
melhor_presente(Morador, Inventario, Item, Pontos) :-
    findall(P-I, ( member(I, Inventario),
                   pontos_presente(Morador, I, normal, dia_normal, P) ), L),
    L \== [],
    max_member(Pontos-Item, L).

% Quantos presentes faltam para chegar a uma meta de corações.
presentes_ate_meta(Morador, Item, Qualidade, PontosAtuais, MetaCoracoes, N, Semanas) :-
    pontos_presente(Morador, Item, Qualidade, dia_normal, P),
    P > 0,
    pontos_por_coracao(PPC),
    Falta is MetaCoracoes * PPC - PontosAtuais,
    (   Falta =< 0
    ->  N = 0, Semanas = 0
    ;   N is ceiling(Falta / P),
        Semanas is ceiling(N / 2)
    ).

% Próximo passo no romance (regra de decisão).
proximo_passo_romance(M, _, _, 'Este morador não é candidato a casamento.') :-
    \+ candidato(M), !.
proximo_passo_romance(_, Pontos, solteiro, 'Continue presenteando até 8 corações.') :-
    coracoes(Pontos, C), C < 8, !.
proximo_passo_romance(_, _, solteiro, 'Compre o buquê no Pierre (200g) e entregue.') :- !.
proximo_passo_romance(_, Pontos, namorando, 'Continue até 10 corações.') :-
    coracoes(Pontos, C), C < 10, !.
proximo_passo_romance(_, _, namorando,
    'Compre o Pingente da Sereia (5.000g), com a casa melhorada, e peça em casamento.') :- !.
proximo_passo_romance(_, _, casado, 'Já casado: presentes podem ser dados todos os dias.').

% --- Ferramentas: caminho e custo total das melhorias (recursão) ---
proximo_nivel(Atual, Proximo) :-
    ordem_nivel(Atual, I),
    J is I + 1,
    ordem_nivel(Proximo, J).

caminho_melhoria(Nivel, Nivel, []) :- !.
caminho_melhoria(De, Para, [Prox|Resto]) :-
    ordem_nivel(De, A), ordem_nivel(Para, B), A < B,
    proximo_nivel(De, Prox),
    caminho_melhoria(Prox, Para, Resto).

% Custo de uma etapa (a lixeira custa metade do ouro).
custo_etapa(lixeira, Nivel, Ouro, Barra) :- !,
    custo_melhoria(Nivel, O, Barra), Ouro is O // 2.
custo_etapa(_, Nivel, Ouro, Barra) :- custo_melhoria(Nivel, Ouro, Barra).

custo_total_melhoria(Ferramenta, De, Para, OuroTotal, Barras, Dias) :-
    ferramenta_melhoravel(Ferramenta),
    caminho_melhoria(De, Para, Caminho),
    barras_por_melhoria(QB),
    findall(O-(B-QB), ( member(N, Caminho), custo_etapa(Ferramenta, N, O, B) ), Etapas),
    findall(O, member(O-_, Etapas), Os), sum_list(Os, OuroTotal),
    findall(BQ, member(_-BQ, Etapas), Barras),
    length(Caminho, Passos),
    dias_por_melhoria(DM),
    Dias is Passos * DM.

% Melhorias possíveis agora, dado o inventário de ouro e barras.
pode_melhorar(Ferramenta, NivelAtual, Ouro, Inventario, Proximo) :-
    ferramenta_melhoravel(Ferramenta),
    proximo_nivel(NivelAtual, Proximo),
    custo_etapa(Ferramenta, Proximo, Custo, Barra),
    Ouro >= Custo,
    quantidade(Inventario, Barra, Q),
    barras_por_melhoria(QB),
    Q >= QB.

% --- Fabricação: inventário, ingredientes faltando e matéria-prima ---
quantidade(Inventario, Item, Q) :- memberchk(Item-Q, Inventario), !.
quantidade(_, _, 0).

% Tem todos os ingredientes?
pode_fabricar(Item, Inventario) :-
    receita(Item, Ingredientes, _),
    forall(member(I-Q, Ingredientes),
           ( quantidade(Inventario, I, T), T >= Q )).

% Lista do que falta para fabricar.
ingredientes_faltando(Item, Inventario, Faltando) :-
    receita(Item, Ingredientes, _),
    findall(I-F, ( member(I-Q, Ingredientes),
                   quantidade(Inventario, I, T),
                   T < Q, F is Q - T ), Faltando).

% Receita desbloqueada pelos níveis do jogador (lista Habilidade-Nivel).
receita_desbloqueada(Item, Niveis) :-
    receita(Item, _, Desbloqueio),
    desbloqueio_ok(Desbloqueio, Niveis).

desbloqueio_ok(inicio, _).
desbloqueio_ok(loja(_, _), _).
desbloqueio_ok(habilidade(H, N), Niveis) :-
    member(H-NA, Niveis), NA >= N.

% Receitas que o jogador já sabe E tem material para fazer.
fabricaveis_agora(Niveis, Inventario, Lista) :-
    findall(I, ( receita_desbloqueada(I, Niveis), pode_fabricar(I, Inventario) ), Lista).

% Expande barras e quartzo refinado em minério e carvão (recursão).
expandir(Item-Q, Lista) :-
    fundicao(Item, Ingredientes), !,
    findall(Sub, ( member(I-Qi, Ingredientes),
                   Qt is Qi * Q,
                   expandir(I-Qt, Sub) ), Subs),
    append(Subs, Lista).
expandir(Item-Q, [Item-Q]).

% Matéria-prima total de uma receita (soma itens repetidos).
materia_prima(Item, Quantidade, Brutos) :-
    receita(Item, Ingredientes, _),
    findall(I-Qt, ( member(I-Q, Ingredientes), Qt is Q * Quantidade ), Mult),
    findall(E, ( member(X, Mult), expandir(X, E) ), Listas),
    append(Listas, Todos),
    agrupar(Todos, Brutos).

agrupar(L, R) :- msort(L, S), juntar(S, R).
juntar([], []).
juntar([K-A, K-B|T], R) :- !, C is A + B, juntar([K-C|T], R).
juntar([X|T], [X|R]) :- juntar(T, R).

% Culinária: precisa de cozinha (1ª melhoria da casa).
pode_cozinhar(Prato, MelhoriasDaCasa, Inventario) :-
    MelhoriasDaCasa >= 1,
    receita_culinaria(Prato, Ingredientes, _, _),
    forall(member(I-Q, Ingredientes),
           ( quantidade(Inventario, I, T), T >= Q )).

% --- Centro Comunitário ---
% Quantos itens do conjunto já foram doados.
doados_no_conjunto(Id, Doados, N) :-
    conjunto(Id, _, Itens, _, _),
    include([X]>>memberchk(X, Doados), Itens, Feitos),
    length(Feitos, N).

conjunto_completo(Id, Doados) :-
    conjunto(Id, _, _, Necessarios, _),
    doados_no_conjunto(Id, Doados, N),
    N >= Necessarios.

itens_faltando_conjunto(Id, Doados, Faltam, AindaPrecisa) :-
    conjunto(Id, _, Itens, Necessarios, _),
    exclude([X]>>memberchk(X, Doados), Itens, Faltam),
    doados_no_conjunto(Id, Doados, N),
    AindaPrecisa is max(0, Necessarios - N).

sala_completa(Sala, Doados) :-
    sala(Sala, _),
    forall(conjunto(Id, Sala, _, _, _), conjunto_completo(Id, Doados)).

centro_comunitario_completo(Doados) :-
    forall(sala(S, _), sala_completa(S, Doados)).

% Em quais conjuntos um item pode ser usado.
usado_em_conjunto(Item, Id, Sala) :-
    conjunto(Id, Sala, Itens, _, _),
    memberchk(Item, Itens).

% Progresso geral (percentual de conjuntos completos).
progresso_cc(Doados, Completos, Total, Percentual) :-
    findall(Id, conjunto(Id, _, _, _, _), Todos),
    length(Todos, Total),
    include([Id]>>conjunto_completo(Id, Doados), Todos, Comp),
    length(Comp, Completos),
    Percentual is round(Completos / Total * 100).

% --- Dependências de progressão (fecho transitivo e ordenação) ---
% Todos os pré-requisitos, diretos e indiretos.
pre_requisito(Objetivo, Req) :-
    requer(Objetivo, Lista),
    member(Req, Lista).
pre_requisito(Objetivo, Req) :-
    requer(Objetivo, Lista),
    member(Meio, Lista),
    pre_requisito(Meio, Req).

todos_pre_requisitos(Objetivo, Lista) :-
    findall(R, pre_requisito(Objetivo, R), L),
    sort(L, Lista).

% O que já pode ser feito agora (todos os requisitos diretos cumpridos).
disponivel_agora(Objetivo, Feitos) :-
    requer(Objetivo, Lista),
    \+ memberchk(Objetivo, Feitos),
    forall(member(R, Lista), memberchk(R, Feitos)).

% O que ainda falta para chegar a um objetivo.
falta_para(Objetivo, Feitos, Faltam) :-
    todos_pre_requisitos(Objetivo, Todos),
    exclude([X]>>memberchk(X, Feitos), Todos, Faltam).

% Ordem de desbloqueio (ordenação topológica por busca em profundidade).
ordem_de_desbloqueio(Objetivo, Feitos, Ordem) :-
    visitar(Objetivo, Feitos, [], Rev),
    reverse(Rev, Ordem).

visitar(X, Feitos, Acc, Acc) :- memberchk(X, Feitos), !.
visitar(X, _, Acc, Acc) :- memberchk(X, Acc), !.
visitar(X, Feitos, Acc, Saida) :-
    requer(X, Reqs),
    foldl([R, A0, A1]>>visitar(R, Feitos, A0, A1), Reqs, Acc, Acc1),
    Saida = [X|Acc1].

% --- Árvores frutíferas ---
% Frutas necessárias para pagar a muda (venda in natura ou como vinho).
frutas_para_pagar(Arvore, cru, N) :-
    arvore(Arvore, _, _, Muda, Preco), Muda > 0,
    N is ceiling(Muda / Preco).
frutas_para_pagar(Arvore, vinho, N) :-
    arvore(Arvore, _, _, Muda, Preco), Muda > 0,
    N is ceiling(Muda / (3 * Preco)).

/* ---------------- B4. Sistema de aconselhamento ----------------
   O estado do jogador é uma lista de termos, por exemplo:
     [estacao(verao), dia(1), clima(sol), ouro(2000),
      plantacoes([mirtilo, melao]), animais([galinha, vaca]),
      ferramentas([regador-basica]), inventario([barra_de_cobre-5]),
      doados([...]), profissoes([cultivador])]                           */

conselho(Estado, Texto) :-
    memberchk(clima(sol), Estado),
    memberchk(plantacoes(L), Estado),
    include(precisa_rega_diaria, L, ARegar), ARegar \== [],
    format(atom(Texto), 'Dia de sol: regue ~w.', [ARegar]).

conselho(Estado, 'Está chovendo: não precisa regar, aproveite para ir às minas ou pescar.') :-
    memberchk(clima(chuva), Estado).

conselho(Estado, Texto) :-
    memberchk(animais(As), Estado), As \== [],
    once(( memberchk(clima(chuva), Estado) ; memberchk(estacao(inverno), Estado) )),
    format(atom(Texto), 'Os animais ~w ficam dentro hoje: confira o feno no comedouro.', [As]).

conselho(Estado, Texto) :-
    memberchk(estacao(E), Estado),
    memberchk(dia(D), Estado),
    memberchk(ouro(O), Estado),
    recomendar_plantio(E, D, O, [rec(C, Q, L)|_]),
    format(atom(Texto), 'Melhor plantio para hoje: ~w sementes de ~w (lucro estimado de ~wg no período).', [Q, C, L]).

conselho(Estado, Texto) :-
    memberchk(estacao(E), Estado),
    memberchk(plantacoes(L), Estado),
    member(C, L),
    murcha_na_virada(C, E),
    memberchk(dia(D), Estado), D >= 22,
    format(atom(Texto), 'Atenção: ~w murcha na virada da estação; colha antes do dia 28.', [C]).

conselho(Estado, Texto) :-
    memberchk(ferramentas(Fs), Estado),
    memberchk(ouro(O), Estado),
    memberchk(inventario(Inv), Estado),
    member(F-N, Fs),
    pode_melhorar(F, N, O, Inv, Prox),
    (   F == regador
    ->  ( memberchk(clima(chuva), Estado) ; memberchk(estacao(inverno), Estado) ),
        Extra = ' (bom momento: as plantas não precisam de rega)'
    ;   Extra = ''
    ),
    format(atom(Texto), 'Você pode levar ~w para o nível ~w no Clint~w.', [F, Prox, Extra]).

conselho(Estado, Texto) :-
    memberchk(inventario(Inv), Estado),
    memberchk(doados(Doados), Estado),
    member(Item-_, Inv),
    usado_em_conjunto(Item, Id, _),
    \+ conjunto_completo(Id, Doados),
    \+ memberchk(Item, Doados),
    format(atom(Texto), 'Não venda ~w: ele completa o conjunto ~w do Centro Comunitário.', [Item, Id]).

conselho(Estado, Texto) :-
    memberchk(plantacoes(L), Estado),
    memberchk(profissoes(P), Estado),
    member(C, L),
    melhor_processamento(C, Unid, _),
    valor_artesanal_com_artesao(C, Unid, P, V),
    preco_venda(C, normal, Cru),
    V > Cru,
    format(atom(Texto), 'Processe ~w em ~w: vale ~wg contra ~wg in natura.', [C, Unid, V, Cru]).

% Mostra todos os conselhos para um estado.
aconselhar(Estado) :-
    format('~n=== CONSELHOS DO DIA ===~n'),
    forall(conselho(Estado, T), format(' - ~w~n', [T])).

% Diagnóstico: por que o animal não produziu?
diagnostico_animal(Estado, 'O animal não foi alimentado (sem grama nem feno).') :-
    memberchk(alimentado(nao), Estado).
diagnostico_animal(Estado, 'Ainda é filhote: precisa amadurecer antes de produzir.') :-
    memberchk(adulto(nao), Estado).
diagnostico_animal(Estado, Texto) :-
    memberchk(humor(H), Estado), H < 70,
    P is round(H / 70 * 100),
    format(atom(Texto), 'Humor baixo (~w): só ~w% de chance de produzir.', [H, P]).
diagnostico_animal(Estado, 'Porcos não acham trufas no inverno nem presos dentro.') :-
    memberchk(especie(porco), Estado),
    once(( memberchk(estacao(inverno), Estado) ; memberchk(solto(nao), Estado) )).
diagnostico_animal(Estado, Texto) :-
    memberchk(especie(A), Estado),
    memberchk(dias_desde_ultimo(D), Estado),
    produto_animal(A, _, _, F, normal),
    D < F,
    format(atom(Texto), '~w só produz a cada ~w dias.', [A, F]).

diagnosticar(Estado) :-
    format('~n=== DIAGNÓSTICO DO ANIMAL ===~n'),
    (   \+ diagnostico_animal(Estado, _)
    ->  format(' - Nenhum problema encontrado.~n')
    ;   forall(diagnostico_animal(Estado, T), format(' - ~w~n', [T]))
    ).

/* ======================================================================
   PARTE C - RELATÓRIOS, AJUDA E TESTES
   ====================================================================== */

% Ficha completa de um cultivo.
relatorio_cultivo(C) :-
    cultivo(C, Nome, Cat),
    findall(E, estacao(C, E), Es),
    crescimento(C, G), rebrota(C, R), rega(C, Rega),
    preco_venda(C, normal, P),
    format('~n=== ~w (~w) ===~n', [Nome, Cat]),
    format('Estações: ~w~n', [Es]),
    format('Crescimento: ~w dias | Rebrota: ~w dias~n', [G, R]),
    format('Rega: ~w | Venda (normal): ~wg~n', [Rega, P]),
    (   melhor_vendedor(C, V, S)
    ->  format('Semente mais barata: ~wg (~w)~n', [S, V])
    ;   format('Semente: não é comprada com ouro~n')
    ),
    ( trelica(C) -> format('Exige treliça.~n') ; true ),
    ( gigante(C) -> format('Pode virar cultivo gigante em 3x3.~n') ; true ),
    forall(( member(E, Es), lucro_por_dia(C, E, 1, L) ),
           format('Lucro/dia plantando no dia 1 da estação ~w: ~wg~n', [E, L])),
    forall(valor_artesanal(C, Prod, VA),
           format('Artesanal: ~w = ~wg~n', [Prod, VA])).

% Exemplos prontos de estado do jogador.
estado_exemplo(fazenda_verao,
    [estacao(verao), dia(1), clima(sol), ouro(2000),
     plantacoes([mirtilo, melao, rabanete]), animais([galinha, vaca]),
     ferramentas([regador-basica, picareta-cobre]),
     inventario([barra_de_cobre-5, barra_de_ferro-2, uva-1, mel-1]),
     doados([raiz_forte, narciso]), profissoes([cultivador])]).

estado_exemplo(fazenda_chuva_outono,
    [estacao(outono), dia(23), clima(chuva), ouro(6000),
     plantacoes([abobora, oxicoco, berinjela]), animais([porco, pato]),
     ferramentas([regador-cobre, enxada-basica]),
     inventario([barra_de_ferro-5, barra_de_cobre-5, roma-2]),
     doados([]), profissoes([artesao])]).

animal_exemplo(galinha_triste,
    [especie(galinha), adulto(sim), alimentado(nao), humor(40), dias_desde_ultimo(1)]).
animal_exemplo(porco_inverno,
    [especie(porco), adulto(sim), alimentado(sim), humor(180), estacao(inverno), solto(nao)]).

ajuda :-
    format('~n===== SISTEMA STARDEW VALLEY EM PROLOG =====~n'),
    format('Consultas simples:~n'),
    format('  ?- pode_plantar(C, verao).~n'),
    format('  ?- tem_rebrota(morango).~n'),
    format('  ?- quem_ama(diamante, M).~n'),
    format('  ?- tem_elevador(35).~n'),
    format('Consultas intermediárias:~n'),
    format('  ?- sobrevive_transicao(milho, verao, outono).~n'),
    format('  ?- colhe_antes_do_fim(melao, 1, D).~n'),
    format('  ?- nivel_habilidade(5000, N).~n'),
    format('  ?- pode_morar(cabra, celeiro).~n'),
    format('  ?- pode_quebrar(cobre, meteorito).~n'),
    format('Consultas complexas:~n'),
    format('  ?- ranking_lucro(verao, 1, R).~n'),
    format('  ?- recomendar_plantio(primavera, 1, 1000, Top).~n'),
    format('  ?- melhor_processamento(fruta_antiga, U, D).~n'),
    format('  ?- pontos_presente(abigail, abobora, iridio, aniversario, P).~n'),
    format('  ?- custo_total_melhoria(regador, basica, iridio, O, B, D).~n'),
    format('  ?- materia_prima(aspersor_de_qualidade, 10, M).~n'),
    format('  ?- falta_para(caverna_da_caveira, [minas], F).~n'),
    format('  ?- ordem_de_desbloqueio(cinema, [], O).~n'),
    format('Tomada de decisão:~n'),
    format('  ?- estado_exemplo(fazenda_verao, E), aconselhar(E).~n'),
    format('  ?- animal_exemplo(galinha_triste, E), diagnosticar(E).~n'),
    format('  ?- relatorio_cultivo(morango).~n'),
    format('  ?- testes.~n').

% Executa uma consulta de teste e mostra o resultado.
teste(Descricao, Objetivo, Variavel) :-
    format('~n> ~w~n', [Descricao]),
    (   catch(findall(Variavel, Objetivo, L), E, (print_message(error, E), fail))
    ->  (   L == []
        ->  format('  Resultado: false~n')
        ;   ( L = [Unico] -> format('  Resultado: ~w~n', [Unico])
            ; format('  Resultados: ~w~n', [L]) )
        )
    ;   format('  ERRO ao executar~n')
    ).

testes :-
    format('~n===== BATERIA DE TESTES =====~n'),
    teste('Cultivos de verão', pode_plantar(C1, verao), C1),
    teste('Morango rebrota?', (tem_rebrota(morango) -> X1 = true ; X1 = false), X1),
    teste('Abóbora precisa de rega diária?', (precisa_rega_diaria(abobora) -> X2 = true ; X2 = false), X2),
    teste('Arroz dispensa rega perto da água?', (dispensa_rega_perto_de_agua(arroz_nao_moido) -> X3 = true ; X3 = false), X3),
    teste('Milho sobrevive de verão para outono?', (sobrevive_transicao(milho, verao, outono) -> X4 = true ; X4 = false), X4),
    teste('Melão plantado no dia 1 fica pronto no dia', colhe_antes_do_fim(melao, 1, D1), D1),
    teste('Último dia para plantar couve-flor na primavera', ultimo_dia_plantio(couve_flor, primavera, D2), D2),
    teste('Colheitas de mirtilo plantado no dia 1', colheitas(mirtilo, verao, 1, N1), N1),
    teste('Colheitas de milho plantado no dia 1 do verão (2 estações)', colheitas(milho, verao, 1, N2), N2),
    teste('Lucro/dia do mirtilo (Módulo 2: 20,8)', lucro_por_dia(mirtilo, verao, 1, V1), V1),
    teste('Lucro/dia da couve-flor (Módulo 2: 7,92)', lucro_por_dia(couve_flor, primavera, 1, V2), V2),
    teste('Lucro/dia do milho em 2 estações (Módulo 2: 7,41)', lucro_por_dia(milho, verao, 1, V3), V3),
    teste('Top 3 do verão (lucro/dia)', (ranking_lucro(verao, 1, R), pegar(3, R, T)), T),
    teste('Recomendação: primavera, dia 1, 1.000g', recomendar_plantio(primavera, 1, 1000, Top), Top),
    teste('Preço do morango ouro com Agricultor (herda Cultivador)', preco_com_profissao(morango, ouro, [agricultor], P1), P1),
    teste('Vinho de fruta antiga com Artesão', valor_artesanal_com_artesao(fruta_antiga, vinho, [artesao], VA), VA),
    teste('Melhor processamento da fruta antiga (unidade, por dia)', melhor_processamento(fruta_antiga, U, PD), U/PD),
    teste('Nível com 5.000 XP', nivel_habilidade(5000, NV), NV),
    teste('XP para o próximo nível com 5.000 XP', xp_para_proximo(5000, F1), F1),
    teste('Profissões de Cultivo nível 10 após Cultivador', profissoes_disponiveis(cultivo, 10, cultivador, Op), Op),
    teste('Caminho até Gemólogo', caminho_profissao(mineracao, gemologo, CP), CP),
    teste('Cabra pode morar no celeiro básico?', (pode_morar(cabra, celeiro) -> X5 = true ; X5 = false), X5),
    teste('Dias para a vaca se pagar', dias_para_pagar_animal(vaca, DV), DV),
    teste('Qualidade: amizade 600, humor 150 (Módulo 3: 0,267)', (pontuacao_qualidade_animal(vaca, 600, 150, [], S), Sr is round(S*1000)/1000), Sr),
    teste('Chance de leite grande: amizade 600, humor 210 (Módulo 3: 0,7625)', chance_produto_grande(600, 210, CG), CG),
    teste('Revenda da galinha com 1.000 de amizade (Módulo 3: 1.040g)', preco_venda_animal(galinha, 1000, PV), PV),
    teste('Abóbora irídio para Abigail no aniversário (Módulo 4: 960)', pontos_presente(abigail, abobora, iridio, aniversario, PP), PP),
    teste('Fragmento prismático para Haley', preferencia(haley, fragmento_prismatico, Pref), Pref),
    teste('Quem ama diamante', quem_ama(diamante, M1), M1),
    teste('Melhor presente para Penny com [papoula, diamante, pao]', melhor_presente(penny, [papoula, diamante, pao], MI, MP), MI-MP),
    teste('Presentes amados para Sebastian ir de 2 a 8 corações', presentes_ate_meta(sebastian, sashimi, normal, 500, 8, NP, SM), NP/SM),
    teste('Próximo passo com Leah (2.100 pontos, solteiro)', proximo_passo_romance(leah, 2100, solteiro, PR), PR),
    teste('Custo do regador básico até irídio', (custo_total_melhoria(regador, basica, iridio, O, B, DD)), O/B/DD),
    teste('Custo da lixeira básica até ouro', custo_total_melhoria(lixeira, basica, ouro, O2, _, _), O2),
    teste('Picareta de cobre quebra meteorito?', (pode_quebrar(cobre, meteorito) -> X6 = true ; X6 = false), X6),
    teste('Andar 85 das minas', andar_info(85, Tema, Rec), Tema/Rec),
    teste('Onde minerar ferro', onde_minerar(ferro, I1, F2), I1-F2),
    teste('Ingredientes faltando para o barril', ingredientes_faltando(barril, [madeira-10, barra_de_cobre-1], Falt), Falt),
    teste('Matéria-prima de 10 aspersores de qualidade', materia_prima(aspersor_de_qualidade, 10, MPr), MPr),
    teste('Receitas fabricáveis (Cultivo 4, Mineração 2)', fabricaveis_agora([cultivo-4, mineracao-2], [madeira-100, pedra-150, carvao-10, barra_de_cobre-2, barra_de_ferro-2, seiva-6], FA), FA),
    teste('Conjunto de primavera completo com 3 itens?', (conjunto_completo(coletaveis_primavera, [raiz_forte, narciso, alho_poro]) -> X7 = true ; X7 = false), X7),
    teste('Faltando no conjunto Artesão', itens_faltando_conjunto(artesao, [queijo, mel, geleia], FI, AP), AP-FI),
    teste('Pré-requisitos da Caverna da Caveira', todos_pre_requisitos(caverna_da_caveira, PRQ), PRQ),
    teste('Ordem de desbloqueio até o cinema', ordem_de_desbloqueio(cinema, [], OD), OD),
    teste('Disponível agora já tendo minas e CC aberto', disponivel_agora(D3, [dia_5_da_primavera, minas, centro_comunitario_aberto]), D3),
    teste('Frutas de pêssego para pagar a muda (cru)', frutas_para_pagar(pessegueiro, cru, FP), FP),
    estado_exemplo(fazenda_verao, E1), aconselhar(E1),
    estado_exemplo(fazenda_chuva_outono, E2), aconselhar(E2),
    animal_exemplo(galinha_triste, A1), diagnosticar(A1),
    animal_exemplo(porco_inverno, A2), diagnosticar(A2),
    relatorio_cultivo(morango),
    format('~n===== FIM DOS TESTES =====~n').

:- initialization(format('~nBase Stardew Valley carregada. Digite "ajuda." para ver as consultas.~n')).
