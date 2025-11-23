defmodule TodoList.List do
  @moduledoc """
  GenServer that manages a todo list.
  """

  use GenServer
  alias TodoList.Item

  # Client API

  def start_link(opts \\ []) do
    GenServer.start_link(__MODULE__, [], opts)
  end

  def add_item(pid, title) do
    GenServer.call(pid, {:add_item, title})
  end

  def list_items(pid) do
    GenServer.call(pid, :list_items)
  end

  def complete_item(pid, id) do
    GenServer.call(pid, {:complete_item, id})
  end

  def delete_item(pid, id) do
    GenServer.call(pid, {:delete_item, id})
  end

  def clear_completed(pid) do
    GenServer.call(pid, :clear_completed)
  end

  # Server Callbacks

  @impl true
  def init(_) do
    {:ok, []}
  end

  @impl true
  def handle_call({:add_item, title}, _from, items) do
    item = Item.new(title)
    new_items = [item | items]
    {:reply, {:ok, item}, new_items}
  end

  @impl true
  def handle_call(:list_items, _from, items) do
    {:reply, Enum.reverse(items), items}
  end

  @impl true
  def handle_call({:complete_item, id}, _from, items) do
    case Enum.find_index(items, &(&1.id == id)) do
      nil ->
        {:reply, {:error, :not_found}, items}

      index ->
        item = Enum.at(items, index)
        updated_item = %{item | completed: true}
        new_items = List.replace_at(items, index, updated_item)
        {:reply, {:ok, updated_item}, new_items}
    end
  end

  @impl true
  def handle_call({:delete_item, id}, _from, items) do
    new_items = Enum.reject(items, &(&1.id == id))
    {:reply, :ok, new_items}
  end

  @impl true
  def handle_call(:clear_completed, _from, items) do
    new_items = Enum.reject(items, & &1.completed)
    {:reply, :ok, new_items}
  end
end
