defmodule MaquinaLvShowcaseWeb.HomeLive do
  use MaquinaLvShowcaseWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, socket}
  end

  def render(assigns) do
    ~H"""
    <div class="max-w-3xl space-y-8">
      <div class="space-y-4">
        <h1 class="text-4xl font-bold tracking-tight">Maquina LV</h1>
        <p class="text-xl text-[var(--muted-foreground)]">
          LiveView function components inspired by shadcn/ui.
          TailwindCSS 4.0, data-attribute CSS, JS hooks.
        </p>
      </div>

      <div class="grid gap-4 md:grid-cols-3">
        <.card>
          <.card_header>
            <.card_title text="Simple" size={:sm} />
            <.card_description text="Pure HEEx templates with data attributes, no JS." />
          </.card_header>
          <.card_content>
            <p class="text-2xl font-bold">5</p>
            <p class="text-sm text-[var(--muted-foreground)]">components</p>
          </.card_content>
        </.card>

        <.card>
          <.card_header>
            <.card_title text="Composite" size={:sm} />
            <.card_description text="Parent + child functions composed via slots." />
          </.card_header>
          <.card_content>
            <p class="text-2xl font-bold">8</p>
            <p class="text-sm text-[var(--muted-foreground)]">components</p>
          </.card_content>
        </.card>

        <.card>
          <.card_header>
            <.card_title text="Interactive" size={:sm} />
            <.card_description text="JS hooks for state management via data-state." />
          </.card_header>
          <.card_content>
            <p class="text-2xl font-bold">8</p>
            <p class="text-sm text-[var(--muted-foreground)]">components</p>
          </.card_content>
        </.card>
      </div>

      <div class="space-y-2">
        <h2 class="text-2xl font-semibold">All Components</h2>
        <div class="grid gap-2 sm:grid-cols-2 md:grid-cols-3">
          <.link
            :for={comp <- MaquinaLvShowcaseWeb.Components.LayoutHelpers.all_components()}
            navigate={comp.path}
            class="rounded-lg border border-[var(--border)] p-3 hover:bg-[var(--accent)] transition-colors"
          >
            <span class="font-medium">{comp.name}</span>
          </.link>
        </div>
      </div>
    </div>
    """
  end
end
