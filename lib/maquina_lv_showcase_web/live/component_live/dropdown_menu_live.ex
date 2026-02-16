defmodule MaquinaLvShowcaseWeb.ComponentLive.DropdownMenuLive do
  use MaquinaLvShowcaseWeb, :live_view

  def mount(_params, _session, socket), do: {:ok, socket}

  def render(assigns) do
    ~H"""
    <div class="max-w-4xl space-y-8">
      <.page_header
        title="DropdownMenu"
        description="A menu of actions triggered by a button. Supports labels, separators, groups, and keyboard shortcuts."
        tier="Interactive"
      />

      <.demo_section title="Default" description="A basic dropdown menu with items.">
        <.dropdown_menu>
          <.dropdown_menu_trigger>Open Menu</.dropdown_menu_trigger>
          <.dropdown_menu_content>
            <.dropdown_menu_label text="My Account" />
            <.dropdown_menu_separator />
            <.dropdown_menu_item href="#">Profile</.dropdown_menu_item>
            <.dropdown_menu_item href="#">Settings</.dropdown_menu_item>
            <.dropdown_menu_item href="#">Billing</.dropdown_menu_item>
            <.dropdown_menu_separator />
            <.dropdown_menu_item href="#" variant={:destructive}>Log out</.dropdown_menu_item>
          </.dropdown_menu_content>
        </.dropdown_menu>
        <:code>&lt;.dropdown_menu&gt;
          &lt;.dropdown_menu_trigger&gt;Open Menu&lt;/.dropdown_menu_trigger&gt;
          &lt;.dropdown_menu_content&gt;
          &lt;.dropdown_menu_label text="My Account" /&gt;
          &lt;.dropdown_menu_separator /&gt;
          &lt;.dropdown_menu_item href="#"&gt;Profile&lt;/.dropdown_menu_item&gt;
          &lt;.dropdown_menu_item href="#"&gt;Settings&lt;/.dropdown_menu_item&gt;
          &lt;.dropdown_menu_separator /&gt;
          &lt;.dropdown_menu_item href="#" variant=&#123;:destructive&#125;&gt;Log out&lt;/.dropdown_menu_item&gt;
          &lt;/.dropdown_menu_content&gt;
          &lt;/.dropdown_menu&gt;</:code>
      </.demo_section>

      <.demo_section title="With Shortcuts" description="Menu items with keyboard shortcut hints.">
        <.dropdown_menu>
          <.dropdown_menu_trigger>Actions</.dropdown_menu_trigger>
          <.dropdown_menu_content>
            <.dropdown_menu_item href="#">
              New File <.dropdown_menu_shortcut text="⌘N" />
            </.dropdown_menu_item>
            <.dropdown_menu_item href="#">
              Open <.dropdown_menu_shortcut text="⌘O" />
            </.dropdown_menu_item>
            <.dropdown_menu_separator />
            <.dropdown_menu_item href="#">
              Save <.dropdown_menu_shortcut text="⌘S" />
            </.dropdown_menu_item>
          </.dropdown_menu_content>
        </.dropdown_menu>
        <:code>&lt;.dropdown_menu_item href="#"&gt;
          New File
          &lt;.dropdown_menu_shortcut text="⌘N" /&gt;
          &lt;/.dropdown_menu_item&gt;</:code>
      </.demo_section>

      <.api_table
        attrs={[
          %{name: "auto_close", type: ":boolean", default: "false", values: "true, false"},
          %{name: "class", type: ":string", default: "nil", values: "-"}
        ]}
        title="dropdown_menu"
      />

      <.api_table
        attrs={[
          %{name: "align", type: ":atom", default: ":start", values: ":start, :center, :end"},
          %{name: "side", type: ":atom", default: ":bottom", values: ":bottom, :top, :left, :right"},
          %{name: "width", type: ":atom", default: ":default", values: ":default, :sm, :md, :lg"}
        ]}
        title="dropdown_menu_content"
      />

      <.api_table
        attrs={[
          %{name: "href", type: ":string", default: "nil", values: "-"},
          %{name: "variant", type: ":atom", default: ":default", values: ":default, :destructive"},
          %{name: "disabled", type: ":boolean", default: "false", values: "true, false"}
        ]}
        title="dropdown_menu_item"
      />
    </div>
    """
  end
end
