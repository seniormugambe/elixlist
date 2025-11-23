defmodule TodoList do
  @moduledoc """
  A simple todo list application.
  """

  alias TodoList.List

  @doc """
  Starts a new todo list.
  """
  def new do
    {:ok, pid} = List.start_link()
    pid
  end

  @doc """
  Adds a new item to the todo list.
  """
  def add(pid, title) do
    List.add_item(pid, title)
  end

  @doc """
  Lists all items in the todo list.
  """
  def list(pid) do
    List.list_items(pid)
  end

  @doc """
  Marks an item as completed.
  """
  def complete(pid, id) do
    List.complete_item(pid, id)
  end

  @doc """
  Deletes an item from the todo list.
  """
  def delete(pid, id) do
    List.delete_item(pid, id)
  end

  @doc """
  Removes all completed items.
  """
  def clear_completed(pid) do
    List.clear_completed(pid)
  end
end
