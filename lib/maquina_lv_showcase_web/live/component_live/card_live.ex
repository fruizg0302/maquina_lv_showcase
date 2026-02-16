defmodule MaquinaLvShowcaseWeb.ComponentLive.CardLive do
  use MaquinaLvShowcaseWeb, :live_view

  def mount(_params, _session, socket), do: {:ok, socket}

  def render(assigns) do
    ~H"""
    <div class="max-w-4xl space-y-8">
      <.page_header
        title="Card"
        description="Grouped content container with header, body, and footer sections."
        tier="Composite"
      />

      <.demo_section title="Default" description="A card with all standard sections.">
        <.card class="w-full max-w-sm">
          <.card_header>
            <.card_title text="Notifications" />
            <.card_description text="You have 3 unread messages." />
          </.card_header>
          <.card_content>
            <p>Card body content goes here.</p>
          </.card_content>
          <.card_footer>
            <button class="px-4 py-2 rounded-md bg-[var(--primary)] text-[var(--primary-foreground)] text-sm">
              Mark all as read
            </button>
          </.card_footer>
        </.card>
        <:code>&lt;.card&gt;
          &lt;.card_header&gt;
          &lt;.card_title text="Notifications" /&gt;
          &lt;.card_description text="You have 3 unread messages." /&gt;
          &lt;/.card_header&gt;
          &lt;.card_content&gt;
          &lt;p&gt;Card body content goes here.&lt;/p&gt;
          &lt;/.card_content&gt;
          &lt;.card_footer&gt;
          &lt;button&gt;Mark all as read&lt;/button&gt;
          &lt;/.card_footer&gt;
          &lt;/.card&gt;</:code>
      </.demo_section>

      <.demo_section
        title="Row Header Layout"
        description="Header with row layout for side-by-side title and action."
      >
        <.card class="w-full max-w-sm">
          <.card_header layout={:row}>
            <div>
              <.card_title text="Revenue" />
              <.card_description text="Monthly overview" />
            </div>
            <.card_action>
              <.badge variant={:success}>+12%</.badge>
            </.card_action>
          </.card_header>
          <.card_content>
            <p class="text-3xl font-bold">$45,231</p>
          </.card_content>
        </.card>
        <:code>&lt;.card_header layout=&#123;:row&#125;&gt;
          &lt;div&gt;
          &lt;.card_title text="Revenue" /&gt;
          &lt;.card_description text="Monthly overview" /&gt;
          &lt;/div&gt;
          &lt;.card_action&gt;
          &lt;.badge variant=&#123;:success&#125;&gt;+12%&lt;/.badge&gt;
          &lt;/.card_action&gt;
          &lt;/.card_header&gt;</:code>
      </.demo_section>

      <.api_table
        attrs={[
          %{name: "class", type: ":string", default: "nil", values: "-"},
          %{name: "rest", type: ":global", default: "-", values: "-"}
        ]}
        title="card"
      />

      <.api_table
        attrs={[
          %{name: "layout", type: ":atom", default: ":column", values: ":column, :row"},
          %{name: "class", type: ":string", default: "nil", values: "-"}
        ]}
        title="card_header"
      />

      <.api_table
        attrs={[
          %{name: "text", type: ":string", default: "nil", values: "-"},
          %{name: "size", type: ":atom", default: ":default", values: ":default, :sm"}
        ]}
        title="card_title"
      />
    </div>
    """
  end
end
