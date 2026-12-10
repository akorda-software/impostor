defmodule Impostor.I18nTest do
  use ExUnit.Case, async: true

  alias Impostor.I18n

  test "every locale has exactly the same keys as English" do
    en = Enum.sort(I18n.keys("en"))
    for code <- I18n.codes(), do: assert(Enum.sort(I18n.keys(code)) == en, "mismatch in #{code}")
  end

  test "interpolation and accept-language" do
    assert I18n.t("es", "player.default", n: 3) == "Jugador 3"
    assert I18n.t("xx", "player.default", n: 3) == "Player 3"
    assert I18n.from_accept_language("pt-BR,pt;q=0.9,en;q=0.8") == "pt"
    assert I18n.from_accept_language("ja,zh;q=0.9") == "en"
  end

  test "every concept has all six translations" do
    for cat <- Impostor.Words.Data.categories(), w <- cat.words, l <- Impostor.Words.locales() do
      assert is_binary(w[l]) and w[l] != ""
    end
  end
end
