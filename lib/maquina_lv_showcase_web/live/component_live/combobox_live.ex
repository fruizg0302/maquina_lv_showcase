defmodule MaquinaLvShowcaseWeb.ComponentLive.ComboboxLive do
  use MaquinaLvShowcaseWeb, :live_view

  @frameworks [
    %{value: "phoenix", label: "Phoenix"},
    %{value: "rails", label: "Ruby on Rails"},
    %{value: "django", label: "Django"},
    %{value: "laravel", label: "Laravel"},
    %{value: "nextjs", label: "Next.js"},
    %{value: "nuxt", label: "Nuxt"},
    %{value: "sveltekit", label: "SvelteKit"}
  ]

  def mount(_params, _session, socket) do
    {:ok, assign(socket, frameworks: @frameworks)}
  end

  def render(assigns) do
    ~H"""
    <div class="max-w-4xl space-y-8">
      <.page_header
        title="Combobox"
        description="A searchable select input with filtering and keyboard navigation."
        tier="Interactive"
      />

      <.demo_section title="Simple Combobox" description="Data-driven convenience component.">
        <.combobox_simple
          options={@frameworks}
          placeholder="Select framework..."
          search_placeholder="Search frameworks..."
          name="framework"
        />
        <:code>
          &lt;.combobox_simple
          options=&#123;[
            %&#123;value: "phoenix", label: "Phoenix"&#125;,
            %&#123;value: "rails", label: "Ruby on Rails"&#125;,
            %&#123;value: "django", label: "Django"&#125;
          ]&#125; placeholder="Select framework..."
          name="framework"
          /&gt;
        </:code>
      </.demo_section>

      <.demo_section
        title="Composable Combobox"
        description="Full control with individual sub-components."
      >
        <.combobox name="language">
          <.combobox_trigger for_id="lang-popover" placeholder="Select language..." />
          <.combobox_content id="lang-popover">
            <.combobox_input placeholder="Search languages..." />
            <.combobox_list>
              <.combobox_option value="elixir">Elixir</.combobox_option>
              <.combobox_option value="ruby">Ruby</.combobox_option>
              <.combobox_option value="python">Python</.combobox_option>
              <.combobox_option value="typescript">TypeScript</.combobox_option>
            </.combobox_list>
            <.combobox_empty />
          </.combobox_content>
        </.combobox>
        <:code>&lt;.combobox name="language"&gt;
          &lt;.combobox_trigger for_id="popover" placeholder="Select..." /&gt;
          &lt;.combobox_content id="popover"&gt;
          &lt;.combobox_input placeholder="Search..." /&gt;
          &lt;.combobox_list&gt;
          &lt;.combobox_option value="elixir"&gt;Elixir&lt;/.combobox_option&gt;
          &lt;.combobox_option value="ruby"&gt;Ruby&lt;/.combobox_option&gt;
          &lt;/.combobox_list&gt;
          &lt;.combobox_empty /&gt;
          &lt;/.combobox_content&gt;
          &lt;/.combobox&gt;</:code>
      </.demo_section>

      <.api_table
        attrs={[
          %{
            name: "options",
            type: ":list",
            default: "-",
            values: "required, list of %{value, label}"
          },
          %{name: "placeholder", type: ":string", default: "\"Select...\"", values: "-"},
          %{name: "search_placeholder", type: ":string", default: "\"Search...\"", values: "-"},
          %{name: "empty_text", type: ":string", default: "\"No results found.\"", values: "-"},
          %{name: "value", type: ":string", default: "nil", values: "-"},
          %{name: "name", type: ":string", default: "nil", values: "-"}
        ]}
        title="combobox_simple"
      />
    </div>
    """
  end
end
