defmodule Impostor.I18n.Fr do
  @moduledoc false

  def messages do
    %{
      # ── Common ──
      "common.cancel" => "Annuler",
      "common.copied" => "Lien copié ! 📋",
      "common.loading" => "Chargement…",
      "common.reconnecting" => "Reconnexion…",
      "player.default" => "Joueur %{n}",

      # ── Home ──
      "home.tagline" => "Qui ment ? Démasque l'imposteur !",
      "home.your_name" => "Ton prénom",
      "home.name_placeholder" => "Comment on t'appelle ?",
      "home.need_name" => "Écris d'abord ton prénom !",
      "home.create_online" => "Chacun sur son téléphone",
      "home.create_online_hint" => "Partage un code avec tes amis",
      "home.create_local" => "Un seul téléphone qui circule",
      "home.create_local_hint" => "Tous dans la même pièce",
      "home.or" => "ou",
      "home.join_title" => "Rejoindre avec un code",
      "home.join" => "Entrer",
      "home.code_not_found" => "Ce salon n'existe pas (ou il est fermé)",
      "home.how.title" => "Comment on joue ?",
      "home.how.1" =>
        "Tout le monde reçoit en secret le même mot… sauf l'imposteur, qui ne reçoit rien !",
      "home.how.2" => "À tour de rôle, chacun dit un mot ou un indice. Sans être trop évident !",
      "home.how.3" => "Ensuite on vote : qui est l'imposteur ? Le plus voté est éliminé.",
      "home.how.4" =>
        "Les civils gagnent en démasquant tous les imposteurs. Les imposteurs gagnent en survivant… ou en devinant le mot.",
      "home.how.draw" =>
        "Mode dessin : au lieu de parler, chacun ajoute un trait à un dessin commun. Fais semblant sans savoir ce qu'on dessine !",
      "home.footer" => "Fait pour rire entre amis 🎭",

      # ── Join ──
      "join.title" => "Tu es invité(e) !",
      "join.here" => "Déjà là (%{n})",
      "join.go" => "Laisse-moi entrer !",

      # ── Room ──
      "room.missing" => "Ce salon n'existe pas ou est déjà fermé.",
      "room.started" => "Cette partie a déjà commencé. Demande-en une nouvelle !",
      "room.foreign_local" =>
        "C'est une partie à un seul téléphone, jouée sur un autre appareil.",
      "room.home" => "Retour à l'accueil",
      "room.leave" => "Quitter",
      "room.leave_confirm" => "Quitter la partie ? Tu pourras revenir avec le même code.",
      "room.end" => "Terminer la partie",
      "room.end_confirm" => "Terminer cette partie et retourner au salon ?",

      # ── Lobby ──
      "lobby.code" => "Code de la partie",
      "lobby.tap_copy" => "Touche pour copier le lien",
      "lobby.copy" => "Copier le lien",
      "lobby.share" => "Partager",
      "lobby.share_text" => "Viens jouer à Imposteur avec moi ! Code : %{code}",
      "lobby.qr" => "Code QR",
      "lobby.players" => "Joueurs",
      "lobby.name" => "Prénom",
      "lobby.you" => "toi",
      "lobby.kick" => "Retirer le joueur",
      "lobby.need_players" => "Il en faut encore au moins %{n} pour commencer",
      "lobby.start" => "Lancer la partie !",
      "lobby.waiting_host" => "On attend que %{name} lance la partie…",
      "lobby.take_host" => "L'hôte est absent : prends la main",
      "lobby.impostors_reduced" =>
        "Pas assez de joueurs pour autant d'imposteurs : il y en aura %{n}.",

      # ── Settings ──
      "cfg.title" => "Réglages de la partie",
      "cfg.mode" => "Mode de jeu",
      "cfg.mode_words" => "Mots",
      "cfg.mode_draw" => "Dessin",
      "cfg.mode_words_desc" => "Dites un indice à voix haute, chacun son tour.",
      "cfg.mode_draw_desc" => "Chacun ajoute un trait à un dessin commun.",
      "cfg.impostors" => "Imposteurs",
      "cfg.max_players" => "Joueurs max",
      "cfg.strokes" => "Traits chacun",
      "cfg.strokes_hint" => "Combien de lignes chacun dessine",
      "cfg.hint" => "Montrer la catégorie",
      "cfg.hint_desc" => "Tout le monde la voit, imposteur compris.",
      "cfg.guess" => "Dernière chance",
      "cfg.guess_desc" => "Un imposteur démasqué peut encore gagner en devinant le mot.",
      "cfg.categories" => "Catégories",
      "cfg.all" => "Toutes",
      "cfg.none" => "Aucune",

      # ── Secret ──
      "secret.crew" => "😇 Tu es CIVIL",
      "secret.word" => "Ton mot",
      "secret.category" => "Catégorie",
      "secret.impostor" => "TU ES L'IMPOSTEUR !",
      "secret.impostor_hint" =>
        "Tu ne connais pas le mot. Écoute, bluffe et fonds-toi dans la masse ! 🤫",

      # ── Reveal ──
      "reveal.title" => "Ton secret",
      "reveal.tap" => "Touche pour voir ton secret",
      "reveal.nobody_looks" => "Vérifie que personne ne regarde ton écran",
      "reveal.keep_secret" => "Ne le dis à personne. Pas même un indice !",
      "reveal.keep_secret_local" => "Mémorise-le, cache l'écran et passe le téléphone.",
      "reveal.got_it" => "Compris !",
      "reveal.hide" => "Cacher",
      "reveal.hide_pass" => "Cacher et passer au suivant",
      "reveal.start_game" => "Lancer le jeu !",
      "reveal.pass_to" => "Passe le téléphone à",
      "reveal.i_am" => "Je suis %{name}, montre-moi !",
      "reveal.waiting" => "On attend tout le monde",
      "reveal.start_anyway" => "Commencer quand même",

      # ── Playing ──
      "play.starts" => "Commence",
      "play.turn" => "Au tour de",
      "play.draw_turn" => "Dessine maintenant",
      "play.pass_phone" => "Passe le téléphone à %{name}",
      "play.your_stroke" => "À toi ! Dessine UN trait ✏️",
      "play.local_stroke" => "%{name} dessine un trait",
      "play.order" => "Ordre",
      "play.round" => "Tour %{n}",
      "play.next" => "Fait, suivant !",
      "play.skip" => "Passer le tour",
      "play.see_mine" => "Revoir mon mot",
      "play.peek_local" => "Revoir le mot de quelqu'un",
      "play.vote" => "Au vote !",
      "peek.who" => "Le mot de qui ?",
      "peek.hide" => "Cacher",

      # ── Voting ──
      "vote.title" => "Qui est l'imposteur ?",
      "vote.you_are_out" => "Tu es éliminé(e). Regarde les autres décider !",
      "vote.votes" => "Votes exprimés",
      "vote.close" => "Clore le vote maintenant",
      "vote.local_hint" =>
        "Discutez à voix haute, puis touche la personne choisie par le groupe.",
      "vote.pick_one" => "Choisis quelqu'un",
      "vote.eliminate" => "Éliminer %{name}",
      "vote.tie" => "Égalité : personne ne sort",

      # ── Guess ──
      "guess.caught" => "Démasqué, %{name} !",
      "guess.chance" => "Mais tu peux encore gagner : devine le mot secret !",
      "guess.pass_to" => "Passe le téléphone à %{name}",
      "guess.placeholder" => "Le mot secret est…",
      "guess.submit" => "Deviner !",
      "guess.give_up" => "J'abandonne",
      "guess.waiting" => "%{name} essaie de deviner le mot…",

      # ── Result ──
      "result.tie" => "Égalité !",
      "result.tie_desc" => "Personne ne sort. Continuez à parler, quelqu'un ment…",
      "result.out" => "%{name} est éliminé(e) !",
      "result.was_impostor" => "était IMPOSTEUR",
      "result.was_crew" => "était CIVIL",
      "result.guess_failed" => "A tenté « %{text} » mais a raté !",
      "result.alive" => "Il reste %{n} joueurs en jeu",
      "result.continue" => "Continuer",
      "result.waiting_host" => "On attend l'hôte…",

      # ── End ──
      "end.crew_wins" => "Les civils gagnent !",
      "end.impostors_win" => "Les imposteurs gagnent !",
      "end.guessed" => "%{name} a deviné « %{text} » !",
      "end.the_word" => "Le mot était",
      "end.roles" => "Qui était qui",
      "end.impostor" => "Imposteur",
      "end.crew" => "Civil",
      "end.scores" => "Scores",
      "end.pts" => "pts",
      "end.again" => "Rejouer",

      # ── Rejoin ──
      "rejoin.title" => "Partie en cours",
      "rejoin.pick" => "Déconnecté(e) ? Touche ton joueur pour revenir dans la partie :",
      "rejoin.lobby_pick" => "Déjà dans ce salon ? Récupère ta place :",
      "rejoin.wait_hint" =>
        "Tout le monde semble connecté pour l'instant. Si tu as été déconnecté(e), attends quelques secondes et ton joueur apparaîtra ici automatiquement.",
      "rejoin.welcome" => "Bon retour, %{name} ! 🎉",

      # ── Errors ──
      "err.not_enough_players" => "Il faut au moins 3 joueurs",
      "err.no_categories" => "Choisis au moins une catégorie",
      "err.full" => "Ce salon est complet",
      "err.started" => "La partie a déjà commencé",
      "err.not_found" => "Ce salon n'existe plus",
      "err.not_your_turn" => "Ce n'est pas ton tour",
      "err.stroke_too_short" => "Trait trop court ! Dessine un peu plus ✏️",
      "err.already_online" => "Ce joueur est déjà connecté"
    }
  end
end
