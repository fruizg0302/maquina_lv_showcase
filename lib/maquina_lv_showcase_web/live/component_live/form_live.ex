defmodule MaquinaLvShowcaseWeb.ComponentLive.FormLive do
  use MaquinaLvShowcaseWeb, :live_view

  def mount(_params, _session, socket), do: {:ok, socket}

  def render(assigns) do
    ~H"""
    <div class="max-w-4xl space-y-8">
      <.page_header
        title="Form"
        description="Form layout components: groups, labels, descriptions, errors, and action containers."
        tier="Composite"
      />

      <.demo_section
        title="Form Group"
        description="A complete form field with label, input, description, and error."
      >
        <div class="w-full max-w-sm">
          <.form_group>
            <.form_label for="email" required={true}>Email</.form_label>
            <input
              type="email"
              id="email"
              placeholder="you@example.com"
              class="w-full px-3 py-2 rounded-md border border-[var(--input)] bg-[var(--background)]"
            />
            <.form_description text="We'll never share your email." />
          </.form_group>
        </div>
        <:code>&lt;.form_group&gt;
          &lt;.form_label for="email" required=&#123;true&#125;&gt;Email&lt;/.form_label&gt;
          &lt;input type="email" id="email" placeholder="you@example.com" /&gt;
          &lt;.form_description text="We'll never share your email." /&gt;
          &lt;/.form_group&gt;</:code>
      </.demo_section>

      <.demo_section title="With Error" description="Form field showing validation error.">
        <div class="w-full max-w-sm">
          <.form_group>
            <.form_label for="username">Username</.form_label>
            <input
              type="text"
              id="username"
              value="ab"
              class="w-full px-3 py-2 rounded-md border border-[var(--destructive)] bg-[var(--background)]"
            />
            <.form_error text="Username must be at least 3 characters." />
          </.form_group>
        </div>
        <:code>&lt;.form_group&gt;
          &lt;.form_label for="username"&gt;Username&lt;/.form_label&gt;
          &lt;input type="text" id="username" value="ab" /&gt;
          &lt;.form_error text="Username must be at least 3 characters." /&gt;
          &lt;/.form_group&gt;</:code>
      </.demo_section>

      <.demo_section
        title="Form Actions"
        description="Action button container with alignment options."
      >
        <div class="w-full max-w-sm">
          <.form_actions align={:end}>
            <button class="px-4 py-2 rounded-md border border-[var(--border)] text-sm">Cancel</button>
            <button class="px-4 py-2 rounded-md bg-[var(--primary)] text-[var(--primary-foreground)] text-sm">
              Submit
            </button>
          </.form_actions>
        </div>
        <:code>&lt;.form_actions align=&#123;:end&#125;&gt;
          &lt;button&gt;Cancel&lt;/button&gt;
          &lt;button&gt;Submit&lt;/button&gt;
          &lt;/.form_actions&gt;</:code>
      </.demo_section>

      <.api_table
        attrs={[
          %{name: "layout", type: ":atom", default: ":default", values: ":default, :inline"},
          %{name: "class", type: ":string", default: "nil", values: "-"}
        ]}
        title="form_group"
      />

      <.api_table
        attrs={[
          %{name: "for", type: ":string", default: "nil", values: "-"},
          %{name: "required", type: ":boolean", default: "false", values: "true, false"}
        ]}
        title="form_label"
      />
    </div>
    """
  end
end
