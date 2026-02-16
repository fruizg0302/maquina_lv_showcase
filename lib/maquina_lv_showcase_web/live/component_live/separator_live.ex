defmodule MaquinaLvShowcaseWeb.ComponentLive.SeparatorLive do
  use MaquinaLvShowcaseWeb, :live_view

  def mount(_params, _session, socket), do: {:ok, socket}

  def render(assigns) do
    ~H"""
    <div class="max-w-4xl space-y-8">
      <.page_header
        title="Separator"
        description="Visually or semantically separates content."
        tier="Simple"
      />

      <.demo_section title="Horizontal" description="Default horizontal separator.">
        <div class="w-full space-y-4">
          <p>Content above</p>
          <.separator />
          <p>Content below</p>
        </div>
        <:code>&lt;.separator /&gt;</:code>
      </.demo_section>

      <.demo_section title="Vertical" description="Vertical separator between inline elements.">
        <div class="flex items-center h-8 gap-4">
          <span>Left</span>
          <.separator orientation={:vertical} class="h-4" />
          <span>Right</span>
        </div>
        <:code>&lt;.separator orientation=&#123;:vertical&#125; class="h-4" /&gt;</:code>
      </.demo_section>

      <.api_table attrs={[
        %{
          name: "orientation",
          type: ":atom",
          default: ":horizontal",
          values: ":horizontal, :vertical"
        },
        %{name: "class", type: ":string", default: "nil", values: "-"},
        %{name: "rest", type: ":global", default: "-", values: "-"}
      ]} />
    </div>
    """
  end
end
