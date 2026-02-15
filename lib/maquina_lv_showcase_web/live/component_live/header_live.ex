defmodule MaquinaLvShowcaseWeb.ComponentLive.HeaderLive do
  use MaquinaLvShowcaseWeb, :live_view

  def mount(_params, _session, socket), do: {:ok, socket}

  def render(assigns) do
    ~H"""
    <div class="max-w-4xl space-y-8">
      <.page_header title="Header" description="A page or section header component." tier="Simple" />

      <.demo_section title="Default">
        <div class="w-full">
          <.header>Page Header</.header>
        </div>
        <:code>&lt;.header&gt;Page Header&lt;/.header&gt;</:code>
      </.demo_section>

      <.api_table attrs={[
        %{name: "class", type: ":string", default: "nil", values: "-"},
        %{name: "rest", type: ":global", default: "-", values: "-"}
      ]} />
    </div>
    """
  end
end
