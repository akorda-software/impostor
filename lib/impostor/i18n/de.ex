defmodule Impostor.I18n.De do
  @moduledoc false

  def messages do
    %{
      # ── Common ──
      "common.cancel" => "Abbrechen",
      "common.copied" => "Link kopiert! 📋",
      "common.loading" => "Lädt…",
      "common.reconnecting" => "Verbinde neu…",
      "player.default" => "Spieler %{n}",

      # ── Home ──
      "home.tagline" => "Wer lügt? Entlarve den Impostor!",
      "home.your_name" => "Dein Name",
      "home.name_placeholder" => "Wie nennt man dich?",
      "home.need_name" => "Gib erst deinen Namen ein!",
      "home.create_online" => "Jeder mit seinem Handy",
      "home.create_online_hint" => "Teile einen Code mit deinen Freunden",
      "home.create_local" => "Ein Handy, das herumgeht",
      "home.create_local_hint" => "Alle im selben Raum",
      "home.or" => "oder",
      "home.join_title" => "Mit Code beitreten",
      "home.join" => "Los",
      "home.code_not_found" => "Diesen Raum gibt es nicht (oder er ist geschlossen)",
      "home.how.title" => "Wie spielt man?",
      "home.how.1" =>
        "Alle bekommen heimlich dasselbe Wort… außer dem Impostor, der bekommt nichts!",
      "home.how.2" =>
        "Reihum sagt jeder ein Wort oder einen Hinweis dazu. Nicht zu offensichtlich!",
      "home.how.3" =>
        "Dann wird abgestimmt: Wer ist der Impostor? Wer die meisten Stimmen hat, fliegt raus.",
      "home.how.4" =>
        "Die Zivilisten gewinnen, wenn sie alle Impostoren entlarven. Die Impostoren gewinnen, wenn sie überleben… oder das Wort erraten.",
      "home.how.draw" =>
        "Zeichenmodus: Statt zu reden, fügt jeder einen Strich zu einer gemeinsamen Zeichnung hinzu. Tarne dich, ohne zu wissen, was gemalt wird!",
      "home.footer" => "Gemacht zum Lachen mit Freunden 🎭",

      # ── Join ──
      "join.title" => "Du bist eingeladen!",
      "join.here" => "Schon dabei (%{n})",
      "join.go" => "Lass mich rein!",

      # ── Room ──
      "room.missing" => "Dieser Raum existiert nicht oder ist schon geschlossen.",
      "room.started" => "Dieses Spiel hat schon begonnen. Bitte um ein neues!",
      "room.foreign_local" => "Das ist ein Ein-Handy-Spiel, gespielt auf einem anderen Gerät.",
      "room.home" => "Zurück zum Start",
      "room.leave" => "Verlassen",
      "room.leave_confirm" => "Spiel verlassen? Mit demselben Code kommst du zurück.",
      "room.end" => "Spiel beenden",
      "room.end_confirm" => "Dieses Spiel beenden und zurück in die Lobby?",

      # ── Lobby ──
      "lobby.code" => "Spielcode",
      "lobby.tap_copy" => "Tippen, um den Link zu kopieren",
      "lobby.copy" => "Link kopieren",
      "lobby.share" => "Teilen",
      "lobby.share_text" => "Spiel mit mir Impostor! Code: %{code}",
      "lobby.qr" => "QR-Code",
      "lobby.players" => "Spieler",
      "lobby.name" => "Name",
      "lobby.you" => "du",
      "lobby.kick" => "Spieler entfernen",
      "lobby.need_players" => "Es fehlen noch mindestens %{n} zum Starten",
      "lobby.start" => "Spiel starten!",
      "lobby.waiting_host" => "Warte, bis %{name} startet…",
      "lobby.take_host" => "Gastgeber weg: Übernimm die Kontrolle",
      "lobby.impostors_reduced" =>
        "Zu wenige Spieler für so viele Impostoren: Es spielen nur %{n} mit.",

      # ── Settings ──
      "cfg.title" => "Spieleinstellungen",
      "cfg.mode" => "Spielmodus",
      "cfg.mode_words" => "Wörter",
      "cfg.mode_draw" => "Zeichnen",
      "cfg.mode_words_desc" => "Sagt reihum einen Hinweis laut.",
      "cfg.mode_draw_desc" => "Jeder fügt einen Strich zu einer gemeinsamen Zeichnung hinzu.",
      "cfg.impostors" => "Impostoren",
      "cfg.max_players" => "Max. Spieler",
      "cfg.strokes" => "Striche pro Person",
      "cfg.strokes_hint" => "Wie viele Linien jeder zeichnet",
      "cfg.hint" => "Kategorie anzeigen",
      "cfg.hint_desc" => "Alle sehen sie, auch der Impostor.",
      "cfg.guess" => "Letzte Chance",
      "cfg.guess_desc" => "Ein enttarnter Impostor kann noch gewinnen, indem er das Wort errät.",
      "cfg.categories" => "Kategorien",
      "cfg.all" => "Alle",
      "cfg.none" => "Keine",

      # ── Secret ──
      "secret.crew" => "😇 Du bist ZIVILIST",
      "secret.word" => "Dein Wort",
      "secret.category" => "Kategorie",
      "secret.impostor" => "DU BIST DER IMPOSTOR!",
      "secret.impostor_hint" => "Du kennst das Wort nicht. Hör zu, bluff und tarn dich! 🤫",

      # ── Reveal ──
      "reveal.title" => "Dein Geheimnis",
      "reveal.tap" => "Tippen, um dein Geheimnis zu sehen",
      "reveal.nobody_looks" => "Achte darauf, dass niemand auf deinen Bildschirm schaut",
      "reveal.keep_secret" => "Sag es niemandem. Nicht mal einen Hinweis!",
      "reveal.keep_secret_local" =>
        "Merk es dir, verdeck den Bildschirm und gib das Handy weiter.",
      "reveal.got_it" => "Verstanden!",
      "reveal.hide" => "Verbergen",
      "reveal.hide_pass" => "Verbergen und weitergeben",
      "reveal.start_game" => "Spiel starten!",
      "reveal.pass_to" => "Gib das Handy an",
      "reveal.i_am" => "Ich bin %{name}, zeig her!",
      "reveal.waiting" => "Warten auf alle",
      "reveal.start_anyway" => "Trotzdem starten",

      # ── Playing ──
      "play.starts" => "Es beginnt",
      "play.turn" => "Dran ist",
      "play.draw_turn" => "Zeichnet jetzt",
      "play.pass_phone" => "Gib das Handy an %{name}",
      "play.your_stroke" => "Du bist dran! Zeichne EINEN Strich ✏️",
      "play.local_stroke" => "%{name} zeichnet einen Strich",
      "play.order" => "Reihenfolge",
      "play.round" => "Runde %{n}",
      "play.next" => "Fertig, weiter!",
      "play.skip" => "Zug überspringen",
      "play.see_mine" => "Mein Wort nochmal ansehen",
      "play.peek_local" => "Wort von jemandem nochmal ansehen",
      "play.vote" => "Zeit zum Abstimmen!",
      "peek.who" => "Wessen Wort?",
      "peek.hide" => "Verbergen",

      # ── Voting ──
      "vote.title" => "Wer ist der Impostor?",
      "vote.you_are_out" => "Du bist raus. Sieh zu, wie die anderen entscheiden!",
      "vote.votes" => "Abgegebene Stimmen",
      "vote.close" => "Abstimmung jetzt beenden",
      "vote.local_hint" =>
        "Diskutiert laut und tippt auf die Person, die die Gruppe gewählt hat.",
      "vote.pick_one" => "Wähle jemanden",
      "vote.eliminate" => "%{name} rauswerfen",
      "vote.tie" => "Gleichstand: Niemand fliegt",

      # ── Guess ──
      "guess.caught" => "Erwischt, %{name}!",
      "guess.chance" => "Aber du kannst noch gewinnen: Errate das Geheimwort!",
      "guess.pass_to" => "Gib das Handy an %{name}",
      "guess.placeholder" => "Das Geheimwort ist…",
      "guess.submit" => "Raten!",
      "guess.give_up" => "Ich gebe auf",
      "guess.waiting" => "%{name} versucht, das Wort zu erraten…",

      # ── Result ──
      "result.tie" => "Gleichstand!",
      "result.tie_desc" => "Niemand fliegt. Redet weiter, jemand lügt…",
      "result.out" => "%{name} ist raus!",
      "result.was_impostor" => "war IMPOSTOR",
      "result.was_crew" => "war ZIVILIST",
      "result.guess_failed" => "Hat „%{text}“ versucht, lag aber falsch!",
      "result.alive" => "Noch %{n} Spieler im Spiel",
      "result.continue" => "Weiterspielen",
      "result.waiting_host" => "Warten auf den Gastgeber…",

      # ── End ──
      "end.crew_wins" => "Die Zivilisten gewinnen!",
      "end.impostors_win" => "Die Impostoren gewinnen!",
      "end.guessed" => "%{name} hat „%{text}“ erraten!",
      "end.the_word" => "Das Wort war",
      "end.roles" => "Wer war wer",
      "end.impostor" => "Impostor",
      "end.crew" => "Zivilist",
      "end.scores" => "Punkte",
      "end.pts" => "Pkt",
      "end.again" => "Nochmal spielen",

      # ── Rejoin ──
      "rejoin.title" => "Spiel läuft bereits",
      "rejoin.pick" => "Verbindung verloren? Tippe auf deinen Spieler, um wieder einzusteigen:",
      "rejoin.lobby_pick" => "Warst du schon im Raum? Hol dir deinen Platz zurück:",
      "rejoin.wait_hint" =>
        "Gerade wirken alle verbunden. Falls du rausgeflogen bist, warte ein paar Sekunden – dein Spieler erscheint hier automatisch.",
      "rejoin.welcome" => "Willkommen zurück, %{name}! 🎉",

      # ── Errors ──
      "err.not_enough_players" => "Es braucht mindestens 3 Spieler",
      "err.no_categories" => "Wähle mindestens eine Kategorie",
      "err.full" => "Dieser Raum ist voll",
      "err.started" => "Das Spiel hat schon begonnen",
      "err.not_found" => "Diesen Raum gibt es nicht mehr",
      "err.not_your_turn" => "Du bist nicht dran",
      "err.stroke_too_short" => "Strich zu kurz! Zeichne etwas mehr ✏️",
      "err.already_online" => "Dieser Spieler ist schon verbunden"
    }
  end
end
