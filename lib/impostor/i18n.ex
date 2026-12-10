defmodule Impostor.I18n do
  @moduledoc """
  Tiny translation layer. Messages live in `Impostor.I18n.{En,Es,Fr,It,Pt,De}`
  as flat `"key" => "text %{binding}"` maps. English is the fallback.
  """

  alias Impostor.I18n.{De, En, Es, Fr, It, Pt}

  @locales [
    %{code: "es", flag: "🇪🇸", name: "Español"},
    %{code: "en", flag: "🇬🇧", name: "English"},
    %{code: "fr", flag: "🇫🇷", name: "Français"},
    %{code: "it", flag: "🇮🇹", name: "Italiano"},
    %{code: "pt", flag: "🇵🇹", name: "Português"},
    %{code: "de", flag: "🇩🇪", name: "Deutsch"}
  ]

  @codes Enum.map(@locales, & &1.code)
  @default "en"

  @messages %{
    "es" => Es.messages(),
    "en" => En.messages(),
    "fr" => Fr.messages(),
    "it" => It.messages(),
    "pt" => Pt.messages(),
    "de" => De.messages()
  }

  def locales, do: @locales
  def codes, do: @codes
  def default, do: @default

  def supported?(code), do: code in @codes

  def flag(code), do: Enum.find_value(@locales, "🌍", &(&1.code == code && &1.flag))

  @doc "All message keys of a locale (used by tests to check completeness)."
  def keys(locale), do: @messages |> Map.fetch!(locale) |> Map.keys()

  @doc """
  Translates `key` for `locale`, interpolating `%{name}` placeholders from
  `bindings`. Falls back to English and finally to the key itself.
  """
  def t(locale, key, bindings \\ []) do
    text =
      get_in(@messages, [locale, key]) ||
        get_in(@messages, [@default, key]) ||
        key

    interpolate(text, bindings)
  end

  defp interpolate(text, []), do: text

  defp interpolate(text, bindings) do
    Regex.replace(~r/%\{(\w+)\}/, text, fn whole, name ->
      case Enum.find(bindings, fn {k, _} -> Atom.to_string(k) == name end) do
        {_, value} -> to_string(value)
        nil -> whole
      end
    end)
  end

  defp parse_q(q) do
    case Float.parse(q) do
      {f, _} -> f
      :error -> 0.0
    end
  end

  @doc """
  Picks the best supported locale from an `Accept-Language` header value.
  """
  def from_accept_language(nil), do: @default

  def from_accept_language(header) when is_binary(header) do
    header
    |> String.split(",")
    |> Enum.map(fn part ->
      [tag | params] = String.split(String.trim(part), ";")

      q =
        case params do
          ["q=" <> q] -> parse_q(q)
          _ -> 1.0
        end

      {tag |> String.downcase() |> String.split("-") |> hd(), q}
    end)
    |> Enum.sort_by(fn {_, q} -> -q end)
    |> Enum.find_value(@default, fn {lang, _} -> lang in @codes && lang end)
  end
end
