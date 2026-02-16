defmodule MaquinaLvShowcaseWeb.ComponentLive.StatsLive do
  use MaquinaLvShowcaseWeb, :live_view

  def mount(_params, _session, socket) do
    cards = [
      %{
        title: "Total Revenue",
        value: "$45,231.89",
        icon: :dollar,
        subtitle: "+20.1% from last month"
      },
      %{
        title: "Subscriptions",
        value: "+2350",
        icon: :users,
        subtitle: "+180.1% from last month"
      },
      %{title: "Sales", value: "+12,234", icon: :credit_card, subtitle: "+19% from last month"},
      %{title: "Active Now", value: "+573", icon: :activity, subtitle: "+201 since last hour"}
    ]

    {:ok, assign(socket, cards: cards)}
  end

  def render(assigns) do
    ~H"""
    <div class="max-w-4xl space-y-8">
      <.page_header
        title="Stats"
        description="Statistic display cards, individually or in a responsive grid."
        tier="Composite"
      />

      <.demo_section title="Stats Grid" description="A 4-column responsive grid of stat cards.">
        <div class="w-full">
          <.stats_grid cards={@cards} columns={4} />
        </div>
        <:code>&lt;.stats_grid cards=&#123;[
          %&#123;title: "Revenue", value: "$45,231", icon: :dollar, subtitle: "+20.1%"&#125;,
          %&#123;title: "Users", value: "+2350", icon: :users, subtitle: "+180.1%"&#125;
          ]&#125; columns=&#123;4&#125; /&gt;</:code>
      </.demo_section>

      <.demo_section title="Single Card" description="An individual stats card.">
        <.stats_card
          title="Total Revenue"
          value="$45,231.89"
          icon={:dollar}
          subtitle="+20.1% from last month"
        />
        <:code>
          &lt;.stats_card title="Total Revenue" value="$45,231.89" icon=&#123;:dollar&#125; subtitle="+20.1% from last month" /&gt;
        </:code>
      </.demo_section>

      <.api_table
        attrs={[
          %{name: "title", type: ":string", default: "-", values: "required"},
          %{name: "value", type: ":string", default: "-", values: "required"},
          %{name: "icon", type: ":atom", default: "nil", values: "any icon name"},
          %{name: "subtitle", type: ":string", default: "nil", values: "-"}
        ]}
        title="stats_card"
      />

      <.api_table
        attrs={[
          %{name: "cards", type: ":list", default: "-", values: "required, list of maps"},
          %{name: "columns", type: ":integer", default: "3", values: "1-6"}
        ]}
        title="stats_grid"
      />
    </div>
    """
  end
end
