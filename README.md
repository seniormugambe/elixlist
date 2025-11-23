# TodoList

A simple command-line todo list application built with Elixir.

## Features

- Add new todo items
- List all todos
- Mark items as completed
- Delete items
- Clear all completed items
- Persistent GenServer-based state management

## Usage

### Interactive CLI

Run the interactive CLI:

```bash
cd todo_list
elixir run.exs
```

### Programmatic API

```elixir
# Start a new todo list
{:ok, pid} = TodoList.List.start_link()

# Add items
{:ok, item} = TodoList.add(pid, "Buy groceries")

# List all items
TodoList.list(pid)

# Complete an item
TodoList.complete(pid, item.id)

# Delete an item
TodoList.delete(pid, item.id)

# Clear completed items
TodoList.clear_completed(pid)
```

## Running Tests

```bash
cd todo_list
mix test
```

## Development

```bash
# Compile the project
mix compile

# Start an interactive shell
iex -S mix
```

# elixlist
# elixlist
