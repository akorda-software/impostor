defmodule ImpostorWeb.RoomLiveTest do
  use ImpostorWeb.ConnCase, async: true

  import Phoenix.LiveViewTest

  alias Impostor.Game.{Engine, Room}
  alias Impostor.Games

  defp live_as(conn, path, pid) do
    conn
    |> put_connect_params(%{"pid" => pid, "name" => ""})
    |> live(path)
  end

  test "home renders in the browser language", %{conn: conn} do
    conn = put_req_header(conn, "accept-language", "de-DE,de;q=0.9")
    {:ok, view, html} = live(conn, ~p"/")
    assert html =~ "IMPOSTOR"
    assert has_element?(view, "#name-input")
    assert render(view) =~ "Wie spielt man?"
  end

  test "language can be switched in place", %{conn: conn} do
    {:ok, view, _} = live(conn, ~p"/")
    html = view |> element("#lang-switcher button[phx-value-locale=fr]") |> render_click()
    assert html =~ "Comment on joue"
  end

  test "unknown room shows a friendly message", %{conn: conn} do
    {:ok, _view, html} = live_as(conn, "/r/ZZZZ", "pid-x")
    assert html =~ "ZZZZ" or html =~ "no existe" or html =~ "doesn't exist"
  end

  test "create a local game from home and play the reveal", %{conn: conn} do
    {:ok, view, _} = live_as(conn, ~p"/", "dev1")

    assert {:error, {:live_redirect, %{to: "/r/" <> code}}} =
             render_click(view, "create_local", %{})

    {:ok, room, html} = live_as(conn, "/r/#{code}", "dev1")
    assert html =~ code
    render_click(room, "start", %{})
    assert has_element?(room, "button[phx-click=show]")
    render_click(room, "show", %{})
    assert render(room) =~ "secret"
    render_click(room, "reveal_next", %{})
    # 4 default players
    for _ <- 1..3 do
      render_click(room, "show", %{})
      render_click(room, "reveal_next", %{})
    end

    assert has_element?(room, "#turn-banner")
    render_click(room, "start_vote", %{})
    assert render(room) =~ "vote-tile"
  end

  test "online game: join with a code, start, reveal, vote and finish", %{conn: conn} do
    {:ok, code} = Games.create(:online, "host", name: "Ana")

    {:ok, host, _} = live_as(conn, "/r/#{code}", "host")
    {:ok, guest, html} = live_as(build_conn(), "/r/#{code}", "g1")
    assert html =~ "join-name"
    guest |> form("#room-join-form", %{name: "Beto"}) |> render_submit()
    {:ok, guest3, _} = live_as(build_conn(), "/r/#{code}", "g2")
    guest3 |> form("#room-join-form", %{name: "Cris"}) |> render_submit()

    assert render(host) =~ "Beto"
    render_click(host, "start", %{})

    for v <- [host, guest, guest3] do
      render_click(v, "show", %{})
      render_click(v, "ready", %{})
    end

    %{state: s} = Room.snapshot(code)
    assert s.phase == :playing
    assert s.round.roles[hd(s.round.order)] == :crew

    render_click(host, "start_vote", %{})
    %{state: s} = Room.snapshot(code)
    {crew, _} = Enum.find(s.round.roles, fn {_, r} -> r == :crew end)

    for {v, id} <- [{host, "host"}, {guest, "g1"}, {guest3, "g2"}] do
      target = if id == crew, do: Enum.find(["host", "g1", "g2"], &(&1 != crew)), else: crew
      render_click(v, "vote", %{"id" => target})
    end

    %{state: s} = Room.snapshot(code)
    assert s.phase in [:ended, :guess]
    refute Engine.secret(s, "host", "en") == nil
  end

  test "drawing canvas hook gets strokes", %{conn: conn} do
    {:ok, code} = Games.create(:local, "dev2", names: ["A", "B", "C"])
    {:ok, room, _} = live_as(conn, "/r/#{code}", "dev2")
    render_click(room, "cfg_set", %{"key" => "mode", "val" => "draw"})
    render_click(room, "start", %{})
    Room.act(code, "dev2", :force_play)
    assert has_element?(room, "#canvas")
    render_hook(room, "stroke", %{"pts" => [[10, 10], [200, 300]], "w" => 12})
    assert_push_event(room, "canvas:strokes", %{strokes: [%{pts: [[10, 10], [200, 300]]}]})

    assert {:reply, %{strokes: [_]}, _} =
             {:reply, %{strokes: Room.snapshot(code).state.round.strokes}, nil}
  end

  test "end game and leave use custom in-app confirmation modals", %{conn: conn} do
    {:ok, code} = Games.create(:local, "dev3", names: ["A", "B", "C"])
    {:ok, room, _} = live_as(conn, "/r/#{code}", "dev3")
    render_click(room, "start", %{})

    refute has_element?(room, "[data-confirm]")
    refute has_element?(room, "#confirm-modal")

    # Open end-game modal and cancel
    room |> element("#end-game-btn") |> render_click()
    assert has_element?(room, "#confirm-modal")
    room |> element("#confirm-cancel") |> render_click()
    refute has_element?(room, "#confirm-modal")
    assert Room.snapshot(code).state.phase == :reveal

    # Open leave modal and confirm -> navigates home
    room |> element("#leave-btn") |> render_click()
    assert has_element?(room, "#confirm-modal")

    assert {:error, {:live_redirect, %{to: "/"}}} =
             room |> element("#confirm-accept") |> render_click()

    # Re-enter and confirm end game -> returns to lobby
    {:ok, room2, _} = live_as(build_conn(), "/r/#{code}", "dev3")
    room2 |> element("#end-game-btn") |> render_click()
    assert has_element?(room2, "#confirm-modal")
    room2 |> element("#confirm-accept") |> render_click()
    refute has_element?(room2, "#confirm-modal")
    assert Room.snapshot(code).state.phase == :lobby
  end

  test "short stroke is rejected with toast and does not advance turn", %{conn: conn} do
    {:ok, code} = Games.create(:local, "dev4", names: ["A", "B", "C"])
    {:ok, room, _} = live_as(conn, "/r/#{code}", "dev4")
    render_click(room, "cfg_set", %{"key" => "mode", "val" => "draw"})
    render_click(room, "start", %{})
    Room.act(code, "dev4", :force_play)

    render_hook(room, "stroke", %{"pts" => [[10, 10], [20, 20]], "w" => 12})
    assert_push_event(room, "canvas:state", %{can: true})
    assert has_element?(room, "#toast")
    assert Room.snapshot(code).state.round.strokes == []
  end

  test "disconnected player can rejoin an in-progress game by claiming their seat", %{conn: conn} do
    {:ok, code} = Games.create(:online, "host", name: "Ana")
    {:ok, host, _} = live_as(conn, "/r/#{code}", "host")
    {:ok, guest, _} = live_as(build_conn(), "/r/#{code}", "g1")
    guest |> form("#room-join-form", %{name: "Beto"}) |> render_submit()
    {:ok, guest3, _} = live_as(build_conn(), "/r/#{code}", "g2")
    guest3 |> form("#room-join-form", %{name: "Cris"}) |> render_submit()

    render_click(host, "start", %{})
    Room.act(code, "host", :force_play)

    # New browser arrives while everyone is connected -> sees wait state
    {:ok, newcomer, _} = live_as(build_conn(), "/r/#{code}", "new-device")
    assert has_element?(newcomer, "#rejoin-wait")
    refute has_element?(newcomer, "#claim-g1")

    # Guest disconnects -> their seat appears live on the rejoin screen
    ref = Process.monitor(guest.pid)
    GenServer.stop(guest.pid)
    assert_receive {:DOWN, ^ref, :process, _, :normal}
    _ = :sys.get_state(GenServer.whereis(Room.via(code)))
    _ = :sys.get_state(newcomer.pid)

    assert has_element?(newcomer, "#claim-g1")
    refute has_element?(newcomer, "#claim-host")

    # Reclaim Beto's seat -> enters the active game and persists pid
    newcomer |> element("#claim-g1") |> render_click()
    assert_push_event(newcomer, "store", %{pid: "g1", name: "Beto"})
    assert has_element?(newcomer, "#turn-banner")
    assert "g1" in Room.snapshot(code).online

    # If the host disconnects mid-game, another player sees take-host button
    href = Process.monitor(host.pid)
    GenServer.stop(host.pid)
    assert_receive {:DOWN, ^href, :process, _, :normal}
    _ = :sys.get_state(GenServer.whereis(Room.via(code)))
    _ = :sys.get_state(newcomer.pid)

    assert has_element?(newcomer, "#take-host-midgame")
  end

  test "adding a local player uses localized default name and kicking prunes online list", %{
    conn: conn
  } do
    {:ok, local_code} = Games.create(:local, "dev5", names: ["J1", "J2", "J3"])
    {:ok, local_view, _} = live_as(conn, "/r/#{local_code}", "dev5")
    render_click(local_view, "cfg_step", %{"key" => "players", "delta" => "1"})
    names = Enum.map(Room.snapshot(local_code).state.players, & &1.name)
    assert List.last(names) == "Player 4"

    {:ok, online_code} = Games.create(:online, "h1", name: "Ana")
    {:ok, host, _} = live_as(build_conn(), "/r/#{online_code}", "h1")
    {:ok, guest, _} = live_as(build_conn(), "/r/#{online_code}", "g1")
    guest |> form("#room-join-form", %{name: "Beto"}) |> render_submit()
    assert "g1" in Room.snapshot(online_code).online

    render_click(host, "kick", %{"id" => "g1"})
    refute "g1" in Room.snapshot(online_code).online
  end
end
