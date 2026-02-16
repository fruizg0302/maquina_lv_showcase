defmodule MaquinaLvShowcaseWeb.ComponentLive.PaginationLive do
  use MaquinaLvShowcaseWeb, :live_view

  def mount(_params, _session, socket), do: {:ok, socket}

  def render(assigns) do
    ~H"""
    <div class="max-w-4xl space-y-8">
      <.page_header
        title="Pagination"
        description="Page navigation controls. Includes a convenience component for standard pagination."
        tier="Composite"
      />

      <.demo_section title="Full Pagination" description="The convenience pagination_nav component.">
        <div class="w-full">
          <.pagination_nav
            current_page={3}
            total_pages={10}
            path_fn={&"/components/pagination?page=#{&1}"}
          />
        </div>
        <:code>&lt;.pagination_nav
          current_page=&#123;3&#125;
          total_pages=&#123;10&#125;
          path_fn=&#123;&amp;"/page?page=#&#123;&amp;1&#125;"&#125;
          /&gt;</:code>
      </.demo_section>

      <.demo_section title="Simple Pagination" description="Previous/Next only.">
        <div class="w-full">
          <.pagination_simple
            current_page={5}
            total_pages={20}
            path_fn={&"/components/pagination?page=#{&1}"}
          />
        </div>
        <:code>
          &lt;.pagination_simple current_page=&#123;5&#125; total_pages=&#123;20&#125; path_fn=&#123;&amp;"/page?page=#&#123;&amp;1&#125;"&#125; /&gt;
        </:code>
      </.demo_section>

      <.api_table
        attrs={[
          %{name: "current_page", type: ":integer", default: "-", values: "required"},
          %{name: "total_pages", type: ":integer", default: "-", values: "required"},
          %{name: "path_fn", type: ":fun", default: "-", values: "required, fn(page) -> path"},
          %{name: "show_labels", type: ":boolean", default: "true", values: "true, false"},
          %{name: "class", type: ":string", default: "nil", values: "-"}
        ]}
        title="pagination_nav"
      />
    </div>
    """
  end
end
