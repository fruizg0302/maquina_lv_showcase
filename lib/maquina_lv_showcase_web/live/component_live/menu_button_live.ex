defmodule MaquinaLvShowcaseWeb.ComponentLive.MenuButtonLive do
  use MaquinaLvShowcaseWeb, :live_view

  def mount(_params, _session, socket), do: {:ok, socket}

  def render(assigns) do
    ~H"""
    <div class="max-w-4xl space-y-8">
      <.page_header
        title="MenuButton"
        description="A button that reveals a submenu. Used within sidebars and navigation."
        tier="Interactive"
      />

      <.demo_section title="Default" description="A menu button with title and icon.">
        <div class="w-64">
          <.menu_button title="Settings" icon="settings" />
        </div>
        <:code>&lt;.menu_button title="Settings" icon="settings" /&gt;</:code>
      </.demo_section>

      <.demo_section title="With Subtitle" description="Menu button with secondary text.">
        <div class="w-64">
          <.menu_button title="John Doe" subtitle="john@example.com" icon="user" />
        </div>
        <:code>&lt;.menu_button title="John Doe" subtitle="john@example.com" icon="user" /&gt;</:code>
      </.demo_section>

      <.demo_section title="With Submenu" description="Expandable menu button with child items.">
        <div class="w-64">
          <.menu_button title="Projects" icon="folder" submenu={true}>
            <a href="#" class="block px-4 py-2 text-sm hover:bg-[var(--accent)]">Project Alpha</a>
            <a href="#" class="block px-4 py-2 text-sm hover:bg-[var(--accent)]">Project Beta</a>
          </.menu_button>
        </div>
        <:code>&lt;.menu_button title="Projects" icon="folder" submenu=&#123;true&#125;&gt;
          &lt;a href="#"&gt;Project Alpha&lt;/a&gt;
          &lt;a href="#"&gt;Project Beta&lt;/a&gt;
          &lt;/.menu_button&gt;</:code>
      </.demo_section>

      <.api_table attrs={[
        %{name: "title", type: ":string", default: "-", values: "required"},
        %{name: "subtitle", type: ":string", default: "nil", values: "-"},
        %{name: "icon", type: ":string", default: "nil", values: "any icon name"},
        %{name: "text_icon", type: ":string", default: "nil", values: "-"},
        %{name: "submenu", type: ":boolean", default: "false", values: "true, false"},
        %{name: "class", type: ":string", default: "nil", values: "-"}
      ]} />
    </div>
    """
  end
end
