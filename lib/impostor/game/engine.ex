defmodule Impostor.Game.Engine do
  @moduledoc """
  Pure state machine of one game room. No processes, no I/O: every function
  receives a state and returns `{:ok, state}` or `{:error, reason}`.

  Phases: `:lobby -> :reveal -> :playing -> :voting -> (:guess) -> :result -> :playing ... -> :ended`

  Rooms are `:online` (each player on their own phone) or `:local` (one phone
  that gets passed around, controlled by the host device).
  """

  alias Impostor.Game.Rules
  alias Impostor.Words

  @avatars ~w(🦊 🐸 🦄 🥑 🍕 🤡 👻 🐙 🦖 🧀 🍄 🐼 🦆 🌮 🐵 🦉 🐢 🍩 🦀 🐧 🦁 🐝 🍉 🐷)
  @colors ~w(#ff4f8b #2ec4b6 #1d4ed8 #ffb703 #7b2cbf #06d6a0 #ff7b00 #8ac926 #e11d48 #4cc9f0
             #a16207 #db2777 #0f766e #6a4c93 #c2410c #65a30d #94a3b8 #f9844a #3a86ff #111827)
  @name_max 16
  @max_points 700
  @min_stroke_length 140

  defstruct code: nil,
            kind: :online,
            host_id: nil,
            phase: :lobby,
            players: [],
            config: %{},
            round: nil,
            scores: %{},
            used: [],
            games: 0

  # ── Construction ──────────────────────────────────────────────────────────

  def new(code, kind, host_id) when kind in [:online, :local] do
    %__MODULE__{code: code, kind: kind, host_id: host_id, config: default_config(kind)}
  end

  def default_config(kind) do
    %{
      mode: :words,
      impostors: 1,
      max_players: if(kind == :local, do: 6, else: 12),
      categories: Words.category_ids(),
      hint: true,
      guess: true,
      strokes: 1
    }
  end

  # ── Queries ───────────────────────────────────────────────────────────────

  def min_stroke_length, do: @min_stroke_length

  def player(%{players: players}, id), do: Enum.find(players, &(&1.id == id))

  def host?(state, id), do: state.host_id == id

  def player?(state, id), do: player(state, id) != nil

  @doc "Player id whose turn it is (`:playing` phase), or nil."
  def current_id(%{round: nil}), do: nil
  def current_id(%{round: r}), do: Enum.at(r.order, r.turn)

  def alive?(%{round: nil}, _), do: false
  def alive?(%{round: r}, id), do: id in r.alive

  def role(%{round: nil}, _), do: nil
  def role(%{round: r}, id), do: Map.get(r.roles, id)

  @doc """
  What a player is allowed to know: `%{role, word, category}`. The impostor
  never gets the word.
  """
  def secret(%{round: nil}, _id, _locale), do: nil

  def secret(%{round: r, config: c}, id, locale) do
    role = Map.get(r.roles, id)

    %{
      role: role,
      word: if(role == :crew, do: Words.form(r.concept, locale)),
      category: if(c.hint, do: r.category)
    }
  end

  @doc "The number of impostors that will actually play given the player count."
  def effective_impostors(state) do
    min(
      state.config.impostors,
      Rules.max_impostors(max(length(state.players), Rules.min_players()))
    )
  end

  # ── Dispatcher ────────────────────────────────────────────────────────────

  @doc """
  Applies `action` on behalf of `actor` (a player id for online games, the host
  device id for local ones).
  """
  def apply_action(state, actor, action) do
    case do_apply(state, actor, action) do
      {:ok, %__MODULE__{} = s} -> {:ok, s}
      {:error, _} = err -> err
    end
  end

  # Lobby
  defp do_apply(s, a, {:set_config, changes}),
    do: host_only(s, a, fn -> set_config(s, changes) end)

  defp do_apply(s, a, {:rename, id, name}), do: rename(s, a, id, name)
  defp do_apply(s, a, :add_local_player), do: host_only(s, a, fn -> add_local_player(s, "") end)

  defp do_apply(s, a, {:add_local_player, name}),
    do: host_only(s, a, fn -> add_local_player(s, name) end)

  defp do_apply(s, a, {:remove, id}), do: remove(s, a, id)
  defp do_apply(s, a, :start), do: host_only(s, a, fn -> start(s) end)
  defp do_apply(s, a, :take_host), do: take_host(s, a)
  # Reveal
  defp do_apply(s, a, :ready), do: ready(s, a)
  defp do_apply(s, a, :reveal_next), do: host_only(s, a, fn -> reveal_next(s) end)
  defp do_apply(s, a, :force_play), do: host_only(s, a, fn -> force_play(s) end)
  # Playing
  defp do_apply(s, a, :next_turn), do: next_turn(s, a)
  defp do_apply(s, a, {:stroke, stroke}), do: stroke(s, a, stroke)
  defp do_apply(s, a, :start_vote), do: host_only(s, a, fn -> start_vote(s) end)
  # Voting
  defp do_apply(s, a, {:vote, voter, target}), do: vote(s, a, voter, target)
  defp do_apply(s, a, :close_vote), do: host_only(s, a, fn -> close_vote(s) end)
  defp do_apply(s, a, {:eliminate, id}), do: host_only(s, a, fn -> eliminate(s, id) end)
  # Guess
  defp do_apply(s, a, {:guess, text}), do: guess(s, a, text)
  defp do_apply(s, a, :skip_guess), do: skip_guess(s, a)
  # Result
  defp do_apply(s, a, :continue), do: host_only(s, a, fn -> continue(s) end)
  defp do_apply(s, a, :to_lobby), do: host_only(s, a, fn -> to_lobby(s) end)
  defp do_apply(_s, _a, _), do: {:error, :unknown_action}

  defp host_only(s, actor, fun) do
    if host?(s, actor), do: fun.(), else: {:error, :not_host}
  end

  # An actor may act as `player_id` if it is that player, or if it is the host
  # device of a local game (one phone drives every player).
  defp acts_as?(s, actor, player_id) do
    actor == player_id or (s.kind == :local and actor == s.host_id)
  end

  # ── Lobby ─────────────────────────────────────────────────────────────────

  @doc "Adds a player in the lobby. Idempotent when the id already exists."
  def add_player(%{phase: :lobby} = s, id, name) do
    cond do
      player?(s, id) -> {:ok, s}
      length(s.players) >= player_limit(s) -> {:error, :full}
      true -> {:ok, put_new_player(s, id, name)}
    end
  end

  def add_player(s, id, _name) do
    if player?(s, id), do: {:ok, s}, else: {:error, :started}
  end

  defp player_limit(%{kind: :local}), do: Rules.max_players()
  defp player_limit(s), do: min(s.config.max_players, Rules.max_players())

  defp put_new_player(s, id, name) do
    n = length(s.players)
    used_avatars = Enum.map(s.players, & &1.avatar)
    used_colors = Enum.map(s.players, & &1.color)
    avatar = pick_unused(@avatars, used_avatars, n)
    color = pick_unused(@colors, used_colors, n)

    player = %{
      id: id,
      name: unique_name(s, clean_name(name, "?"), nil),
      avatar: avatar,
      color: color
    }

    host_id =
      if s.kind == :online and not player?(s, s.host_id), do: id, else: s.host_id

    clamp_impostors(%{s | players: s.players ++ [player], host_id: host_id})
  end

  defp pick_unused(pool, used, n) do
    case Enum.shuffle(pool) |> Enum.find(&(&1 not in used)) do
      nil -> Enum.at(pool, rem(n, length(pool)))
      free -> free
    end
  end

  defp add_local_player(%{kind: :local, phase: :lobby} = s, name) do
    if length(s.players) >= Rules.max_players() do
      {:error, :full}
    else
      id = "p" <> Integer.to_string(:erlang.unique_integer([:positive]))
      {:ok, put_new_player(s, id, name)}
    end
  end

  defp add_local_player(_, _), do: {:error, :invalid}

  defp rename(%{phase: :lobby} = s, actor, id, name) do
    if (player?(s, id) and acts_as?(s, actor, id)) or host?(s, actor) do
      case player(s, id) do
        nil ->
          {:error, :not_found}

        p ->
          new = unique_name(s, clean_name(name, p.name), id)

          {:ok,
           %{s | players: Enum.map(s.players, &if(&1.id == id, do: %{&1 | name: new}, else: &1))}}
      end
    else
      {:error, :not_allowed}
    end
  end

  defp rename(_s, _a, _id, _name), do: {:error, :invalid}

  defp remove(%{phase: :lobby} = s, actor, id) do
    cond do
      not player?(s, id) -> {:error, :not_found}
      not (acts_as?(s, actor, id) or host?(s, actor)) -> {:error, :not_allowed}
      true -> {:ok, drop_player(s, id)}
    end
  end

  defp remove(_s, _a, _id), do: {:error, :invalid}

  defp drop_player(s, id) do
    players = Enum.reject(s.players, &(&1.id == id))

    host =
      if s.kind == :online and s.host_id == id, do: next_host(players, s.host_id), else: s.host_id

    clamp_impostors(%{s | players: players, host_id: host, scores: Map.delete(s.scores, id)})
  end

  defp next_host([], current), do: current
  defp next_host([p | _], _), do: p.id

  defp take_host(%{kind: :online} = s, actor) do
    if player?(s, actor), do: {:ok, %{s | host_id: actor}}, else: {:error, :not_allowed}
  end

  defp take_host(_, _), do: {:error, :invalid}

  defp set_config(%{phase: :lobby} = s, changes) do
    min_max = max(Rules.min_players(), length(s.players))

    cfg =
      Enum.reduce(changes, s.config, fn {k, v}, acc ->
        case sanitize(k, v, min_max) do
          {:ok, key, val} -> Map.put(acc, key, val)
          :skip -> acc
        end
      end)

    {:ok, clamp_impostors(%{s | config: cfg})}
  end

  defp set_config(_, _), do: {:error, :invalid}

  defp sanitize(:mode, v, _) when v in [:words, :draw], do: {:ok, :mode, v}
  defp sanitize(:hint, v, _) when is_boolean(v), do: {:ok, :hint, v}
  defp sanitize(:guess, v, _) when is_boolean(v), do: {:ok, :guess, v}
  defp sanitize(:strokes, v, _) when v in 1..3, do: {:ok, :strokes, v}

  defp sanitize(:max_players, v, min_max) when is_integer(v) and v >= 3 and v <= 20,
    do: {:ok, :max_players, max(v, min_max)}

  defp sanitize(:impostors, v, _) when is_integer(v) and v >= 1,
    do: {:ok, :impostors, min(v, Rules.max_impostors(Rules.max_players()))}

  defp sanitize(:categories, v, _) when is_list(v) do
    {:ok, :categories, Enum.filter(Words.category_ids(), &(&1 in v))}
  end

  defp sanitize(_, _, _), do: :skip

  # Keeps the configured number of impostors valid for the table size.
  defp clamp_impostors(s) do
    n =
      if s.kind == :local,
        do: length(s.players),
        else: max(length(s.players), s.config.max_players)

    limit = Rules.max_impostors(max(n, Rules.min_players()))
    %{s | config: %{s.config | impostors: min(s.config.impostors, limit)}}
  end

  @doc "Highest allowed number of impostors for the current lobby."
  def impostor_limit(s) do
    n =
      if s.kind == :local,
        do: length(s.players),
        else: max(length(s.players), s.config.max_players)

    Rules.max_impostors(max(n, Rules.min_players()))
  end

  defp clean_name(name, fallback) do
    case name
         |> to_string()
         |> String.replace(~r/\s+/u, " ")
         |> String.trim()
         |> String.slice(0, @name_max) do
      "" -> fallback
      clean -> clean
    end
  end

  defp unique_name(s, name, own_id) do
    taken = for p <- s.players, p.id != own_id, do: String.downcase(p.name)

    if String.downcase(name) in taken do
      Enum.find_value(2..99, name, fn i ->
        candidate = "#{String.slice(name, 0, @name_max - 3)} #{i}"
        if String.downcase(candidate) not in taken, do: candidate
      end)
    else
      name
    end
  end

  # ── Start ─────────────────────────────────────────────────────────────────

  def start(%{phase: :lobby} = s) do
    n = length(s.players)

    cond do
      n < Rules.min_players() ->
        {:error, :not_enough_players}

      s.config.categories == [] ->
        {:error, :no_categories}

      true ->
        ids = Enum.map(s.players, & &1.id)
        impostors = ids |> Enum.shuffle() |> Enum.take(effective_impostors(s))
        roles = Map.new(ids, &{&1, if(&1 in impostors, do: :impostor, else: :crew)})
        concept = Words.pick(s.config.categories, s.used)

        used = if concept.ref in s.used, do: [concept.ref], else: s.used ++ [concept.ref]

        round = %{
          concept: concept,
          category: concept.category,
          roles: roles,
          # The first one in the order is NEVER an impostor.
          order: Rules.order(ids, roles),
          alive: ids,
          ready: [],
          reveal_idx: 0,
          turn: 0,
          turns_taken: 0,
          votes: %{},
          strokes: [],
          out: [],
          last: nil,
          guess: nil,
          winner: nil
        }

        {:ok, %{s | phase: :reveal, round: round, used: used}}
    end
  end

  def start(_), do: {:error, :invalid}

  # ── Reveal ────────────────────────────────────────────────────────────────

  defp ready(%{phase: :reveal, kind: :online} = s, actor) do
    if player?(s, actor) do
      r = s.round
      {:ok, %{s | round: %{r | ready: Enum.uniq([actor | r.ready])}}}
    else
      {:error, :not_allowed}
    end
  end

  defp ready(_, _), do: {:error, :invalid}

  defp reveal_next(%{phase: :reveal, kind: :local} = s) do
    r = s.round
    idx = r.reveal_idx + 1

    if idx >= length(r.order) do
      {:ok, begin_play(%{s | round: %{r | reveal_idx: idx}})}
    else
      {:ok, %{s | round: %{r | reveal_idx: idx}}}
    end
  end

  defp reveal_next(_), do: {:error, :invalid}

  defp force_play(%{phase: :reveal} = s), do: {:ok, begin_play(s)}
  defp force_play(_), do: {:error, :invalid}

  defp begin_play(s) do
    r = %{s.round | turn: 0, turns_taken: 0, votes: %{}}
    %{s | phase: :playing, round: r}
  end

  # ── Playing ───────────────────────────────────────────────────────────────

  defp next_turn(%{phase: :playing, config: %{mode: :words}} = s, actor) do
    cur = current_id(s)

    if host?(s, actor) or acts_as?(s, actor, cur) do
      r = s.round

      {:ok,
       %{s | round: %{r | turn: rem(r.turn + 1, length(r.order)), turns_taken: r.turns_taken + 1}}}
    else
      {:error, :not_your_turn}
    end
  end

  defp next_turn(%{phase: :playing, config: %{mode: :draw}} = s, actor) do
    # Skipping a turn in drawing mode (e.g. an absent player): host only.
    if host?(s, actor), do: {:ok, advance_draw_turn(s)}, else: {:error, :not_allowed}
  end

  defp next_turn(_, _), do: {:error, :invalid}

  defp stroke(%{phase: :playing, config: %{mode: :draw}} = s, actor, raw) do
    cur = current_id(s)

    if acts_as?(s, actor, cur) do
      case sanitize_stroke(raw, cur, player(s, cur)) do
        nil ->
          {:error, :bad_stroke}

        stroke ->
          if stroke_length(stroke.pts) < @min_stroke_length do
            {:error, :stroke_too_short}
          else
            r = s.round
            r = %{r | strokes: r.strokes ++ [Map.put(stroke, :n, length(r.strokes))]}
            {:ok, advance_draw_turn(%{s | round: r})}
          end
      end
    else
      {:error, :not_your_turn}
    end
  end

  defp stroke(_, _, _), do: {:error, :invalid}

  defp advance_draw_turn(s) do
    r = s.round
    taken = r.turns_taken + 1
    r = %{r | turns_taken: taken, turn: rem(r.turn + 1, length(r.order))}
    s = %{s | round: r}

    if taken >= length(r.order) * s.config.strokes do
      open_vote(s)
    else
      s
    end
  end

  defp sanitize_stroke(%{"pts" => pts} = raw, pid, player),
    do: sanitize_stroke(%{pts: pts, w: raw["w"]}, pid, player)

  defp sanitize_stroke(%{pts: pts} = raw, pid, player) when is_list(pts) do
    points =
      pts
      |> Enum.take(@max_points)
      |> Enum.flat_map(fn
        [x, y] when is_number(x) and is_number(y) ->
          [[clamp(round(x), 0, 1000), clamp(round(y), 0, 1000)]]

        _ ->
          []
      end)

    w = if is_number(raw[:w]), do: clamp(round(raw[:w]), 2, 40), else: 8

    if points == [] do
      nil
    else
      %{pid: pid, color: player.color, w: w, pts: points}
    end
  end

  defp sanitize_stroke(_, _, _), do: nil

  @doc "Total Euclidean path length of a stroke in the 1000x1000 logical canvas space."
  def stroke_length(pts) when is_list(pts) do
    pts
    |> Enum.chunk_every(2, 1, :discard)
    |> Enum.reduce(0.0, fn [[x1, y1], [x2, y2]], acc ->
      dx = x2 - x1
      dy = y2 - y1
      acc + :math.sqrt(dx * dx + dy * dy)
    end)
  end

  defp clamp(v, lo, hi), do: v |> max(lo) |> min(hi)

  # ── Voting ────────────────────────────────────────────────────────────────

  defp start_vote(%{phase: :playing} = s), do: {:ok, open_vote(s)}
  defp start_vote(_), do: {:error, :invalid}

  defp open_vote(s), do: %{s | phase: :voting, round: %{s.round | votes: %{}}}

  defp vote(%{phase: :voting, kind: :online} = s, actor, voter, target) do
    r = s.round

    cond do
      actor != voter -> {:error, :not_allowed}
      voter not in r.alive -> {:error, :not_alive}
      target not in r.alive or target == voter -> {:error, :bad_target}
      true -> {:ok, %{s | round: %{r | votes: Map.put(r.votes, voter, target)}}}
    end
  end

  defp vote(_, _, _, _), do: {:error, :invalid}

  defp close_vote(%{phase: :voting} = s) do
    r = s.round

    case Rules.tally(r.votes, r.alive) do
      {:out, id, counts} -> {:ok, resolve_out(s, id, counts)}
      {:tie, tied, counts} -> {:ok, to_result(s, %{kind: :tie, tied: tied, counts: counts})}
    end
  end

  defp close_vote(_), do: {:error, :invalid}

  defp eliminate(%{phase: :voting} = s, id) do
    if id in s.round.alive, do: {:ok, resolve_out(s, id, %{})}, else: {:error, :bad_target}
  end

  defp eliminate(_, _), do: {:error, :invalid}

  defp resolve_out(s, id, counts) do
    r = s.round
    role = Map.fetch!(r.roles, id)
    alive = List.delete(r.alive, id)
    last = %{kind: :out, id: id, role: role, counts: counts}
    r = %{r | alive: alive, out: r.out ++ [id], last: last, votes: %{}}
    s = %{s | round: r}
    winner = Rules.winner(alive, r.roles)

    cond do
      winner == :impostors -> finish(s, :impostors)
      role == :impostor and s.config.guess -> %{s | phase: :guess}
      winner == :crew -> finish(s, :crew)
      true -> %{s | phase: :result}
    end
  end

  defp to_result(s, last), do: %{s | phase: :result, round: %{s.round | last: last, votes: %{}}}

  # ── Guess (Mr. White's last chance) ───────────────────────────────────────

  defp guess(%{phase: :guess} = s, actor, text) do
    r = s.round
    guesser = r.last.id

    if acts_as?(s, actor, guesser) do
      text = text |> to_string() |> String.trim() |> String.slice(0, 60)

      if text == "" do
        {:error, :empty_guess}
      else
        correct? = Rules.guess_correct?(text, Words.forms(r.concept))
        s = %{s | round: %{r | guess: %{id: guesser, text: text, correct: correct?}}}
        {:ok, after_guess(s, correct?)}
      end
    else
      {:error, :not_allowed}
    end
  end

  defp guess(_, _, _), do: {:error, :invalid}

  defp skip_guess(%{phase: :guess} = s, actor) do
    guesser = s.round.last.id

    if host?(s, actor) or acts_as?(s, actor, guesser) do
      s = %{s | round: %{s.round | guess: %{id: guesser, text: "", correct: false}}}
      {:ok, after_guess(s, false)}
    else
      {:error, :not_allowed}
    end
  end

  defp skip_guess(_, _), do: {:error, :invalid}

  defp after_guess(s, true), do: finish(s, :impostors)

  defp after_guess(s, false) do
    case Rules.winner(s.round.alive, s.round.roles) do
      nil -> %{s | phase: :result}
      winner -> finish(s, winner)
    end
  end

  # ── Continue / end ────────────────────────────────────────────────────────

  defp continue(%{phase: :result} = s) do
    r = s.round

    r = %{
      r
      | order: Rules.order(r.alive, r.roles),
        turn: 0,
        turns_taken: 0,
        votes: %{},
        last: nil,
        guess: nil
    }

    {:ok, %{s | phase: :playing, round: r}}
  end

  defp continue(_), do: {:error, :invalid}

  defp finish(s, winner) do
    r = %{s.round | winner: winner}

    points =
      Enum.reduce(r.roles, %{}, fn {id, role}, acc ->
        gained =
          cond do
            winner == :crew and role == :crew -> 1
            winner == :impostors and role == :impostor -> 2
            true -> 0
          end

        Map.put(acc, id, gained)
      end)

    scores = Map.merge(s.scores, points, fn _id, old, add -> old + add end)
    %{s | phase: :ended, round: r, scores: scores, games: s.games + 1}
  end

  defp to_lobby(%{phase: phase} = s) when phase != :lobby do
    {:ok, clamp_impostors(%{s | phase: :lobby, round: nil})}
  end

  defp to_lobby(_), do: {:error, :invalid}

  # ── Automatic transitions that depend on who is connected ────────────────

  @doc """
  Applies automatic transitions when every player has completed the step:
  everyone has seen their word, or every alive player has voted.
  Temporary disconnects do not prematurely skip anyone (the host can always
  force-start or close the vote explicitly).
  """
  def settle(%{phase: :reveal, kind: :online} = s, _online) do
    ids = Enum.map(s.players, & &1.id)

    if ids != [] and Enum.all?(ids, &(&1 in s.round.ready)), do: begin_play(s), else: s
  end

  def settle(%{phase: :voting, kind: :online} = s, _online) do
    voters = s.round.alive

    if voters != [] and Enum.all?(voters, &Map.has_key?(s.round.votes, &1)) do
      {:ok, closed} = close_vote(s)
      closed
    else
      s
    end
  end

  def settle(s, _online), do: s
end
