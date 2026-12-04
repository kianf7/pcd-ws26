
defmodule Client do
  def start do
    me = self()
    spawn(fn -> stdin_loop(me) end)
    loop()
  end

  def stdin_loop(client) do
    _ = IO.gets("")
    send(client, :stdin)
    stdin_loop(client)
  end

  def loop do
    receive do
      :stdin ->
        :global.send(:server, {:request, self()})
        loop()
      {:reply, message} ->
        IO.puts("> #{message}")
        loop()
    end
  end
end

