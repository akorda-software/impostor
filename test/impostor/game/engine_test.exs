defmodule Impostor.Game.EngineTest do
  use ExUnit.Case, async: true

  alias Impostor.Game.{Engine, Rules}

  defp lobby(n, kind \\ :online) do
    s = Engine.new("TEST", kind, "host")

    Enum.reduce(1..n, s, fn i, acc ->
      id = if kind == :online, do: "p#{i}", else: "l#{i}"
      {:ok, acc} = Engine.add_player(acc, id, "Player #{i}")
      acc
    end)
    |> then(fn s -> if kind == :online, do: %{s | host_id: "p1"}, else: s end)
  end

  defp act!(s, actor, action) do
    {:ok, s} = Engine.apply_action(s, actor, action)
    s
  end

  describe "rules" do
    test "the first player is never an impostor" do
      ids = Enum.map(1..8, &"p#{&1}")

      for _ <- 1..500 do
        impostors = ids |> Enum.shuffle() |> Enum.take(Enum.random(1..3))
        roles = Map.new(ids, &{&1, if(&1 in impostors, do: :impostor, else: :crew)})
        order = Rules.order(ids, roles)
        assert Enum.sort(order) == Enum.sort(ids)
        assert roles[hd(order)] == :crew
      end
    end

    test "impostors are always fewer than the crew" do
      for n <- 3..20 do
        assert Rules.max_impostors(n) < n - Rules.max_impostors(n)
      end
    end

    test "winner" do
      roles = %{"a" => :impostor, "b" => :crew, "c" => :crew, "d" => :crew}
      assert Rules.winner(["a", "b", "c", "d"], roles) == nil
      assert Rules.winner(["b", "c", "d"], roles) == :crew
      assert Rules.winner(["a", "b"], roles) == :impostors
    end

    test "tally handles ties and empty votes" do
      assert {:out, "a", _} = Rules.tally(%{"x" => "a", "y" => "a", "z" => "b"}, ["a", "b", "x"])
      assert {:tie, tied, _} = Rules.tally(%{"x" => "a", "y" => "b"}, ["a", "b"])
      assert Enum.sort(tied) == ["a", "b"]
      assert {:tie, [], _} = Rules.tally(%{}, ["a"])
    end

    test "guesses are lenient with accents, case and typos" do
      forms = ["Árbol", "Tree", "Arbre"]
      assert Rules.guess_correct?("arbol", forms)
      assert Rules.guess_correct?("  TREE ", forms)
      assert Rules.guess_correct?("arbrr", forms)
      refute Rules.guess_correct?("casa", forms)
      refute Rules.guess_correct?("", forms)
    end
  end

  describe "lobby" do
    test "names are made unique and trimmed" do
      s = Engine.new("TEST", :online, "p1")
      {:ok, s} = Engine.add_player(s, "p1", "  Ana  ")
      {:ok, s} = Engine.add_player(s, "p2", "ana")
      assert [%{name: "Ana"}, %{name: "ana 2"}] = s.players
    end

    test "cannot start with fewer than 3 players" do
      s = lobby(2)
      assert {:error, :not_enough_players} = Engine.apply_action(s, "p1", :start)
    end

    test "only the host can start" do
      s = lobby(4)
      assert {:error, :not_host} = Engine.apply_action(s, "p2", :start)
    end

    test "impostor count is clamped for the table size" do
      s = lobby(5)
      s = act!(s, "p1", {:set_config, %{max_players: 5, impostors: 4}})
      assert s.config.impostors == 2
    end

    test "cannot join once the game started, but can be a known player" do
      s = lobby(3) |> act!("p1", :start)
      assert {:error, :started} = Engine.add_player(s, "new", "Bob")
      assert {:ok, _} = Engine.add_player(s, "p2", "x")
    end

    test "room with max players is full" do
      s = lobby(3) |> act!("p1", {:set_config, %{max_players: 3}})
      assert {:error, :full} = Engine.add_player(s, "p9", "Late")
    end

    test "max_players cannot be lowered below current player count" do
      s = lobby(5) |> act!("p1", {:set_config, %{max_players: 3}})
      assert s.config.max_players == 5
    end

    test "next player joining an emptied online lobby becomes host" do
      s = Engine.new("TEST", :online, "p1")
      {:ok, s} = Engine.add_player(s, "p1", "Ana")
      s = act!(s, "p1", {:remove, "p1"})
      assert s.players == []
      {:ok, s} = Engine.add_player(s, "p2", "Beto")
      assert s.host_id == "p2"
    end
  end

  describe "full online game (words)" do
    test "starts, everyone gets ready, first player is crew" do
      for _ <- 1..100 do
        s = lobby(5) |> act!("p1", {:set_config, %{impostors: 2}}) |> act!("p1", :start)
        assert s.phase == :reveal
        r = s.round
        assert Enum.count(r.roles, fn {_, role} -> role == :impostor end) == 2
        assert r.roles[hd(r.order)] == :crew
      end
    end

    test "impostor never receives the word" do
      s = lobby(4) |> act!("p1", :start)
      {imp, _} = Enum.find(s.round.roles, fn {_, r} -> r == :impostor end)
      {crew, _} = Enum.find(s.round.roles, fn {_, r} -> r == :crew end)
      assert %{word: nil, role: :impostor} = Engine.secret(s, imp, "es")
      assert %{word: w, role: :crew} = Engine.secret(s, crew, "es")
      assert is_binary(w)
    end

    test "reveal settles when everyone connected is ready, then vote out the impostor" do
      ids = ["p1", "p2", "p3", "p4"]
      s = lobby(4) |> act!("p1", :start)
      s = Enum.reduce(ids, s, fn id, acc -> act!(acc, id, :ready) end)
      s = Engine.settle(s, ids)
      assert s.phase == :playing

      s = act!(s, "p1", :start_vote)
      assert s.phase == :voting
      {imp, _} = Enum.find(s.round.roles, fn {_, r} -> r == :impostor end)

      s =
        Enum.reduce(ids, s, fn id, acc ->
          target = if id == imp, do: Enum.find(ids, &(&1 != imp)), else: imp
          act!(acc, id, {:vote, id, target})
        end)

      s = Engine.settle(s, ids)
      # Impostor eliminated: Mr. White gets a last guess.
      assert s.phase == :guess
      assert s.round.last.id == imp

      s = act!(s, imp, {:guess, "definitely wrong word xyz"})
      assert s.phase == :ended
      assert s.round.winner == :crew
      assert s.scores[imp] == 0
      assert Enum.all?(ids -- [imp], &(s.scores[&1] == 1))
    end

    test "a right guess makes the impostors win" do
      s = lobby(4) |> act!("p1", :start) |> act!("p1", :force_play) |> act!("p1", :start_vote)
      {imp, _} = Enum.find(s.round.roles, fn {_, r} -> r == :impostor end)
      s = act!(s, "p1", {:eliminate, imp})
      assert s.phase == :guess
      word = Impostor.Words.form(s.round.concept, :en)
      assert {:error, :empty_guess} = Engine.apply_action(s, imp, {:guess, "   "})
      assert s.phase == :guess
      s = act!(s, imp, {:guess, word})
      assert s.phase == :ended
      assert s.round.winner == :impostors
      assert s.scores[imp] == 2
    end

    test "temporary disconnect does not prematurely advance reveal or voting" do
      ids = ["p1", "p2", "p3", "p4"]
      s = lobby(4) |> act!("p1", :start)
      s = act!(s, "p1", :ready)
      # Only p1 is online right now -> must stay in :reveal until all players are ready
      assert Engine.settle(s, ["p1"]).phase == :reveal

      s = s |> act!("p1", :force_play) |> act!("p1", :start_vote)
      s = act!(s, "p1", {:vote, "p1", "p2"})
      # Only p1 is online right now -> must stay in :voting until all alive vote
      assert Engine.settle(s, ["p1"]).phase == :voting
      # Once everyone alive votes, settle closes the vote
      s =
        s
        |> act!("p2", {:vote, "p2", "p1"})
        |> act!("p3", {:vote, "p3", "p2"})
        |> act!("p4", {:vote, "p4", "p2"})

      assert Engine.settle(s, ids).phase in [:result, :guess, :ended]
    end

    test "voting out a crew member with 3 players gives the win to the impostor" do
      s = lobby(3) |> act!("p1", :start) |> act!("p1", :force_play) |> act!("p1", :start_vote)
      {crew, _} = Enum.find(s.round.roles, fn {_, r} -> r == :crew end)
      s = act!(s, "p1", {:eliminate, crew})
      assert s.phase == :ended
      assert s.round.winner == :impostors
    end

    test "tie goes to the result screen, continue resumes with a crew starter" do
      ids = ["p1", "p2", "p3", "p4", "p5"]
      s = lobby(5) |> act!("p1", :start) |> act!("p1", :force_play) |> act!("p1", :start_vote)
      s = act!(s, "p1", {:vote, "p1", "p2"}) |> act!("p2", {:vote, "p2", "p1"})
      s = act!(s, "p1", :close_vote)
      assert s.phase == :result
      assert s.round.last.kind == :tie
      s = act!(s, "p1", :continue)
      assert s.phase == :playing
      assert Enum.sort(s.round.order) == ids
      assert s.round.roles[hd(s.round.order)] == :crew
    end

    test "next turn can be taken by the current player or the host only" do
      s = lobby(4) |> act!("p1", :start) |> act!("p1", :force_play)
      cur = Engine.current_id(s)
      other = Enum.find(["p1", "p2", "p3", "p4"], &(&1 != cur and &1 != "p1"))
      assert {:error, :not_your_turn} = Engine.apply_action(s, other, :next_turn)
      assert {:ok, s2} = Engine.apply_action(s, cur, :next_turn)
      assert Engine.current_id(s2) != cur
    end

    test "to_lobby keeps players and scores; play again works" do
      s = lobby(3) |> act!("p1", :start) |> act!("p1", :force_play) |> act!("p1", :start_vote)
      {crew, _} = Enum.find(s.round.roles, fn {_, r} -> r == :crew end)
      s = act!(s, "p1", {:eliminate, crew})
      s = act!(s, "p1", :to_lobby)
      assert s.phase == :lobby
      assert length(s.players) == 3
      assert Enum.sum(Map.values(s.scores)) > 0
      assert act!(s, "p1", :start).phase == :reveal
    end
  end

  describe "drawing mode" do
    test "strokes advance the turn and open the vote after everyone drew" do
      s =
        lobby(3)
        |> act!("p1", {:set_config, %{mode: :draw}})
        |> act!("p1", :start)
        |> act!("p1", :force_play)

      assert s.round.roles[Engine.current_id(s)] == :crew

      s =
        Enum.reduce(1..3, s, fn _, acc ->
          cur = Engine.current_id(acc)
          act!(acc, cur, {:stroke, %{"pts" => [[10, 10], [500, 900], [2000, -5]], "w" => 8}})
        end)

      assert s.phase == :voting
      assert length(s.round.strokes) == 3

      assert Enum.all?(s.round.strokes, fn st ->
               Enum.all?(st.pts, fn [x, y] -> x in 0..1000 and y in 0..1000 end)
             end)
    end

    test "only the current player can draw" do
      s =
        lobby(3)
        |> act!("p1", {:set_config, %{mode: :draw}})
        |> act!("p1", :start)
        |> act!("p1", :force_play)

      cur = Engine.current_id(s)
      other = Enum.find(["p1", "p2", "p3"], &(&1 != cur))

      assert {:error, :not_your_turn} =
               Engine.apply_action(s, other, {:stroke, %{"pts" => [[10, 10], [300, 300]]}})
    end

    test "rejects strokes shorter than the minimum length without advancing turn" do
      s =
        lobby(3)
        |> act!("p1", {:set_config, %{mode: :draw}})
        |> act!("p1", :start)
        |> act!("p1", :force_play)

      cur = Engine.current_id(s)

      assert {:error, :stroke_too_short} =
               Engine.apply_action(s, cur, {:stroke, %{"pts" => [[10, 10], [20, 20]], "w" => 8}})

      assert Engine.current_id(s) == cur
      assert s.round.strokes == []

      assert {:ok, s2} =
               Engine.apply_action(s, cur, {:stroke, %{"pts" => [[10, 10], [200, 10]], "w" => 8}})

      assert length(s2.round.strokes) == 1
      assert Engine.current_id(s2) != cur
    end
  end

  describe "single phone (local) game" do
    test "host device drives reveal one by one then play" do
      s = lobby(4, :local)
      s = act!(s, "host", :start)
      assert s.phase == :reveal
      s = Enum.reduce(1..4, s, fn _, acc -> act!(acc, "host", :reveal_next) end)
      assert s.phase == :playing
      cur = Engine.current_id(s)
      assert s.round.roles[cur] == :crew
    end

    test "host can draw for any player and eliminate directly" do
      s =
        lobby(3, :local)
        |> act!("host", {:set_config, %{mode: :draw}})
        |> act!("host", :start)
        |> act!("host", :force_play)

      s =
        Enum.reduce(1..3, s, fn _, acc ->
          act!(acc, "host", {:stroke, %{"pts" => [[10, 20], [300, 200]]}})
        end)

      assert s.phase == :voting
      id = hd(s.players).id
      assert {:ok, _} = Engine.apply_action(s, "host", {:eliminate, id})
    end

    test "someone else cannot control a local game" do
      s = lobby(3, :local)
      assert {:error, :not_host} = Engine.apply_action(s, "intruder", :start)
    end
  end
end
