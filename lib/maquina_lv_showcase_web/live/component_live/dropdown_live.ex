defmodule MaquinaLvShowcaseWeb.ComponentLive.DropdownLive do
  use MaquinaLvShowcaseWeb, :live_view

  def mount(_params, _session, socket), do: {:ok, socket}

  def render(assigns) do
    ~H"""
    <div class="max-w-4xl space-y-8">
      <.page_header
        title="Dropdown"
        description="A simple dropdown container, typically used within sidebar or menu button contexts."
        tier="Simple"
      />

      <.demo_section title="Default" description="Basic dropdown content wrapper.">
        <.dropdown>
          <p class="p-2">Dropdown content goes here</p>
        </.dropdown>
        <:code>&lt;.dropdown&gt;
          &lt;p&gt;Dropdown content goes here&lt;/p&gt;
          &lt;/.dropdown&gt;</:code>
      </.demo_section>

      <.api_table attrs={[
        %{name: "class", type: ":string", default: "nil", values: "-"},
        %{name: "rest", type: ":global", default: "-", values: "-"}
      ]} />
    </div>
    """
  end
end
