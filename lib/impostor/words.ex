defmodule Impostor.Words do
  @moduledoc """
  Word bank access. A *concept* is one word with its translation in every
  supported language, so every player can see the word in their own language
  even when they play in the same room.
  """

  alias Impostor.Words.Data

  @locales [:es, :en, :fr, :it, :pt, :de]

  @categories (for cat <- Data.categories() do
                 words =
                   cat.words
                   |> Enum.with_index()
                   |> Enum.map(fn {forms, i} ->
                     %{ref: "#{cat.id}:#{i}", category: cat.id, forms: forms}
                   end)

                 %{id: cat.id, emoji: cat.emoji, names: cat.names, words: words}
               end)

  @doc "Supported locales as atoms."
  def locales, do: @locales

  @doc "Categories with `:id`, `:emoji` and `:names`."
  def categories, do: Enum.map(@categories, &Map.take(&1, [:id, :emoji, :names]))

  def category_ids, do: Enum.map(@categories, & &1.id)

  def category(id), do: Enum.find(@categories, &(&1.id == id))

  def category_name(id, locale) do
    case category(id) do
      nil -> id
      cat -> Map.get(cat.names, to_atom(locale)) || cat.names.en
    end
  end

  def category_emoji(id) do
    case category(id) do
      nil -> "❓"
      cat -> cat.emoji
    end
  end

  @doc """
  Picks a random concept from the given categories, avoiding `used` refs when
  possible. Returns `nil` when no category is valid.
  """
  def pick(category_ids, used \\ []) do
    pool = for c <- @categories, c.id in category_ids, w <- c.words, do: w

    fresh = Enum.reject(pool, &(&1.ref in used))

    case {fresh, pool} do
      {[], []} -> nil
      {[], pool} -> Enum.random(pool)
      {fresh, _} -> Enum.random(fresh)
    end
  end

  @doc "The word of a concept in the given locale (falls back to English)."
  def form(concept, locale), do: Map.get(concept.forms, to_atom(locale)) || concept.forms.en

  @doc "Every translation of a concept."
  def forms(concept), do: concept.forms |> Map.values() |> Enum.uniq()

  defp to_atom(l) when l in @locales, do: l
  defp to_atom("es"), do: :es
  defp to_atom("en"), do: :en
  defp to_atom("fr"), do: :fr
  defp to_atom("it"), do: :it
  defp to_atom("pt"), do: :pt
  defp to_atom("de"), do: :de
  defp to_atom(_), do: :en
end
