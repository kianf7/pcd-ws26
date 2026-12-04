
defmodule Server do
  def start do
    :global.register_name(:server, self())
    loop()
  end

  def loop do
    receive do
      {:request, client} -> 
        IO.puts("Answering Request...")
        :global.send(:engine, {:message, client})
        loop()
    end
  end
end

