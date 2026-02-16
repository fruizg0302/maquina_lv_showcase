defmodule MaquinaLvShowcaseWeb.HomeLive do
  use MaquinaLvShowcaseWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, socket}
  end

  def render(assigns) do
    ~H"""
    <div class="max-w-4xl space-y-10">
      <%!-- Hero --%>
      <div class="space-y-4">
        <div class="flex items-center gap-3">
          <h1 class="text-4xl font-bold tracking-tight">Maquina LV</h1>
          <.badge variant={:outline} size={:sm}>v0.1.0</.badge>
        </div>
        <p class="text-lg text-[var(--muted-foreground)] max-w-2xl">
          A LiveView function component library inspired by <span class="font-medium text-[var(--foreground)]">shadcn/ui</span>.
          Built with TailwindCSS 4.0, data-attribute CSS selectors, and JS hooks.
        </p>
        <div class="flex flex-wrap gap-2">
          <.badge variant={:secondary}>Phoenix LiveView</.badge>
          <.badge variant={:secondary}>TailwindCSS 4.0</.badge>
          <.badge variant={:secondary}>CSS Variables</.badge>
          <.badge variant={:secondary}>Data Attributes</.badge>
          <.badge variant={:secondary}>JS Hooks</.badge>
        </div>
      </div>

      <.separator />

      <%!-- Stats overview --%>
      <.stats_grid
        cards={[
          %{title: "Simple", value: "5", icon: :layout_dashboard, subtitle: "No JS required"},
          %{title: "Composite", value: "8", icon: :grid, subtitle: "Slot-based composition"},
          %{title: "Interactive", value: "8", icon: :activity, subtitle: "JS hooks + data-state"}
        ]}
        columns={3}
      />

      <.separator />

      <%!-- Simple Components --%>
      <div class="space-y-4">
        <div class="flex items-center gap-3">
          <h2 class="text-xl font-semibold">Simple</h2>
          <.badge variant={:success} size={:sm}>5 components</.badge>
        </div>
        <p class="text-sm text-[var(--muted-foreground)]">
          Pure HEEx templates with data attributes. No JavaScript required.
        </p>
        <div class="grid gap-3 sm:grid-cols-2 lg:grid-cols-3">
          <.link
            :for={comp <- simple_components()}
            navigate={comp.path}
            class="group rounded-lg border border-[var(--border)] p-4 hover:bg-[var(--accent)] hover:border-[var(--accent-foreground)]/20 transition-colors"
          >
            <div class="flex items-center justify-between">
              <span class="font-medium group-hover:text-[var(--accent-foreground)]">{comp.name}</span>
              <.icon
                name={:chevron_right}
                class="h-4 w-4 text-[var(--muted-foreground)] group-hover:text-[var(--accent-foreground)] transition-colors"
              />
            </div>
          </.link>
        </div>
      </div>

      <%!-- Composite Components --%>
      <div class="space-y-4">
        <div class="flex items-center gap-3">
          <h2 class="text-xl font-semibold">Composite</h2>
          <.badge variant={:warning} size={:sm}>8 components</.badge>
        </div>
        <p class="text-sm text-[var(--muted-foreground)]">
          Parent + child functions composed via slots. Build complex layouts from simple pieces.
        </p>
        <div class="grid gap-3 sm:grid-cols-2 lg:grid-cols-3">
          <.link
            :for={comp <- composite_components()}
            navigate={comp.path}
            class="group rounded-lg border border-[var(--border)] p-4 hover:bg-[var(--accent)] hover:border-[var(--accent-foreground)]/20 transition-colors"
          >
            <div class="flex items-center justify-between">
              <span class="font-medium group-hover:text-[var(--accent-foreground)]">{comp.name}</span>
              <.icon
                name={:chevron_right}
                class="h-4 w-4 text-[var(--muted-foreground)] group-hover:text-[var(--accent-foreground)] transition-colors"
              />
            </div>
          </.link>
        </div>
      </div>

      <%!-- Interactive Components --%>
      <div class="space-y-4">
        <div class="flex items-center gap-3">
          <h2 class="text-xl font-semibold">Interactive</h2>
          <.badge variant={:default} size={:sm}>8 components</.badge>
        </div>
        <p class="text-sm text-[var(--muted-foreground)]">
          Include JS hooks for rich interactivity. State managed via data-state attributes.
        </p>
        <div class="grid gap-3 sm:grid-cols-2 lg:grid-cols-3">
          <.link
            :for={comp <- interactive_components()}
            navigate={comp.path}
            class="group rounded-lg border border-[var(--border)] p-4 hover:bg-[var(--accent)] hover:border-[var(--accent-foreground)]/20 transition-colors"
          >
            <div class="flex items-center justify-between">
              <span class="font-medium group-hover:text-[var(--accent-foreground)]">{comp.name}</span>
              <.icon
                name={:chevron_right}
                class="h-4 w-4 text-[var(--muted-foreground)] group-hover:text-[var(--accent-foreground)] transition-colors"
              />
            </div>
          </.link>
        </div>
      </div>
    </div>
    """
  end
end
