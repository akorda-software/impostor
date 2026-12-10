defmodule Impostor.I18n.En do
  @moduledoc false

  def messages do
    %{
      # ── Common ──
      "common.cancel" => "Cancel",
      "common.copied" => "Link copied! 📋",
      "common.loading" => "Loading…",
      "common.reconnecting" => "Reconnecting…",
      "player.default" => "Player %{n}",

      # ── Home ──
      "home.tagline" => "Who's lying? Find the impostor!",
      "home.your_name" => "Your name",
      "home.name_placeholder" => "What do they call you?",
      "home.need_name" => "Type your name first!",
      "home.create_online" => "Everyone on their phone",
      "home.create_online_hint" => "Share a code with your friends",
      "home.create_local" => "One phone, passed around",
      "home.create_local_hint" => "Everyone in the same room",
      "home.or" => "or",
      "home.join_title" => "Join with a code",
      "home.join" => "Join",
      "home.code_not_found" => "That room doesn't exist (or already closed)",
      "home.how.title" => "How do you play?",
      "home.how.1" =>
        "Everyone secretly gets the same word… except the impostor, who gets nothing!",
      "home.how.2" =>
        "In turns, each player says one word or clue about it. Don't be too obvious!",
      "home.how.3" =>
        "Then vote: who do you think is the impostor? The most voted player is out.",
      "home.how.4" =>
        "Civilians win by catching every impostor. Impostors win by surviving… or by guessing the word.",
      "home.how.draw" =>
        "Drawing mode: instead of speaking, you take turns adding a stroke to a shared drawing. Blend in without knowing what it is!",
      "home.footer" => "Made for laughing with friends 🎭",

      # ── Join ──
      "join.title" => "You've been invited!",
      "join.here" => "Already here (%{n})",
      "join.go" => "Let me in!",

      # ── Room ──
      "room.missing" => "This room doesn't exist or has already closed.",
      "room.started" => "This game has already started. Ask for a new one!",
      "room.foreign_local" => "This is a single-phone game, played on another device.",
      "room.home" => "Back home",
      "room.leave" => "Leave",
      "room.leave_confirm" => "Leave the game? You can come back using the same code.",
      "room.end" => "End game",
      "room.end_confirm" => "End this game and go back to the lobby?",

      # ── Lobby ──
      "lobby.code" => "Room code",
      "lobby.tap_copy" => "Tap to copy the link",
      "lobby.copy" => "Copy link",
      "lobby.share" => "Share",
      "lobby.share_text" => "Come play Impostor with me! Code: %{code}",
      "lobby.qr" => "QR code",
      "lobby.players" => "Players",
      "lobby.name" => "Name",
      "lobby.you" => "you",
      "lobby.kick" => "Remove player",
      "lobby.need_players" => "At least %{n} more needed to start",
      "lobby.start" => "Start game!",
      "lobby.waiting_host" => "Waiting for %{name} to start…",
      "lobby.take_host" => "Host is away: take control",
      "lobby.impostors_reduced" =>
        "There aren't enough players for that many impostors: only %{n} will play.",

      # ── Settings ──
      "cfg.title" => "Game settings",
      "cfg.mode" => "Game mode",
      "cfg.mode_words" => "Words",
      "cfg.mode_draw" => "Drawing",
      "cfg.mode_words_desc" => "Say a clue out loud, in turns.",
      "cfg.mode_draw_desc" => "Add one stroke each to a shared drawing.",
      "cfg.impostors" => "Impostors",
      "cfg.max_players" => "Max players",
      "cfg.strokes" => "Strokes each",
      "cfg.strokes_hint" => "How many lines each one draws",
      "cfg.hint" => "Show the category",
      "cfg.hint_desc" => "Everyone sees it, impostor included.",
      "cfg.guess" => "Last-chance guess",
      "cfg.guess_desc" => "A caught impostor can still win by guessing the word.",
      "cfg.categories" => "Categories",
      "cfg.all" => "All",
      "cfg.none" => "None",

      # ── Secret ──
      "secret.crew" => "😇 You're a CIVILIAN",
      "secret.word" => "Your word",
      "secret.category" => "Category",
      "secret.impostor" => "YOU'RE THE IMPOSTOR!",
      "secret.impostor_hint" => "You don't know the word. Listen, bluff and blend in! 🤫",

      # ── Reveal ──
      "reveal.title" => "Your secret",
      "reveal.tap" => "Tap to see your secret",
      "reveal.nobody_looks" => "Make sure nobody is peeking at your screen",
      "reveal.keep_secret" => "Don't tell anyone. Not even a hint!",
      "reveal.keep_secret_local" => "Memorize it, then hide the screen and pass the phone.",
      "reveal.got_it" => "Got it!",
      "reveal.hide" => "Hide",
      "reveal.hide_pass" => "Hide and pass to the next",
      "reveal.start_game" => "Start the game!",
      "reveal.pass_to" => "Pass the phone to",
      "reveal.i_am" => "I'm %{name}, show me!",
      "reveal.waiting" => "Waiting for everyone",
      "reveal.start_anyway" => "Start anyway",

      # ── Playing ──
      "play.starts" => "Starts",
      "play.turn" => "Turn of",
      "play.draw_turn" => "Drawing now",
      "play.pass_phone" => "Hand the phone to %{name}",
      "play.your_stroke" => "Your turn! Draw ONE stroke ✏️",
      "play.local_stroke" => "%{name} draws one stroke",
      "play.order" => "Order",
      "play.round" => "Round %{n}",
      "play.next" => "Done, next!",
      "play.skip" => "Skip turn",
      "play.see_mine" => "See my word again",
      "play.peek_local" => "Look at someone's word again",
      "play.vote" => "Time to vote!",
      "peek.who" => "Whose word?",
      "peek.hide" => "Hide it",

      # ── Voting ──
      "vote.title" => "Who's the impostor?",
      "vote.you_are_out" => "You're out. Watch the others decide!",
      "vote.votes" => "Votes cast",
      "vote.close" => "Close the vote now",
      "vote.local_hint" => "Discuss it out loud, then tap who the group chose.",
      "vote.pick_one" => "Pick someone",
      "vote.eliminate" => "Eliminate %{name}",
      "vote.tie" => "Tie: nobody leaves",

      # ── Guess ──
      "guess.caught" => "Busted, %{name}!",
      "guess.chance" => "But you can still win: guess the secret word!",
      "guess.pass_to" => "Hand the phone to %{name}",
      "guess.placeholder" => "The secret word is…",
      "guess.submit" => "Guess!",
      "guess.give_up" => "I give up",
      "guess.waiting" => "%{name} is trying to guess the word…",

      # ── Result ──
      "result.tie" => "It's a tie!",
      "result.tie_desc" => "Nobody leaves. Keep talking, someone is lying…",
      "result.out" => "%{name} is out!",
      "result.was_impostor" => "was an IMPOSTOR",
      "result.was_crew" => "was a CIVILIAN",
      "result.guess_failed" => "Tried to guess “%{text}” but missed!",
      "result.alive" => "%{n} players still in the game",
      "result.continue" => "Keep playing",
      "result.waiting_host" => "Waiting for the host…",

      # ── End ──
      "end.crew_wins" => "Civilians win!",
      "end.impostors_win" => "Impostors win!",
      "end.guessed" => "%{name} guessed “%{text}”!",
      "end.the_word" => "The word was",
      "end.roles" => "Who was who",
      "end.impostor" => "Impostor",
      "end.crew" => "Civilian",
      "end.scores" => "Scores",
      "end.pts" => "pts",
      "end.again" => "Play again",

      # ── Rejoin ──
      "rejoin.title" => "Game in progress",
      "rejoin.pick" => "Got disconnected? Tap your player to jump back in:",
      "rejoin.lobby_pick" => "Already in this room? Reclaim your player:",
      "rejoin.wait_hint" =>
        "Everyone looks connected right now. If you got disconnected, wait a few seconds and your player will appear here automatically.",
      "rejoin.welcome" => "Welcome back, %{name}! 🎉",

      # ── Errors ──
      "err.not_enough_players" => "You need at least 3 players",
      "err.no_categories" => "Pick at least one category",
      "err.full" => "This room is full",
      "err.started" => "The game has already started",
      "err.not_found" => "This room no longer exists",
      "err.not_your_turn" => "It's not your turn",
      "err.stroke_too_short" => "Stroke too short! Draw a bit more ✏️",
      "err.already_online" => "That player is already connected"
    }
  end
end
