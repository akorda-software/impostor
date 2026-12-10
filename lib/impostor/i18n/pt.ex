defmodule Impostor.I18n.Pt do
  @moduledoc false

  def messages do
    %{
      # ── Common ──
      "common.cancel" => "Cancelar",
      "common.copied" => "Link copiado! 📋",
      "common.loading" => "A carregar…",
      "common.reconnecting" => "A reconectar…",
      "player.default" => "Jogador %{n}",

      # ── Home ──
      "home.tagline" => "Quem está a mentir? Apanha o impostor!",
      "home.your_name" => "O teu nome",
      "home.name_placeholder" => "Como te chamam?",
      "home.need_name" => "Escreve primeiro o teu nome!",
      "home.create_online" => "Cada um no seu telemóvel",
      "home.create_online_hint" => "Partilha um código com os amigos",
      "home.create_local" => "Um só telemóvel que passa de mão em mão",
      "home.create_local_hint" => "Todos juntos na mesma sala",
      "home.or" => "ou",
      "home.join_title" => "Entrar com um código",
      "home.join" => "Entrar",
      "home.code_not_found" => "Essa sala não existe (ou já fechou)",
      "home.how.title" => "Como se joga?",
      "home.how.1" =>
        "Todos recebem em segredo a mesma palavra… menos o impostor, que não recebe nada!",
      "home.how.2" =>
        "À vez, cada um diz uma palavra ou pista sobre ela. Sem ser demasiado óbvio!",
      "home.how.3" => "Depois vota-se: quem achas que é o impostor? O mais votado é eliminado.",
      "home.how.4" =>
        "Os civis ganham se apanharem todos os impostores. Os impostores ganham se sobreviverem… ou se adivinharem a palavra.",
      "home.how.draw" =>
        "Modo desenho: em vez de falar, cada um acrescenta um traço a um desenho partilhado. Disfarça sem saber o que se desenha!",
      "home.footer" => "Feito para rir com os amigos 🎭",

      # ── Join ──
      "join.title" => "Foste convidado!",
      "join.here" => "Já cá estão (%{n})",
      "join.go" => "Deixa-me entrar!",

      # ── Room ──
      "room.missing" => "Esta sala não existe ou já fechou.",
      "room.started" => "Este jogo já começou. Pede para criarem outro!",
      "room.foreign_local" => "Este é um jogo de um só telemóvel, jogado noutro aparelho.",
      "room.home" => "Voltar ao início",
      "room.leave" => "Sair",
      "room.leave_confirm" => "Sair do jogo? Podes voltar com o mesmo código.",
      "room.end" => "Terminar jogo",
      "room.end_confirm" => "Terminar este jogo e voltar à sala de espera?",

      # ── Lobby ──
      "lobby.code" => "Código da sala",
      "lobby.tap_copy" => "Toca para copiar o link",
      "lobby.copy" => "Copiar link",
      "lobby.share" => "Partilhar",
      "lobby.share_text" => "Vem jogar Impostor comigo! Código: %{code}",
      "lobby.qr" => "Código QR",
      "lobby.players" => "Jogadores",
      "lobby.name" => "Nome",
      "lobby.you" => "tu",
      "lobby.kick" => "Remover jogador",
      "lobby.need_players" => "Faltam pelo menos %{n} para começar",
      "lobby.start" => "Começar o jogo!",
      "lobby.waiting_host" => "À espera que %{name} comece…",
      "lobby.take_host" => "O anfitrião saiu: assume o controlo",
      "lobby.impostors_reduced" =>
        "Não há jogadores suficientes para tantos impostores: jogarão só %{n}.",

      # ── Settings ──
      "cfg.title" => "Definições do jogo",
      "cfg.mode" => "Modo de jogo",
      "cfg.mode_words" => "Palavras",
      "cfg.mode_draw" => "Desenho",
      "cfg.mode_words_desc" => "Digam uma pista em voz alta, à vez.",
      "cfg.mode_draw_desc" => "Cada um acrescenta um traço a um desenho partilhado.",
      "cfg.impostors" => "Impostores",
      "cfg.max_players" => "Máx. jogadores",
      "cfg.strokes" => "Traços por pessoa",
      "cfg.strokes_hint" => "Quantas linhas desenha cada um",
      "cfg.hint" => "Mostrar a categoria",
      "cfg.hint_desc" => "Todos a veem, o impostor incluído.",
      "cfg.guess" => "Última oportunidade",
      "cfg.guess_desc" => "Um impostor apanhado ainda pode ganhar adivinhando a palavra.",
      "cfg.categories" => "Categorias",
      "cfg.all" => "Todas",
      "cfg.none" => "Nenhuma",

      # ── Secret ──
      "secret.crew" => "😇 És CIVIL",
      "secret.word" => "A tua palavra",
      "secret.category" => "Categoria",
      "secret.impostor" => "ÉS O IMPOSTOR!",
      "secret.impostor_hint" => "Não sabes a palavra. Ouve, disfarça e mistura-te! 🤫",

      # ── Reveal ──
      "reveal.title" => "O teu segredo",
      "reveal.tap" => "Toca para ver o teu segredo",
      "reveal.nobody_looks" => "Garante que ninguém espreita o teu ecrã",
      "reveal.keep_secret" => "Não digas a ninguém. Nem uma pista!",
      "reveal.keep_secret_local" => "Memoriza, tapa o ecrã e passa o telemóvel.",
      "reveal.got_it" => "Percebido!",
      "reveal.hide" => "Esconder",
      "reveal.hide_pass" => "Esconder e passar ao seguinte",
      "reveal.start_game" => "Começar o jogo!",
      "reveal.pass_to" => "Passa o telemóvel a",
      "reveal.i_am" => "Sou o/a %{name}, mostra!",
      "reveal.waiting" => "À espera de todos",
      "reveal.start_anyway" => "Começar mesmo assim",

      # ── Playing ──
      "play.starts" => "Começa",
      "play.turn" => "Vez de",
      "play.draw_turn" => "A desenhar agora",
      "play.pass_phone" => "Passa o telemóvel a %{name}",
      "play.your_stroke" => "A tua vez! Desenha UM traço ✏️",
      "play.local_stroke" => "%{name} desenha um traço",
      "play.order" => "Ordem",
      "play.round" => "Ronda %{n}",
      "play.next" => "Feito, próximo!",
      "play.skip" => "Saltar a vez",
      "play.see_mine" => "Ver a minha palavra outra vez",
      "play.peek_local" => "Ver outra vez a palavra de alguém",
      "play.vote" => "Hora de votar!",
      "peek.who" => "A palavra de quem?",
      "peek.hide" => "Esconder",

      # ── Voting ──
      "vote.title" => "Quem é o impostor?",
      "vote.you_are_out" => "Foste eliminado. Vê os outros decidirem!",
      "vote.votes" => "Votos dados",
      "vote.close" => "Fechar a votação já",
      "vote.local_hint" => "Discutam em voz alta e toca em quem o grupo escolheu.",
      "vote.pick_one" => "Escolhe alguém",
      "vote.eliminate" => "Eliminar %{name}",
      "vote.tie" => "Empate: ninguém sai",

      # ── Guess ──
      "guess.caught" => "Apanhado, %{name}!",
      "guess.chance" => "Mas ainda podes ganhar: adivinha a palavra secreta!",
      "guess.pass_to" => "Passa o telemóvel a %{name}",
      "guess.placeholder" => "A palavra secreta é…",
      "guess.submit" => "Adivinhar!",
      "guess.give_up" => "Desisto",
      "guess.waiting" => "%{name} está a tentar adivinhar a palavra…",

      # ── Result ──
      "result.tie" => "Empate!",
      "result.tie_desc" => "Ninguém sai. Continuem a falar, alguém está a mentir…",
      "result.out" => "%{name} foi eliminado!",
      "result.was_impostor" => "era IMPOSTOR",
      "result.was_crew" => "era CIVIL",
      "result.guess_failed" => "Tentou «%{text}», mas falhou!",
      "result.alive" => "Restam %{n} jogadores em jogo",
      "result.continue" => "Continuar a jogar",
      "result.waiting_host" => "À espera do anfitrião…",

      # ── End ──
      "end.crew_wins" => "Os civis ganham!",
      "end.impostors_win" => "Os impostores ganham!",
      "end.guessed" => "%{name} adivinhou «%{text}»!",
      "end.the_word" => "A palavra era",
      "end.roles" => "Quem era quem",
      "end.impostor" => "Impostor",
      "end.crew" => "Civil",
      "end.scores" => "Pontuação",
      "end.pts" => "pts",
      "end.again" => "Jogar outra vez",

      # ── Rejoin ──
      "rejoin.title" => "Jogo em andamento",
      "rejoin.pick" => "Foste desconectado? Toca no teu jogador para voltares:",
      "rejoin.lobby_pick" => "Já estavas nesta sala? Recupera o teu jogador:",
      "rejoin.wait_hint" =>
        "Neste momento parecem todos ligados. Se saíste sem querer, espera alguns segundos e o teu jogador aparecerá aqui automaticamente.",
      "rejoin.welcome" => "Bem-vindo de volta, %{name}! 🎉",

      # ── Errors ──
      "err.not_enough_players" => "São precisos pelo menos 3 jogadores",
      "err.no_categories" => "Escolhe pelo menos uma categoria",
      "err.full" => "Esta sala está cheia",
      "err.started" => "O jogo já começou",
      "err.not_found" => "Esta sala já não existe",
      "err.not_your_turn" => "Não é a tua vez",
      "err.stroke_too_short" => "Traço muito curto! Desenha um pouco mais ✏️",
      "err.already_online" => "Esse jogador já está ligado"
    }
  end
end
