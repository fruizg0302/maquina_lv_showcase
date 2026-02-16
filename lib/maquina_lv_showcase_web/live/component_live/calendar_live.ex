defmodule MaquinaLvShowcaseWeb.ComponentLive.CalendarLive do
  use MaquinaLvShowcaseWeb, :live_view

  def mount(_params, _session, socket) do
    today = Date.utc_today()
    {:ok, assign(socket, selected: today, month: today.month, year: today.year)}
  end

  def render(assigns) do
    ~H"""
    <div class="max-w-4xl space-y-8">
      <.page_header
        title="Calendar"
        description="A date picker calendar component with single and range selection modes."
        tier="Interactive"
      />

      <.demo_section title="Single Selection" description="Click a date to select it.">
        <.calendar
          selected={@selected}
          month={@month}
          year={@year}
          mode={:single}
          input_name="demo_date"
        />
        <:code>
          &lt;.calendar selected=&#123;@selected&#125; month=&#123;@month&#125; year=&#123;@year&#125; mode=&#123;:single&#125; input_name="date" /&gt;
        </:code>
      </.demo_section>

      <.api_table attrs={[
        %{name: "selected", type: "Date", default: "nil", values: "-"},
        %{name: "selected_end", type: "Date", default: "nil", values: "for range mode"},
        %{name: "month", type: ":integer", default: "current", values: "1-12"},
        %{name: "year", type: ":integer", default: "current", values: "-"},
        %{name: "mode", type: ":atom", default: ":single", values: ":single, :range"},
        %{name: "min_date", type: "Date", default: "nil", values: "-"},
        %{name: "max_date", type: "Date", default: "nil", values: "-"},
        %{name: "disabled_dates", type: ":list", default: "[]", values: "list of Dates"},
        %{name: "show_outside_days", type: ":boolean", default: "true", values: "true, false"},
        %{name: "week_starts_on", type: ":atom", default: ":sunday", values: ":sunday, :monday"},
        %{name: "input_name", type: ":string", default: "nil", values: "-"}
      ]} />
    </div>
    """
  end
end
