defmodule MaquinaLvShowcaseWeb.ComponentLive.BadgeLive do
  use MaquinaLvShowcaseWeb, :live_view

  def mount(_params, _session, socket), do: {:ok, socket}

  def render(assigns) do
    ~H"""
    <div class="max-w-4xl space-y-8">
      <.page_header
        title="Badge"
        description="Displays a badge or a component that looks like a badge. Used for status indicators, labels, and counts."
        tier="Simple"
      />

      <.demo_section title="Default">
        <.badge>Badge</.badge>
        <:code>&lt;.badge&gt;Badge&lt;/.badge&gt;</:code>
      </.demo_section>

      <.demo_section title="Variants" description="All available badge color variants.">
        <.badge variant={:default}>Default</.badge>
        <.badge variant={:secondary}>Secondary</.badge>
        <.badge variant={:destructive}>Destructive</.badge>
        <.badge variant={:outline}>Outline</.badge>
        <.badge variant={:success}>Success</.badge>
        <.badge variant={:warning}>Warning</.badge>
        <:code>&lt;.badge variant={:default}&gt;Default&lt;/.badge&gt;
&lt;.badge variant={:secondary}&gt;Secondary&lt;/.badge&gt;
&lt;.badge variant={:destructive}&gt;Destructive&lt;/.badge&gt;
&lt;.badge variant={:outline}&gt;Outline&lt;/.badge&gt;
&lt;.badge variant={:success}&gt;Success&lt;/.badge&gt;
&lt;.badge variant={:warning}&gt;Warning&lt;/.badge&gt;</:code>
      </.demo_section>

      <.demo_section title="Sizes" description="Badges come in three sizes.">
        <.badge size={:sm}>Small</.badge>
        <.badge size={:md}>Medium</.badge>
        <.badge size={:lg}>Large</.badge>
        <:code>&lt;.badge size={:sm}&gt;Small&lt;/.badge&gt;
&lt;.badge size={:md}&gt;Medium&lt;/.badge&gt;
&lt;.badge size={:lg}&gt;Large&lt;/.badge&gt;</:code>
      </.demo_section>

      <.api_table attrs={[
        %{name: "variant", type: ":atom", default: ":default", values: ":default, :secondary, :destructive, :outline, :success, :warning"},
        %{name: "size", type: ":atom", default: ":md", values: ":sm, :md, :lg"},
        %{name: "class", type: ":string", default: "nil", values: "-"},
        %{name: "rest", type: ":global", default: "-", values: "-"}
      ]} />
    </div>
    """
  end
end
