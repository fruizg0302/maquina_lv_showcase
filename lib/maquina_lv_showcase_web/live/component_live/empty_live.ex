defmodule MaquinaLvShowcaseWeb.ComponentLive.EmptyLive do
  use MaquinaLvShowcaseWeb, :live_view

  def mount(_params, _session, socket), do: {:ok, socket}

  def render(assigns) do
    ~H"""
    <div class="max-w-4xl space-y-8">
      <.page_header
        title="Empty"
        description="Empty state placeholder for when there's no content to display."
        tier="Composite"
      />

      <.demo_section
        title="Default"
        description="Basic empty state with icon, title, and description."
      >
        <div class="w-full">
          <.empty>
            <.empty_header>
              <.empty_media icon={:inbox} />
              <.empty_title text="No items found" />
              <.empty_description text="Get started by creating your first item." />
            </.empty_header>
            <.empty_content>
              <button class="px-4 py-2 rounded-md bg-[var(--primary)] text-[var(--primary-foreground)] text-sm">
                Create Item
              </button>
            </.empty_content>
          </.empty>
        </div>
        <:code>&lt;.empty&gt;
          &lt;.empty_header&gt;
          &lt;.empty_media icon=&#123;:inbox&#125; /&gt;
          &lt;.empty_title text="No items found" /&gt;
          &lt;.empty_description text="Get started by creating your first item." /&gt;
          &lt;/.empty_header&gt;
          &lt;.empty_content&gt;
          &lt;button&gt;Create Item&lt;/button&gt;
          &lt;/.empty_content&gt;
          &lt;/.empty&gt;</:code>
      </.demo_section>

      <.demo_section
        title="Search Empty State"
        description="Convenience component for search results."
      >
        <div class="w-full">
          <.empty_search_state query="foobar" reset_path="#" />
        </div>
        <:code>&lt;.empty_search_state query="foobar" reset_path="#" /&gt;</:code>
      </.demo_section>

      <.demo_section title="List Empty State" description="Convenience component for empty lists.">
        <div class="w-full">
          <.empty_list_state resource_name="projects" new_path="#" icon={:folder} />
        </div>
        <:code>
          &lt;.empty_list_state resource_name="projects" new_path="#" icon=&#123;:folder&#125; /&gt;
        </:code>
      </.demo_section>

      <.api_table attrs={[
        %{name: "variant", type: ":atom", default: ":default", values: ":default, :outline"},
        %{name: "size", type: ":atom", default: ":default", values: ":default, :compact"},
        %{name: "class", type: ":string", default: "nil", values: "-"}
      ]} />
    </div>
    """
  end
end
