defmodule MaquinaLvShowcaseWeb.ComponentLive.ToggleGroupLive do
  use MaquinaLvShowcaseWeb, :live_view

  def mount(_params, _session, socket), do: {:ok, socket}

  def render(assigns) do
    ~H"""
    <div class="max-w-4xl space-y-8">
      <.page_header
        title="ToggleGroup"
        description="A group of toggle buttons for selecting one or multiple options."
        tier="Interactive"
      />

      <.demo_section title="Single Selection" description="Only one item can be active at a time.">
        <.toggle_group type={:single}>
          <.toggle_group_item value="left" aria_label="Align left">
            <.icon name={:align_left} />
          </.toggle_group_item>
          <.toggle_group_item value="center" aria_label="Align center">
            <.icon name={:align_center} />
          </.toggle_group_item>
          <.toggle_group_item value="right" aria_label="Align right">
            <.icon name={:align_right} />
          </.toggle_group_item>
        </.toggle_group>
        <:code>&lt;.toggle_group type=&#123;:single&#125;&gt;
          &lt;.toggle_group_item value="left" aria_label="Align left"&gt;
          &lt;.icon name=&#123;:align_left&#125; /&gt;
          &lt;/.toggle_group_item&gt;
          &lt;.toggle_group_item value="center" aria_label="Align center"&gt;
          &lt;.icon name=&#123;:align_center&#125; /&gt;
          &lt;/.toggle_group_item&gt;
          &lt;.toggle_group_item value="right" aria_label="Align right"&gt;
          &lt;.icon name=&#123;:align_right&#125; /&gt;
          &lt;/.toggle_group_item&gt;
          &lt;/.toggle_group&gt;</:code>
      </.demo_section>

      <.demo_section
        title="Multiple Selection"
        description="Multiple items can be active simultaneously."
      >
        <.toggle_group type={:multiple}>
          <.toggle_group_item value="bold" aria_label="Bold">
            <.icon name={:bold} />
          </.toggle_group_item>
          <.toggle_group_item value="italic" aria_label="Italic">
            <.icon name={:italic} />
          </.toggle_group_item>
          <.toggle_group_item value="underline" aria_label="Underline">
            <.icon name={:underline} />
          </.toggle_group_item>
        </.toggle_group>
        <:code>&lt;.toggle_group type=&#123;:multiple&#125;&gt;
          &lt;.toggle_group_item value="bold"&gt;&lt;.icon name=&#123;:bold&#125; /&gt;&lt;/.toggle_group_item&gt;
          &lt;.toggle_group_item value="italic"&gt;&lt;.icon name=&#123;:italic&#125; /&gt;&lt;/.toggle_group_item&gt;
          &lt;.toggle_group_item value="underline"&gt;&lt;.icon name=&#123;:underline&#125; /&gt;&lt;/.toggle_group_item&gt;
          &lt;/.toggle_group&gt;</:code>
      </.demo_section>

      <.demo_section title="Outline Variant" description="Toggle group with outline styling.">
        <.toggle_group type={:single} variant={:outline}>
          <.toggle_group_item value="list" aria_label="List view">
            <.icon name={:list} />
          </.toggle_group_item>
          <.toggle_group_item value="grid" aria_label="Grid view">
            <.icon name={:grid} />
          </.toggle_group_item>
        </.toggle_group>
        <:code>&lt;.toggle_group type=&#123;:single&#125; variant=&#123;:outline&#125;&gt;
          &lt;.toggle_group_item value="list"&gt;&lt;.icon name=&#123;:list&#125; /&gt;&lt;/.toggle_group_item&gt;
          &lt;.toggle_group_item value="grid"&gt;&lt;.icon name=&#123;:grid&#125; /&gt;&lt;/.toggle_group_item&gt;
          &lt;/.toggle_group&gt;</:code>
      </.demo_section>

      <.demo_section title="Simple (Data-Driven)" description="Convenience component with items list.">
        <.toggle_group_simple
          type={:single}
          items={[
            %{value: "sm", label: "S"},
            %{value: "md", label: "M"},
            %{value: "lg", label: "L"},
            %{value: "xl", label: "XL"}
          ]}
        />
        <:code>
          &lt;.toggle_group_simple
          type=&#123;:single&#125; items=&#123;[
            %&#123;value: "sm", label: "S"&#125;,
            %&#123;value: "md", label: "M"&#125;,
            %&#123;value: "lg", label: "L"&#125;
          ]&#125; /&gt;
        </:code>
      </.demo_section>

      <.api_table
        attrs={[
          %{name: "type", type: ":atom", default: ":single", values: ":single, :multiple"},
          %{name: "variant", type: ":atom", default: ":default", values: ":default, :outline"},
          %{name: "size", type: ":atom", default: ":default", values: ":default, :sm, :lg"},
          %{name: "value", type: ":any", default: "nil", values: "-"},
          %{name: "disabled", type: ":boolean", default: "false", values: "true, false"}
        ]}
        title="toggle_group"
      />

      <.api_table
        attrs={[
          %{name: "value", type: ":string", default: "-", values: "required"},
          %{name: "pressed", type: ":boolean", default: "false", values: "true, false"},
          %{name: "disabled", type: ":boolean", default: "false", values: "true, false"},
          %{name: "aria_label", type: ":string", default: "nil", values: "-"}
        ]}
        title="toggle_group_item"
      />
    </div>
    """
  end
end
