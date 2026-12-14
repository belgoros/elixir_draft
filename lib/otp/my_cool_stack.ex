defmodule OTP.MyCoolStack do
  use Agent

  def start(initial_elements \\ []) do
    Agent.start(
      fn ->
        initial_elements
      end,
      name: __MODULE__
    )
  end

  def stop do
    Agent.stop(__MODULE__)
  end

  def push(element) do
    Agent.update(__MODULE__, fn state ->
      [element | state]
    end)
  end

  def inspect do
    Agent.get(__MODULE__, fn state ->
      state
    end)
  end

  def pop do
    Agent.get_and_update(__MODULE__, fn
      [] ->
        {{:error, "Empty stack"}, []}

      [head | rest] ->
        {head, rest}
    end)
  end
end
