defmodule Impostor.Game.Rules do
  @moduledoc "Pure helpers with the rules of the game (no state)."

  @min_players 3
  @max_players 20

  def min_players, do: @min_players
  def max_players, do: @max_players

  @doc """
  Maximum number of impostors for `n` players: they must always be strictly
  fewer than the crew, so the game is not decided from the start.
  """
  def max_impostors(n) when n < @min_players, do: 1
  def max_impostors(n), do: max(1, div(n - 1, 2))

  @doc """
  Shuffles `ids` into a play order where **the first player is never an
  impostor**. `roles` maps every id to `:crew` or `:impostor`.
  """
  def order([], _roles), do: []

  def order(ids, roles) do
    crew = Enum.filter(ids, &(Map.get(roles, &1) != :impostor))

    case crew do
      # Degenerate case (no crew left): nothing to protect, just shuffle.
      [] ->
        Enum.shuffle(ids)

      crew ->
        first = Enum.random(crew)
        [first | Enum.shuffle(List.delete(ids, first))]
    end
  end

  @doc "Returns `:crew`, `:impostors` or `nil` (game goes on)."
  def winner(alive, roles) do
    impostors = Enum.count(alive, &(Map.get(roles, &1) == :impostor))
    crew = length(alive) - impostors

    cond do
      impostors == 0 -> :crew
      impostors >= crew -> :impostors
      true -> nil
    end
  end

  @doc """
  Counts votes. Returns `{:out, id, counts}` when there is a single most-voted
  player or `{:tie, tied_ids, counts}` otherwise (also when nobody voted).
  """
  def tally(votes, alive) do
    counts =
      votes
      |> Map.values()
      |> Enum.filter(&(&1 in alive))
      |> Enum.frequencies()

    case Enum.sort_by(counts, fn {_id, c} -> -c end) do
      [] ->
        {:tie, [], counts}

      [{id, _}] ->
        {:out, id, counts}

      [{id, c1}, {_, c2} | _] when c1 > c2 ->
        {:out, id, counts}

      sorted ->
        {_, top} = hd(sorted)
        {:tie, for({id, c} <- sorted, c == top, do: id), counts}
    end
  end

  @doc "Lenient comparison of a guess against every translation of the word."
  def guess_correct?(text, forms) when is_binary(text) do
    guess = normalize(text)

    guess != "" and
      Enum.any?(forms, fn form ->
        target = normalize(form)

        guess == target or
          (String.length(target) >= 5 and levenshtein(guess, target) <= 1)
      end)
  end

  def guess_correct?(_, _), do: false

  @doc "Downcases, strips accents and keeps only letters and digits."
  def normalize(text) do
    text
    |> String.downcase()
    |> String.normalize(:nfd)
    |> String.replace(~r/\p{Mn}/u, "")
    |> String.replace("ß", "ss")
    |> String.replace(~r/[^\p{L}\p{N}]/u, "")
  end

  defp levenshtein(a, b) do
    a = String.graphemes(a)
    b = String.graphemes(b)
    row = Enum.to_list(0..length(b))

    {last, _} =
      Enum.reduce(a, {row, 1}, fn ca, {prev, i} ->
        {cur, _} =
          Enum.reduce(Enum.zip([b, prev, tl(prev)]), {[i], i}, fn {cb, diag, up}, {acc, left} ->
            cost = if ca == cb, do: 0, else: 1
            v = Enum.min([left + 1, up + 1, diag + cost])
            {acc ++ [v], v}
          end)

        {cur, i + 1}
      end)

    List.last(last)
  end
end
