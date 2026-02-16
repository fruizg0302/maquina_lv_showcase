defmodule MaquinaLvShowcaseWeb.ComponentLive.TableLive do
  use MaquinaLvShowcaseWeb, :live_view

  def mount(_params, _session, socket) do
    invoices = [
      %{id: "INV001", status: "Paid", method: "Credit Card", amount: "$250.00"},
      %{id: "INV002", status: "Pending", method: "PayPal", amount: "$150.00"},
      %{id: "INV003", status: "Unpaid", method: "Bank Transfer", amount: "$350.00"},
      %{id: "INV004", status: "Paid", method: "Credit Card", amount: "$450.00"},
      %{id: "INV005", status: "Paid", method: "PayPal", amount: "$550.00"}
    ]

    {:ok, assign(socket, invoices: invoices)}
  end

  def render(assigns) do
    ~H"""
    <div class="max-w-4xl space-y-8">
      <.page_header
        title="Table"
        description="A responsive data table with header, body, footer, and caption support."
        tier="Composite"
      />

      <.demo_section title="Default" description="A table with invoices data.">
        <div class="w-full">
          <.table container={true}>
            <.table_caption>A list of your recent invoices.</.table_caption>
            <.table_header>
              <.table_row>
                <.table_head>Invoice</.table_head>
                <.table_head>Status</.table_head>
                <.table_head>Method</.table_head>
                <.table_head>Amount</.table_head>
              </.table_row>
            </.table_header>
            <.table_body>
              <.table_row :for={inv <- @invoices}>
                <.table_cell>{inv.id}</.table_cell>
                <.table_cell>{inv.status}</.table_cell>
                <.table_cell>{inv.method}</.table_cell>
                <.table_cell>{inv.amount}</.table_cell>
              </.table_row>
            </.table_body>
            <.table_footer>
              <.table_row>
                <.table_cell>Total</.table_cell>
                <.table_cell></.table_cell>
                <.table_cell></.table_cell>
                <.table_cell>$1,750.00</.table_cell>
              </.table_row>
            </.table_footer>
          </.table>
        </div>
        <:code>&lt;.table container=&#123;true&#125;&gt;
          &lt;.table_header&gt;
          &lt;.table_row&gt;
          &lt;.table_head&gt;Invoice&lt;/.table_head&gt;
          &lt;.table_head&gt;Status&lt;/.table_head&gt;
          &lt;.table_head&gt;Amount&lt;/.table_head&gt;
          &lt;/.table_row&gt;
          &lt;/.table_header&gt;
          &lt;.table_body&gt;
          &lt;.table_row :for=&#123;inv &lt;- @invoices&#125;&gt;
          &lt;.table_cell&gt;&#123;inv.id&#125;&lt;/.table_cell&gt;
          &lt;.table_cell&gt;&#123;inv.status&#125;&lt;/.table_cell&gt;
          &lt;.table_cell&gt;&#123;inv.amount&#125;&lt;/.table_cell&gt;
          &lt;/.table_row&gt;
          &lt;/.table_body&gt;
          &lt;/.table&gt;</:code>
      </.demo_section>

      <.api_table
        attrs={[
          %{name: "container", type: ":boolean", default: "false", values: "true, false"},
          %{name: "variant", type: ":any", default: "nil", values: "-"},
          %{name: "class", type: ":string", default: "nil", values: "-"}
        ]}
        title="table"
      />

      <.api_table
        attrs={[
          %{name: "sticky", type: ":boolean", default: "false", values: "true, false"}
        ]}
        title="table_header"
      />

      <.api_table
        attrs={[
          %{name: "selected", type: ":boolean", default: "false", values: "true, false"}
        ]}
        title="table_row"
      />
    </div>
    """
  end
end
