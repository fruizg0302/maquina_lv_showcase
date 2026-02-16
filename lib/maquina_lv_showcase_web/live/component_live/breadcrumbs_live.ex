defmodule MaquinaLvShowcaseWeb.ComponentLive.BreadcrumbsLive do
  use MaquinaLvShowcaseWeb, :live_view

  def mount(_params, _session, socket), do: {:ok, socket}

  def render(assigns) do
    ~H"""
    <div class="max-w-4xl space-y-8">
      <.page_header
        title="Breadcrumbs"
        description="A navigation breadcrumb trail showing the current page's hierarchy."
        tier="Composite"
      />

      <.demo_section title="Default">
        <.breadcrumbs>
          <.breadcrumbs_list>
            <.breadcrumbs_item>
              <.breadcrumbs_link href="#">Home</.breadcrumbs_link>
            </.breadcrumbs_item>
            <.breadcrumbs_item>
              <.breadcrumbs_separator />
            </.breadcrumbs_item>
            <.breadcrumbs_item>
              <.breadcrumbs_link href="#">Components</.breadcrumbs_link>
            </.breadcrumbs_item>
            <.breadcrumbs_item>
              <.breadcrumbs_separator />
            </.breadcrumbs_item>
            <.breadcrumbs_item>
              <.breadcrumbs_page>Breadcrumbs</.breadcrumbs_page>
            </.breadcrumbs_item>
          </.breadcrumbs_list>
        </.breadcrumbs>
        <:code>&lt;.breadcrumbs&gt;
          &lt;.breadcrumbs_list&gt;
          &lt;.breadcrumbs_item&gt;
          &lt;.breadcrumbs_link href="#"&gt;Home&lt;/.breadcrumbs_link&gt;
          &lt;/.breadcrumbs_item&gt;
          &lt;.breadcrumbs_item&gt;&lt;.breadcrumbs_separator /&gt;&lt;/.breadcrumbs_item&gt;
          &lt;.breadcrumbs_item&gt;
          &lt;.breadcrumbs_page&gt;Current&lt;/.breadcrumbs_page&gt;
          &lt;/.breadcrumbs_item&gt;
          &lt;/.breadcrumbs_list&gt;
          &lt;/.breadcrumbs&gt;</:code>
      </.demo_section>

      <.demo_section title="With Ellipsis" description="Long trails can use an ellipsis.">
        <.breadcrumbs>
          <.breadcrumbs_list>
            <.breadcrumbs_item>
              <.breadcrumbs_link href="#">Home</.breadcrumbs_link>
            </.breadcrumbs_item>
            <.breadcrumbs_item><.breadcrumbs_separator /></.breadcrumbs_item>
            <.breadcrumbs_item><.breadcrumbs_ellipsis /></.breadcrumbs_item>
            <.breadcrumbs_item><.breadcrumbs_separator /></.breadcrumbs_item>
            <.breadcrumbs_item>
              <.breadcrumbs_page>Current Page</.breadcrumbs_page>
            </.breadcrumbs_item>
          </.breadcrumbs_list>
        </.breadcrumbs>
        <:code>&lt;.breadcrumbs_ellipsis /&gt;</:code>
      </.demo_section>

      <.api_table attrs={[
        %{name: "responsive", type: ":boolean", default: "false", values: "true, false"},
        %{name: "class", type: ":string", default: "nil", values: "-"},
        %{name: "rest", type: ":global", default: "-", values: "-"}
      ]} />
    </div>
    """
  end
end
