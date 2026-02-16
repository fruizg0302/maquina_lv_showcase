defmodule MaquinaLvShowcaseWeb.Components.Demo do
  use Phoenix.Component

  attr :title, :string, required: true
  attr :description, :string, default: nil
  slot :inner_block, required: true
  slot :code, required: true

  def demo_section(assigns) do
    assigns = assign_new(assigns, :id, fn -> "demo-#{System.unique_integer([:positive])}" end)

    ~H"""
    <div class="space-y-3" id={@id}>
      <div>
        <h3 class="text-lg font-semibold">{@title}</h3>
        <p :if={@description} class="text-sm text-[var(--muted-foreground)]">{@description}</p>
      </div>
      <div class="rounded-lg border border-[var(--border)] p-6 flex flex-wrap items-start gap-4">
        {render_slot(@inner_block)}
      </div>
      <div>
        <button
          phx-click={Phoenix.LiveView.JS.toggle(to: "##{@id} [data-demo-code]")}
          class="text-sm text-[var(--muted-foreground)] hover:text-[var(--foreground)] cursor-pointer flex items-center gap-1"
        >
          <svg
            xmlns="http://www.w3.org/2000/svg"
            width="14"
            height="14"
            viewBox="0 0 24 24"
            fill="none"
            stroke="currentColor"
            stroke-width="2"
            stroke-linecap="round"
            stroke-linejoin="round"
          >
            <polyline points="16 18 22 12 16 6"></polyline>
            <polyline points="8 6 2 12 8 18"></polyline>
          </svg>
          <span>View code</span>
        </button>
        <div class="hidden mt-2" data-demo-code>
          <pre class="rounded-lg bg-[var(--muted)] p-4 overflow-x-auto text-sm"><code>{render_slot(@code)}</code></pre>
        </div>
      </div>
    </div>
    """
  end

  attr :attrs, :list, required: true
  attr :title, :string, default: "Attributes"

  def api_table(assigns) do
    ~H"""
    <div class="space-y-3 mt-8">
      <h3 class="text-lg font-semibold">{@title}</h3>
      <div class="rounded-lg border border-[var(--border)] overflow-hidden">
        <table class="w-full text-sm">
          <thead>
            <tr class="border-b border-[var(--border)] bg-[var(--muted)]">
              <th class="text-left p-3 font-medium">Attribute</th>
              <th class="text-left p-3 font-medium">Type</th>
              <th class="text-left p-3 font-medium">Default</th>
              <th class="text-left p-3 font-medium">Values</th>
            </tr>
          </thead>
          <tbody>
            <tr :for={attr <- @attrs} class="border-b border-[var(--border)] last:border-b-0">
              <td class="p-3 font-mono text-xs">{attr.name}</td>
              <td class="p-3 font-mono text-xs">{attr.type}</td>
              <td class="p-3 font-mono text-xs">{attr.default}</td>
              <td class="p-3 font-mono text-xs">{attr.values}</td>
            </tr>
          </tbody>
        </table>
      </div>
    </div>
    """
  end

  attr :title, :string, required: true
  attr :description, :string, required: true
  attr :tier, :string, required: true

  def page_header(assigns) do
    ~H"""
    <div class="space-y-2 mb-8">
      <div class="flex items-center gap-2">
        <span class="text-xs font-medium px-2 py-0.5 rounded-full bg-[var(--muted)] text-[var(--muted-foreground)]">
          {@tier}
        </span>
      </div>
      <h1 class="text-3xl font-bold tracking-tight">{@title}</h1>
      <p class="text-[var(--muted-foreground)]">{@description}</p>
    </div>
    """
  end
end
