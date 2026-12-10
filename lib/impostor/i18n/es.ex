defmodule Impostor.I18n.Es do
  @moduledoc false

  def messages do
    %{
      # ── Common ──
      "common.cancel" => "Cancelar",
      "common.copied" => "¡Enlace copiado! 📋",
      "common.loading" => "Cargando…",
      "common.reconnecting" => "Reconectando…",
      "player.default" => "Jugador %{n}",

      # ── Home ──
      "home.tagline" => "¿Quién miente? ¡Pilla al impostor!",
      "home.your_name" => "Tu nombre",
      "home.name_placeholder" => "¿Cómo te llaman?",
      "home.need_name" => "¡Escribe tu nombre primero!",
      "home.create_online" => "Cada uno en su móvil",
      "home.create_online_hint" => "Comparte un código con tus amigos",
      "home.create_local" => "Un solo móvil que se pasa",
      "home.create_local_hint" => "Todos juntos en la misma sala",
      "home.or" => "o",
      "home.join_title" => "Unirse con un código",
      "home.join" => "Entrar",
      "home.code_not_found" => "Esa sala no existe (o ya se cerró)",
      "home.how.title" => "¿Cómo se juega?",
      "home.how.1" =>
        "Todos reciben en secreto la misma palabra… ¡menos el impostor, que no recibe nada!",
      "home.how.2" =>
        "Por turnos, cada uno dice una palabra o pista sobre ella. ¡Sin ser demasiado obvio!",
      "home.how.3" =>
        "Después se vota: ¿quién crees que es el impostor? El más votado queda eliminado.",
      "home.how.4" =>
        "Los civiles ganan si pillan a todos los impostores. Los impostores ganan si sobreviven… o si adivinan la palabra.",
      "home.how.draw" =>
        "Modo dibujo: en vez de hablar, cada uno añade un trazo a un dibujo compartido. ¡Disimula sin saber qué se dibuja!",
      "home.footer" => "Hecho para reírse con amigos 🎭",

      # ── Join ──
      "join.title" => "¡Te han invitado!",
      "join.here" => "Ya están aquí (%{n})",
      "join.go" => "¡Déjame entrar!",

      # ── Room ──
      "room.missing" => "Esta sala no existe o ya se ha cerrado.",
      "room.started" => "Esta partida ya ha empezado. ¡Pide que creen otra!",
      "room.foreign_local" => "Esta es una partida de un solo móvil, jugada en otro dispositivo.",
      "room.home" => "Volver al inicio",
      "room.leave" => "Salir",
      "room.leave_confirm" => "¿Salir de la partida? Podrás volver con el mismo código.",
      "room.end" => "Terminar partida",
      "room.end_confirm" => "¿Terminar esta partida y volver a la sala de espera?",

      # ── Lobby ──
      "lobby.code" => "Código de partida",
      "lobby.tap_copy" => "Toca para copiar el enlace",
      "lobby.copy" => "Copiar enlace",
      "lobby.share" => "Compartir",
      "lobby.share_text" => "¡Ven a jugar al Impostor conmigo! Código: %{code}",
      "lobby.qr" => "Código QR",
      "lobby.players" => "Jugadores",
      "lobby.name" => "Nombre",
      "lobby.you" => "tú",
      "lobby.kick" => "Quitar jugador",
      "lobby.need_players" => "Faltan al menos %{n} para empezar",
      "lobby.start" => "¡Empezar partida!",
      "lobby.waiting_host" => "Esperando a que %{name} empiece…",
      "lobby.take_host" => "El anfitrión no está: toma el control",
      "lobby.impostors_reduced" =>
        "No hay jugadores suficientes para tantos impostores: jugarán solo %{n}.",

      # ── Settings ──
      "cfg.title" => "Ajustes de la partida",
      "cfg.mode" => "Modo de juego",
      "cfg.mode_words" => "Palabras",
      "cfg.mode_draw" => "Dibujo",
      "cfg.mode_words_desc" => "Decid una pista en voz alta, por turnos.",
      "cfg.mode_draw_desc" => "Cada uno añade un trazo a un dibujo compartido.",
      "cfg.impostors" => "Impostores",
      "cfg.max_players" => "Máx. jugadores",
      "cfg.strokes" => "Trazos por persona",
      "cfg.strokes_hint" => "Cuántas líneas dibuja cada uno",
      "cfg.hint" => "Mostrar la categoría",
      "cfg.hint_desc" => "La ven todos, también el impostor.",
      "cfg.guess" => "Última oportunidad",
      "cfg.guess_desc" => "Un impostor pillado aún puede ganar adivinando la palabra.",
      "cfg.categories" => "Categorías",
      "cfg.all" => "Todas",
      "cfg.none" => "Ninguna",

      # ── Secret ──
      "secret.crew" => "😇 Eres CIVIL",
      "secret.word" => "Tu palabra",
      "secret.category" => "Categoría",
      "secret.impostor" => "¡ERES EL IMPOSTOR!",
      "secret.impostor_hint" => "No sabes la palabra. ¡Escucha, disimula y mézclate! 🤫",

      # ── Reveal ──
      "reveal.title" => "Tu secreto",
      "reveal.tap" => "Toca para ver tu secreto",
      "reveal.nobody_looks" => "Asegúrate de que nadie mira tu pantalla",
      "reveal.keep_secret" => "No se lo digas a nadie. ¡Ni una pista!",
      "reveal.keep_secret_local" => "Memorízalo, tapa la pantalla y pasa el móvil.",
      "reveal.got_it" => "¡Entendido!",
      "reveal.hide" => "Ocultar",
      "reveal.hide_pass" => "Ocultar y pasar al siguiente",
      "reveal.start_game" => "¡Empezar el juego!",
      "reveal.pass_to" => "Pásale el móvil a",
      "reveal.i_am" => "Soy %{name}, ¡enséñame!",
      "reveal.waiting" => "Esperando a todos",
      "reveal.start_anyway" => "Empezar igualmente",

      # ── Playing ──
      "play.starts" => "Empieza",
      "play.turn" => "Turno de",
      "play.draw_turn" => "Dibuja ahora",
      "play.pass_phone" => "Pásale el móvil a %{name}",
      "play.your_stroke" => "¡Tu turno! Dibuja UN trazo ✏️",
      "play.local_stroke" => "%{name} dibuja un trazo",
      "play.order" => "Orden",
      "play.round" => "Ronda %{n}",
      "play.next" => "¡Hecho, siguiente!",
      "play.skip" => "Saltar turno",
      "play.see_mine" => "Ver mi palabra otra vez",
      "play.peek_local" => "Mirar otra vez la palabra de alguien",
      "play.vote" => "¡A votar!",
      "peek.who" => "¿La palabra de quién?",
      "peek.hide" => "Ocultar",

      # ── Voting ──
      "vote.title" => "¿Quién es el impostor?",
      "vote.you_are_out" => "Estás eliminado. ¡Mira cómo deciden los demás!",
      "vote.votes" => "Votos emitidos",
      "vote.close" => "Cerrar la votación ya",
      "vote.local_hint" => "Discutidlo en voz alta y toca a quien haya elegido el grupo.",
      "vote.pick_one" => "Elige a alguien",
      "vote.eliminate" => "Eliminar a %{name}",
      "vote.tie" => "Empate: nadie sale",

      # ── Guess ──
      "guess.caught" => "¡Pillado, %{name}!",
      "guess.chance" => "Pero aún puedes ganar: ¡adivina la palabra secreta!",
      "guess.pass_to" => "Pásale el móvil a %{name}",
      "guess.placeholder" => "La palabra secreta es…",
      "guess.submit" => "¡Adivinar!",
      "guess.give_up" => "Me rindo",
      "guess.waiting" => "%{name} intenta adivinar la palabra…",

      # ── Result ──
      "result.tie" => "¡Empate!",
      "result.tie_desc" => "Nadie sale. Seguid hablando, alguien miente…",
      "result.out" => "¡%{name} eliminado!",
      "result.was_impostor" => "era IMPOSTOR",
      "result.was_crew" => "era CIVIL",
      "result.guess_failed" => "Intentó adivinar «%{text}», ¡pero falló!",
      "result.alive" => "Quedan %{n} jugadores en juego",
      "result.continue" => "Seguir jugando",
      "result.waiting_host" => "Esperando al anfitrión…",

      # ── End ──
      "end.crew_wins" => "¡Ganan los civiles!",
      "end.impostors_win" => "¡Ganan los impostores!",
      "end.guessed" => "¡%{name} adivinó «%{text}»!",
      "end.the_word" => "La palabra era",
      "end.roles" => "Quién era quién",
      "end.impostor" => "Impostor",
      "end.crew" => "Civil",
      "end.scores" => "Puntuación",
      "end.pts" => "pts",
      "end.again" => "Jugar otra vez",

      # ── Rejoin ──
      "rejoin.title" => "Partida en marcha",
      "rejoin.pick" => "¿Se te desconectó? Toca tu jugador para volver a entrar:",
      "rejoin.lobby_pick" => "¿Ya estabas en la sala? Recupera tu jugador:",
      "rejoin.wait_hint" =>
        "Ahora mismo todos aparecen conectados. Si te saliste sin querer, espera unos segundos y tu jugador aparecerá aquí automáticamente.",
      "rejoin.welcome" => "¡Bienvenido de vuelta, %{name}! 🎉",

      # ── Errors ──
      "err.not_enough_players" => "Hacen falta al menos 3 jugadores",
      "err.no_categories" => "Elige al menos una categoría",
      "err.full" => "Esta sala está llena",
      "err.started" => "La partida ya ha empezado",
      "err.not_found" => "Esta sala ya no existe",
      "err.not_your_turn" => "No es tu turno",
      "err.stroke_too_short" => "¡Ese trazo es muy corto! Dibuja un poco más ✏️",
      "err.already_online" => "Ese jugador ya está conectado"
    }
  end
end
