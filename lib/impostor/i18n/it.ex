defmodule Impostor.I18n.It do
  @moduledoc false

  def messages do
    %{
      # ── Common ──
      "common.cancel" => "Annulla",
      "common.copied" => "Link copiato! 📋",
      "common.loading" => "Caricamento…",
      "common.reconnecting" => "Riconnessione…",
      "player.default" => "Giocatore %{n}",

      # ── Home ──
      "home.tagline" => "Chi mente? Smaschera l'impostore!",
      "home.your_name" => "Il tuo nome",
      "home.name_placeholder" => "Come ti chiamano?",
      "home.need_name" => "Scrivi prima il tuo nome!",
      "home.create_online" => "Ognuno col suo telefono",
      "home.create_online_hint" => "Condividi un codice con gli amici",
      "home.create_local" => "Un solo telefono che passa di mano",
      "home.create_local_hint" => "Tutti insieme nella stessa stanza",
      "home.or" => "oppure",
      "home.join_title" => "Entra con un codice",
      "home.join" => "Entra",
      "home.code_not_found" => "Questa stanza non esiste (o è già chiusa)",
      "home.how.title" => "Come si gioca?",
      "home.how.1" =>
        "Tutti ricevono in segreto la stessa parola… tranne l'impostore, che non riceve niente!",
      "home.how.2" => "A turno, ognuno dice una parola o un indizio. Senza essere troppo ovvio!",
      "home.how.3" => "Poi si vota: chi è l'impostore? Il più votato viene eliminato.",
      "home.how.4" =>
        "I civili vincono se smascherano tutti gli impostori. Gli impostori vincono se sopravvivono… o se indovinano la parola.",
      "home.how.draw" =>
        "Modalità disegno: invece di parlare, ognuno aggiunge un tratto a un disegno condiviso. Fingi senza sapere cosa si disegna!",
      "home.footer" => "Fatto per ridere con gli amici 🎭",

      # ── Join ──
      "join.title" => "Sei stato invitato!",
      "join.here" => "Già qui (%{n})",
      "join.go" => "Fammi entrare!",

      # ── Room ──
      "room.missing" => "Questa stanza non esiste o è già chiusa.",
      "room.started" => "Questa partita è già iniziata. Chiedine una nuova!",
      "room.foreign_local" =>
        "Questa è una partita con un solo telefono, giocata su un altro dispositivo.",
      "room.home" => "Torna all'inizio",
      "room.leave" => "Esci",
      "room.leave_confirm" => "Uscire dalla partita? Potrai tornare con lo stesso codice.",
      "room.end" => "Termina partita",
      "room.end_confirm" => "Terminare questa partita e tornare alla sala d'attesa?",

      # ── Lobby ──
      "lobby.code" => "Codice partita",
      "lobby.tap_copy" => "Tocca per copiare il link",
      "lobby.copy" => "Copia link",
      "lobby.share" => "Condividi",
      "lobby.share_text" => "Vieni a giocare a Impostore con me! Codice: %{code}",
      "lobby.qr" => "Codice QR",
      "lobby.players" => "Giocatori",
      "lobby.name" => "Nome",
      "lobby.you" => "tu",
      "lobby.kick" => "Rimuovi giocatore",
      "lobby.need_players" => "Ne servono almeno altri %{n} per iniziare",
      "lobby.start" => "Inizia la partita!",
      "lobby.waiting_host" => "Aspettiamo che %{name} cominci…",
      "lobby.take_host" => "L'host non c'è: prendi il controllo",
      "lobby.impostors_reduced" =>
        "Non ci sono abbastanza giocatori per tanti impostori: ne giocheranno %{n}.",

      # ── Settings ──
      "cfg.title" => "Impostazioni partita",
      "cfg.mode" => "Modalità di gioco",
      "cfg.mode_words" => "Parole",
      "cfg.mode_draw" => "Disegno",
      "cfg.mode_words_desc" => "Dite un indizio ad alta voce, a turno.",
      "cfg.mode_draw_desc" => "Ognuno aggiunge un tratto a un disegno condiviso.",
      "cfg.impostors" => "Impostori",
      "cfg.max_players" => "Max giocatori",
      "cfg.strokes" => "Tratti a testa",
      "cfg.strokes_hint" => "Quante linee disegna ognuno",
      "cfg.hint" => "Mostra la categoria",
      "cfg.hint_desc" => "La vedono tutti, impostore compreso.",
      "cfg.guess" => "Ultima possibilità",
      "cfg.guess_desc" => "Un impostore scoperto può ancora vincere indovinando la parola.",
      "cfg.categories" => "Categorie",
      "cfg.all" => "Tutte",
      "cfg.none" => "Nessuna",

      # ── Secret ──
      "secret.crew" => "😇 Sei un CIVILE",
      "secret.word" => "La tua parola",
      "secret.category" => "Categoria",
      "secret.impostor" => "SEI L'IMPOSTORE!",
      "secret.impostor_hint" => "Non conosci la parola. Ascolta, bluffa e mimetizzati! 🤫",

      # ── Reveal ──
      "reveal.title" => "Il tuo segreto",
      "reveal.tap" => "Tocca per vedere il tuo segreto",
      "reveal.nobody_looks" => "Assicurati che nessuno guardi il tuo schermo",
      "reveal.keep_secret" => "Non dirlo a nessuno. Nemmeno un indizio!",
      "reveal.keep_secret_local" => "Memorizzalo, copri lo schermo e passa il telefono.",
      "reveal.got_it" => "Capito!",
      "reveal.hide" => "Nascondi",
      "reveal.hide_pass" => "Nascondi e passa al prossimo",
      "reveal.start_game" => "Inizia il gioco!",
      "reveal.pass_to" => "Passa il telefono a",
      "reveal.i_am" => "Sono %{name}, mostrami!",
      "reveal.waiting" => "Aspettiamo tutti",
      "reveal.start_anyway" => "Inizia comunque",

      # ── Playing ──
      "play.starts" => "Comincia",
      "play.turn" => "Turno di",
      "play.draw_turn" => "Disegna adesso",
      "play.pass_phone" => "Passa il telefono a %{name}",
      "play.your_stroke" => "Tocca a te! Disegna UN tratto ✏️",
      "play.local_stroke" => "%{name} disegna un tratto",
      "play.order" => "Ordine",
      "play.round" => "Giro %{n}",
      "play.next" => "Fatto, avanti!",
      "play.skip" => "Salta il turno",
      "play.see_mine" => "Rivedi la mia parola",
      "play.peek_local" => "Rivedi la parola di qualcuno",
      "play.vote" => "Si vota!",
      "peek.who" => "La parola di chi?",
      "peek.hide" => "Nascondi",

      # ── Voting ──
      "vote.title" => "Chi è l'impostore?",
      "vote.you_are_out" => "Sei fuori. Guarda gli altri decidere!",
      "vote.votes" => "Voti espressi",
      "vote.close" => "Chiudi la votazione ora",
      "vote.local_hint" => "Discutetene ad alta voce, poi tocca chi ha scelto il gruppo.",
      "vote.pick_one" => "Scegli qualcuno",
      "vote.eliminate" => "Elimina %{name}",
      "vote.tie" => "Pareggio: nessuno esce",

      # ── Guess ──
      "guess.caught" => "Scoperto, %{name}!",
      "guess.chance" => "Ma puoi ancora vincere: indovina la parola segreta!",
      "guess.pass_to" => "Passa il telefono a %{name}",
      "guess.placeholder" => "La parola segreta è…",
      "guess.submit" => "Indovina!",
      "guess.give_up" => "Mi arrendo",
      "guess.waiting" => "%{name} sta cercando di indovinare la parola…",

      # ── Result ──
      "result.tie" => "Pareggio!",
      "result.tie_desc" => "Nessuno esce. Continuate a parlare, qualcuno mente…",
      "result.out" => "%{name} è eliminato!",
      "result.was_impostor" => "era un IMPOSTORE",
      "result.was_crew" => "era un CIVILE",
      "result.guess_failed" => "Ha provato «%{text}» ma ha sbagliato!",
      "result.alive" => "Restano %{n} giocatori in gioco",
      "result.continue" => "Continua a giocare",
      "result.waiting_host" => "Aspettiamo l'host…",

      # ── End ──
      "end.crew_wins" => "Vincono i civili!",
      "end.impostors_win" => "Vincono gli impostori!",
      "end.guessed" => "%{name} ha indovinato «%{text}»!",
      "end.the_word" => "La parola era",
      "end.roles" => "Chi era chi",
      "end.impostor" => "Impostore",
      "end.crew" => "Civile",
      "end.scores" => "Punteggio",
      "end.pts" => "pt",
      "end.again" => "Gioca ancora",

      # ── Rejoin ──
      "rejoin.title" => "Partita in corso",
      "rejoin.pick" => "Ti sei disconnesso? Tocca il tuo giocatore per rientrare:",
      "rejoin.lobby_pick" => "Eri già in questa stanza? Riprendi il tuo posto:",
      "rejoin.wait_hint" =>
        "Al momento risultano tutti connessi. Se sei uscito per sbaglio, aspetta qualche secondo e il tuo giocatore apparirà qui automaticamente.",
      "rejoin.welcome" => "Bentornato, %{name}! 🎉",

      # ── Errors ──
      "err.not_enough_players" => "Servono almeno 3 giocatori",
      "err.no_categories" => "Scegli almeno una categoria",
      "err.full" => "Questa stanza è piena",
      "err.started" => "La partita è già iniziata",
      "err.not_found" => "Questa stanza non esiste più",
      "err.not_your_turn" => "Non è il tuo turno",
      "err.stroke_too_short" => "Tratto troppo corto! Disegna un po' di più ✏️",
      "err.already_online" => "Questo giocatore è già connesso"
    }
  end
end
