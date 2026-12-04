defmodule Counter do
  def start do
    case :global.register_name(:counter, self()) do
      :yes ->
        primary(0)

      :no ->
        pid = :global.whereis_name(:counter)
        Process.flag(:trap_exit, true)
        Process.link(pid)
        backup(0)
    end
  end

  def primary(n) do
    receive do
      :increment ->
        primary(n + 1)
      :display ->
        IO.puts("#{n}")
        primary(n)
    end
  end

  def backup(n) do
    receive do
      {:EXIT, _, _} ->
        :global.register_name(:counter, self())
        primary(n)
    end
  end
end


