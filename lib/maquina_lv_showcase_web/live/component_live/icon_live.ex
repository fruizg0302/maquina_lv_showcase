defmodule MaquinaLvShowcaseWeb.ComponentLive.IconLive do
  use MaquinaLvShowcaseWeb, :live_view

  @icons [
    :home,
    :users,
    :settings,
    :mail,
    :search,
    :calendar,
    :clock,
    :check,
    :trash,
    :pencil,
    :download,
    :upload,
    :info,
    :chevron_right,
    :chevron_left,
    :arrow_left,
    :arrow_right,
    :trend_up,
    :trend_down,
    :credit_card,
    :dollar,
    :activity,
    :user,
    :log_out,
    :folder,
    :inbox,
    :grid,
    :list,
    :bold,
    :italic,
    :underline,
    :align_left,
    :align_center,
    :align_right,
    :layout_dashboard,
    :more_horizontal,
    :ellipsis,
    :piggy_bank,
    :line_chart,
    :money,
    :left_panel,
    :check_circle,
    :circle_alert,
    :triangle_alert,
    :slash
  ]

  def mount(_params, _session, socket) do
    {:ok, assign(socket, icons: @icons)}
  end

  def render(assigns) do
    ~H"""
    <div class="max-w-4xl space-y-8">
      <.page_header
        title="Icon"
        description="Inline SVG icon component with 40+ built-in icons. Supports custom icon providers."
        tier="Simple"
      />

      <.demo_section title="All Icons" description="Grid of all built-in icons.">
        <div class="grid grid-cols-6 sm:grid-cols-8 md:grid-cols-10 gap-4 w-full">
          <div :for={icon <- @icons} class="flex flex-col items-center gap-1">
            <.icon name={icon} />
            <span class="text-[10px] text-[var(--muted-foreground)] text-center truncate w-full">
              {icon}
            </span>
          </div>
        </div>
        <:code>&lt;.icon name=&#123;:home&#125; /&gt;
          &lt;.icon name=&#123;:users&#125; /&gt;
          &lt;.icon name=&#123;:settings&#125; /&gt;</:code>
      </.demo_section>

      <.api_table attrs={[
        %{name: "name", type: ":atom", default: "-", values: "required - see grid above"},
        %{name: "class", type: ":string", default: "nil", values: "-"},
        %{name: "stroke_width", type: ":any", default: "nil", values: "-"}
      ]} />
    </div>
    """
  end
end
