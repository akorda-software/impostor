defmodule ImpostorWeb.HomeLive do
  use ImpostorWeb, :live_view

  alias Impostor.Games

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, nil)
     |> assign(:name, socket.assigns.saved_name)
     |> assign(:code, "")
     |> assign(:error, nil)}
  end

  @impl true
  def handle_params(_params, _uri, socket), do: {:noreply, socket}

  @impl true
  def handle_event("form", params, socket) do
    {:noreply,
     socket
     |> assign(:name, params["name"] || socket.assigns.name)
     |> assign(:code, Games.normalize_code(params["code"] || socket.assigns.code))
     |> assign(:error, nil)}
  end

  def handle_event("create_online", params, socket) do
    name = String.trim(params["name"] || socket.assigns.name)

    cond do
      is_nil(socket.assigns.pid) ->
        {:noreply, socket}

      String.trim(name) == "" ->
        {:noreply,
         socket
         |> assign(:error, t(socket.assigns.locale, "home.need_name"))
         |> push_event("shake", %{id: "name-input"})}

      true ->
        {:ok, code} = Games.create(:online, socket.assigns.pid, name: name)

        {:noreply,
         socket
         |> push_event("store", %{name: name})
         |> push_navigate(to: ~p"/r/#{code}")}
    end
  end

  def handle_event("create_local", _params, socket) do
    if socket.assigns.pid do
      locale = socket.assigns.locale
      names = for i <- 1..4, do: t(locale, "player.default", n: i)
      {:ok, code} = Games.create(:local, socket.assigns.pid, names: names)
      {:noreply, push_navigate(socket, to: ~p"/r/#{code}")}
    else
      {:noreply, socket}
    end
  end

  def handle_event("join", params, socket) do
    code = Games.normalize_code(params["code"] || socket.assigns.code)

    cond do
      String.length(code) < 4 or not Games.exists?(code) ->
        {:noreply,
         socket
         |> assign(:code, code)
         |> assign(:error, t(socket.assigns.locale, "home.code_not_found"))
         |> push_event("shake", %{id: "code-input"})}

      true ->
        {:noreply, push_navigate(socket, to: ~p"/r/#{code}")}
    end
  end

  def handle_event("set_locale", _params, socket), do: {:noreply, socket}

  @impl true
  def render(assigns) do
    assigns = assign_new(assigns, :flash, fn -> %{} end)

    ~H"""
    <Layouts.app flash={@flash} locale={@locale} toast={@toast}>
      <div class="topbar justify-end">
        <.lang_switcher locale={@locale} />
      </div>

      <header class="relative mb-6 text-center">
        <div class="flex items-end justify-center -space-x-4">
          <.mascot body="#ff4f8b" hat="fedora" mood="sly" class="w-28 animate-wiggle origin-bottom" />
          <.mascot
            body="#ffffff"
            hat="bowler"
            mood="shock"
            question
            class="w-24 animate-float mb-2"
          />
          <.mascot
            body="#4dabf7"
            hat="party"
            mood="happy"
            mustache={false}
            class="w-24 animate-wiggle origin-bottom [animation-delay:-0.7s]"
          />
        </div>
        <h1 class="mt-1 text-6xl leading-none text-ink drop-shadow-[4px_4px_0_#ffd23f] sm:text-7xl">
          IMPOSTOR
        </h1>
        <p class="mt-2 text-lg"><span class="marker">{t(@locale, "home.tagline")}</span></p>
      </header>

      <form
        id="create-form"
        phx-change="form"
        phx-submit="create_online"
        class="space-y-4"
        autocomplete="off"
      >
        <section class="card card-flat">
          <label class="label" for="name-input">{t(@locale, "home.your_name")}</label>
          <input
            id="name-input"
            name="name"
            type="text"
            class="input"
            maxlength="16"
            value={@name}
            placeholder={t(@locale, "home.name_placeholder")}
            phx-hook="Shake"
            autocapitalize="words"
            enterkeyhint="go"
          />
        </section>

        <section class="space-y-3">
          <button type="submit" class="btn btn-pink btn-lg btn-block">
            <span class="text-3xl">📱</span>
            <span class="text-left">
              {t(@locale, "home.create_online")}
              <small class="block font-body text-sm font-bold opacity-80">
                {t(@locale, "home.create_online_hint")}
              </small>
            </span>
          </button>

          <button type="button" phx-click="create_local" class="btn btn-sky btn-lg btn-block">
            <span class="text-3xl">🔄</span>
            <span class="text-left">
              {t(@locale, "home.create_local")}
              <small class="block font-body text-sm font-bold opacity-80">
                {t(@locale, "home.create_local_hint")}
              </small>
            </span>
          </button>
        </section>
      </form>

      <div class="my-4 flex items-center gap-3 py-1">
        <hr class="divider m-0 flex-1" />
        <span class="font-display text-lg opacity-60">{t(@locale, "home.or")}</span>
        <hr class="divider m-0 flex-1" />
      </div>

      <form id="join-form" phx-change="form" phx-submit="join" autocomplete="off">
        <section class="card card-yellow">
          <label class="label" for="code-input">{t(@locale, "home.join_title")}</label>
          <div class="flex gap-2">
            <input
              id="code-input"
              name="code"
              type="text"
              class="input input-code min-w-0"
              maxlength="4"
              value={@code}
              placeholder="ABCD"
              phx-hook="Shake"
              autocapitalize="characters"
              autocomplete="off"
              autocorrect="off"
              spellcheck="false"
              enterkeyhint="go"
            />
            <button
              type="submit"
              class="btn btn-ink px-5"
              disabled={String.length(@code) < 4}
            >
              {t(@locale, "home.join")}
            </button>
          </div>
        </section>
      </form>

      <p
        :if={@error}
        class="mt-4 rounded-2xl border-[3px] border-ink bg-white px-4 py-2 text-center font-black text-red"
      >
        ⚠️ {@error}
      </p>

      <details class="card card-flat mt-6 open:bg-white">
        <summary class="cursor-pointer font-display text-xl">
          ❓ {t(@locale, "home.how.title")}
        </summary>
        <ol class="mt-3 list-decimal space-y-2 pl-5">
          <li>{t(@locale, "home.how.1")}</li>
          <li>{t(@locale, "home.how.2")}</li>
          <li>{t(@locale, "home.how.3")}</li>
          <li>{t(@locale, "home.how.4")}</li>
        </ol>
        <p class="mt-3 rounded-xl bg-yellow/60 px-3 py-2">🎨 {t(@locale, "home.how.draw")}</p>
      </details>

      <p class="mt-8 text-center text-sm opacity-50">{t(@locale, "home.footer")}</p>
    </Layouts.app>
    """
  end
end
