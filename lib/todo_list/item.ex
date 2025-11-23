defmodule TodoList.Item do
  @moduledoc """
  Represents a single todo item.
  """

  defstruct [:id, :title, :completed, :created_at]

  @type t :: %__MODULE__{
    id: String.t(),
    title: String.t(),
    completed: boolean(),
    created_at: DateTime.t()
  }

  def new(title) do
    %__MODULE__{
      id: generate_id(),
      title: title,
      completed: false,
      created_at: DateTime.utc_now()
    }
  end

  defp generate_id do
    :crypto.strong_rand_bytes(16) |> Base.encode16(case: :lower)
  end
end
