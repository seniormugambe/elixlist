defmodule TodoList.CLI do
  @moduledoc """
  Command-line interface for the todo list.
  """

  alias TodoList.List

  def main(_args \\ []) do
    {:ok, pid} = List.start_link(name: :todo_list)
    IO.puts("\n📝 Welcome to TodoList!\n")
    loop(pid)
  end

  defp loop(pid) do
    IO.puts("\nCommands: [a]dd, [l]ist, [c]omplete, [d]elete, [x] clear completed, [q]uit")
    command = IO.gets("Enter command: ") |> String.trim() |> String.downcase()

    case command do
      "a" -> handle_add(pid)
      "l" -> handle_list(pid)
      "c" -> handle_complete(pid)
      "d" -> handle_delete(pid)
      "x" -> handle_clear_completed(pid)
      "q" -> IO.puts("Goodbye! 👋")
      _ -> IO.puts("Unknown command. Try again.")
    end

    if command != "q", do: loop(pid)
  end

  defp handle_add(pid) do
    title = IO.gets("Enter todo title: ") |> String.trim()
    {:ok, item} = List.add_item(pid, title)
    IO.puts("✅ Added: #{item.title}")
  end

  defp handle_list(pid) do
    items = List.list_items(pid)

    if Enum.empty?(items) do
      IO.puts("No items in your todo list.")
    else
      IO.puts("\nYour todos:")
      Enum.each(items, fn item ->
        status = if item.completed, do: "✓", else: " "
        IO.puts("  [#{status}] #{item.title} (ID: #{String.slice(item.id, 0..7)})")
      end)
    end
  end

  defp handle_complete(pid) do
    id = IO.gets("Enter item ID to complete: ") |> String.trim()
    
    case List.complete_item(pid, id) do
      {:ok, item} -> IO.puts("✓ Completed: #{item.title}")
      {:error, :not_found} -> IO.puts("Item not found.")
    end
  end

  defp handle_delete(pid) do
    id = IO.gets("Enter item ID to delete: ") |> String.trim()
    List.delete_item(pid, id)
    IO.puts("🗑️  Item deleted.")
  end

  defp handle_clear_completed(pid) do
    List.clear_completed(pid)
    IO.puts("🧹 Cleared all completed items.")
  end
end
