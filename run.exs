#!/usr/bin/env elixir

# Simple script to run the todo list CLI
Mix.install([])

Code.require_file("lib/todo_list/item.ex")
Code.require_file("lib/todo_list/list.ex")
Code.require_file("lib/todo_list/cli.ex")

TodoList.CLI.main()
