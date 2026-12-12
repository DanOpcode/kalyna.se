defmodule Kalyna.Career do
  @moduledoc """
  Shared career facts used by the localized portfolio copy.

  The start year matches the earliest documented professional assignment in
  `Kalyna.Experience` (Ericsson, 2015). The number of years is computed from the
  current UTC year when the site is rendered, so an incremental production build
  after New Year also refreshes the copy.
  """

  @start_year 2015

  @doc "The first year of professional software development."
  def start_year, do: @start_year

  @doc "Completed calendar years of professional experience in the current UTC year."
  def years_of_experience do
    years_of_experience(DateTime.utc_now().year)
  end

  @doc "Completed calendar years of professional experience in a given year."
  def years_of_experience(year) when is_integer(year), do: year - @start_year
end
