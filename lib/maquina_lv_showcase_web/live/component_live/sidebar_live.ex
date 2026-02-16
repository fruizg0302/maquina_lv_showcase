defmodule MaquinaLvShowcaseWeb.ComponentLive.SidebarLive do
  use MaquinaLvShowcaseWeb, :live_view

  def mount(_params, _session, socket), do: {:ok, socket}

  def render(assigns) do
    ~H"""
    <div class="max-w-4xl space-y-8">
      <.page_header
        title="Sidebar"
        description="A collapsible sidebar navigation component. This showcase app itself uses this component for its layout."
        tier="Interactive"
      />

      <.demo_section
        title="Usage"
        description="The sidebar is used as the main navigation for this showcase. See the left panel."
      >
        <div class="w-full">
          <.alert variant={:info} icon={:info}>
            <.alert_title text="Live Demo" />
            <.alert_description text="The sidebar on the left of this page is a live instance of the sidebar component. Try collapsing it with the trigger button or pressing 'b'." />
          </.alert>
        </div>
        <:code>&lt;.sidebar_provider&gt;
          &lt;.sidebar collapsible=&#123;:icon&#125;&gt;
          &lt;.sidebar_header&gt;
          &lt;span&gt;App Name&lt;/span&gt;
          &lt;/.sidebar_header&gt;
          &lt;.sidebar_content&gt;
          &lt;.sidebar_group title="Navigation"&gt;
          &lt;.sidebar_menu&gt;
          &lt;.sidebar_menu_item&gt;
          &lt;.sidebar_menu_button title="Dashboard" url="/dashboard" icon_name=&#123;:home&#125; active=&#123;true&#125; /&gt;
          &lt;/.sidebar_menu_item&gt;
          &lt;/.sidebar_menu&gt;
          &lt;/.sidebar_group&gt;
          &lt;/.sidebar_content&gt;
          &lt;.sidebar_footer&gt;
          &lt;span&gt;v1.0&lt;/span&gt;
          &lt;/.sidebar_footer&gt;
          &lt;/.sidebar&gt;
          &lt;.sidebar_inset&gt;
          &lt;main&gt;Content here&lt;/main&gt;
          &lt;/.sidebar_inset&gt;
          &lt;/.sidebar_provider&gt;</:code>
      </.demo_section>

      <.api_table
        attrs={[
          %{name: "default_open", type: ":boolean", default: "true", values: "true, false"},
          %{name: "variant", type: ":atom", default: "nil", values: ":inset, :floating"},
          %{name: "cookie_name", type: ":string", default: "\"sidebar_state\"", values: "-"},
          %{name: "keyboard_shortcut", type: ":string", default: "\"b\"", values: "-"}
        ]}
        title="sidebar_provider"
      />

      <.api_table
        attrs={[
          %{
            name: "collapsible",
            type: ":atom",
            default: ":offcanvas",
            values: ":offcanvas, :icon, :none"
          },
          %{name: "variant", type: ":atom", default: "nil", values: ":inset, :floating"},
          %{name: "side", type: ":atom", default: ":left", values: ":left, :right"}
        ]}
        title="sidebar"
      />

      <.api_table
        attrs={[
          %{name: "title", type: ":string", default: "-", values: "required"},
          %{name: "url", type: ":string", default: "\"#\"", values: "-"},
          %{name: "icon_name", type: ":atom", default: "nil", values: "any icon name"},
          %{name: "size", type: ":atom", default: ":default", values: ":default, :sm, :lg"},
          %{name: "active", type: ":boolean", default: "false", values: "true, false"}
        ]}
        title="sidebar_menu_button"
      />
    </div>
    """
  end
end
