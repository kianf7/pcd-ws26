
defmodule Engine do
  def start do
    :global.register_name(:engine, self())
    loop([
      "Hello","How are you?","Nice!","Interesting",
      "Wow","Cool","Sure","Okay","Go on","Bye"])
  end

  def loop(messages) do
    receive do
      {:message, from} ->
        IO.puts("Generating Message...")
        reply = Enum.random(messages)
        send(from, {:reply, reply})
        loop(messages)
    end
  end
end


