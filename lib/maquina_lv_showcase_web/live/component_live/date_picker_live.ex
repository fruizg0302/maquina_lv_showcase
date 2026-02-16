defmodule MaquinaLvShowcaseWeb.ComponentLive.DatePickerLive do
  use MaquinaLvShowcaseWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, selected: Date.utc_today())}
  end

  def render(assigns) do
    ~H"""
    <div class="max-w-4xl space-y-8">
      <.page_header
        title="DatePicker"
        description="A date input with calendar popup for selecting dates."
        tier="Interactive"
      />

      <.demo_section title="Single Date" description="Click the input to open the calendar.">
        <.date_picker selected={@selected} input_name="event_date" placeholder="Pick a date" />
        <:code>
          &lt;.date_picker selected=&#123;@selected&#125; input_name="event_date" placeholder="Pick a date" /&gt;
        </:code>
      </.demo_section>

      <.demo_section title="Range Selection" description="Select a date range.">
        <.date_picker
          mode={:range}
          input_name="start_date"
          input_name_end="end_date"
          placeholder="Pick a date range"
        />
        <:code>
          &lt;.date_picker mode=&#123;:range&#125; input_name="start_date" input_name_end="end_date" placeholder="Pick a date range" /&gt;
        </:code>
      </.demo_section>

      <.api_table attrs={[
        %{name: "selected", type: "Date", default: "nil", values: "-"},
        %{name: "selected_end", type: "Date", default: "nil", values: "for range mode"},
        %{name: "mode", type: ":atom", default: ":single", values: ":single, :range"},
        %{name: "min_date", type: "Date", default: "nil", values: "-"},
        %{name: "max_date", type: "Date", default: "nil", values: "-"},
        %{name: "placeholder", type: ":string", default: "nil", values: "-"},
        %{name: "input_name", type: ":string", default: "nil", values: "-"},
        %{name: "disabled", type: ":boolean", default: "false", values: "true, false"},
        %{name: "required", type: ":boolean", default: "false", values: "true, false"}
      ]} />
    </div>
    """
  end
end
