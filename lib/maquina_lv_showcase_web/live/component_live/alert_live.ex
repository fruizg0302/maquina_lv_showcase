defmodule MaquinaLvShowcaseWeb.ComponentLive.AlertLive do
  use MaquinaLvShowcaseWeb, :live_view

  def mount(_params, _session, socket), do: {:ok, socket}

  def render(assigns) do
    ~H"""
    <div class="max-w-4xl space-y-8">
      <.page_header
        title="Alert"
        description="Displays a callout for important information with contextual variants."
        tier="Composite"
      />

      <.demo_section title="Default">
        <div class="w-full">
          <.alert>
            <.alert_title text="Heads up!" />
            <.alert_description text="You can add components to your app using the CLI." />
          </.alert>
        </div>
        <:code>&lt;.alert&gt;
          &lt;.alert_title text="Heads up!" /&gt;
          &lt;.alert_description text="You can add components to your app using the CLI." /&gt;
          &lt;/.alert&gt;</:code>
      </.demo_section>

      <.demo_section title="Variants" description="Alerts for different contexts.">
        <div class="w-full space-y-4">
          <.alert variant={:info} icon={:info}>
            <.alert_title text="Info" />
            <.alert_description text="This is an informational message." />
          </.alert>
          <.alert variant={:success} icon={:check_circle}>
            <.alert_title text="Success" />
            <.alert_description text="Operation completed successfully." />
          </.alert>
          <.alert variant={:warning} icon={:triangle_alert}>
            <.alert_title text="Warning" />
            <.alert_description text="Please review before continuing." />
          </.alert>
          <.alert variant={:destructive} icon={:circle_alert}>
            <.alert_title text="Error" />
            <.alert_description text="Something went wrong." />
          </.alert>
        </div>
        <:code>&lt;.alert variant=&#123;:info&#125; icon=&#123;:info&#125;&gt;
          &lt;.alert_title text="Info" /&gt;
          &lt;.alert_description text="This is an informational message." /&gt;
          &lt;/.alert&gt;

          &lt;.alert variant=&#123;:destructive&#125; icon=&#123;:circle_alert&#125;&gt;
          &lt;.alert_title text="Error" /&gt;
          &lt;.alert_description text="Something went wrong." /&gt;
          &lt;/.alert&gt;</:code>
      </.demo_section>

      <.api_table attrs={[
        %{
          name: "variant",
          type: ":atom",
          default: ":default",
          values: ":default, :destructive, :info, :warning, :success"
        },
        %{name: "icon", type: ":atom", default: "nil", values: "any icon name"},
        %{name: "class", type: ":string", default: "nil", values: "-"},
        %{name: "rest", type: ":global", default: "-", values: "-"}
      ]} />
    </div>
    """
  end
end
