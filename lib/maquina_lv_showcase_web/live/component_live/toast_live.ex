defmodule MaquinaLvShowcaseWeb.ComponentLive.ToastLive do
  use MaquinaLvShowcaseWeb, :live_view

  def mount(_params, _session, socket), do: {:ok, socket}

  def handle_event("show_toast", %{"variant" => variant}, socket) do
    {:noreply,
     put_flash(socket, String.to_existing_atom(variant), "This is a #{variant} toast message!")}
  end

  def render(assigns) do
    ~H"""
    <div class="max-w-4xl space-y-8">
      <.page_header
        title="Toast"
        description="Temporary notification messages. Integrates with Phoenix flash messages."
        tier="Interactive"
      />

      <.demo_section title="Static Toasts" description="All toast variants displayed statically.">
        <div class="w-full space-y-4">
          <.toast
            variant={:default}
            title="Default"
            description="This is a default toast."
            duration={999_999}
          />
          <.toast
            variant={:success}
            title="Success"
            description="Operation completed."
            duration={999_999}
          />
          <.toast variant={:info} title="Info" description="Here's some info." duration={999_999} />
          <.toast
            variant={:warning}
            title="Warning"
            description="Please be careful."
            duration={999_999}
          />
          <.toast
            variant={:error}
            title="Error"
            description="Something went wrong."
            duration={999_999}
          />
        </div>
        <:code>&lt;.toast variant=&#123;:success&#125; title="Success" description="Operation completed." /&gt;
          &lt;.toast variant=&#123;:error&#125; title="Error" description="Something went wrong." /&gt;</:code>
      </.demo_section>

      <.demo_section
        title="Flash Integration"
        description="Click buttons to trigger flash-based toasts."
      >
        <div class="flex gap-2 flex-wrap">
          <button
            phx-click="show_toast"
            phx-value-variant="info"
            class="px-4 py-2 rounded-md bg-[var(--primary)] text-[var(--primary-foreground)] text-sm"
          >
            Info Toast
          </button>
          <button
            phx-click="show_toast"
            phx-value-variant="error"
            class="px-4 py-2 rounded-md bg-[var(--destructive)] text-[var(--destructive-foreground)] text-sm"
          >
            Error Toast
          </button>
        </div>
        <:code>&lt;!-- In your layout: --&gt;
          &lt;.toaster position=&#123;:bottom_right&#125;&gt;
          &lt;.flash_toasts flash=&#123;@flash&#125; /&gt;
          &lt;/.toaster&gt;

          &lt;!-- Trigger via LiveView: --&gt;
          put_flash(socket, :info, "This is a toast!")</:code>
      </.demo_section>

      <.api_table
        attrs={[
          %{
            name: "position",
            type: ":atom",
            default: ":bottom_right",
            values: ":bottom_right, :bottom_left, :top_right, :top_left, :top_center, :bottom_center"
          }
        ]}
        title="toaster"
      />

      <.api_table
        attrs={[
          %{
            name: "variant",
            type: ":atom",
            default: ":default",
            values: ":default, :success, :info, :warning, :error"
          },
          %{name: "title", type: ":string", default: "nil", values: "-"},
          %{name: "description", type: ":string", default: "nil", values: "-"},
          %{name: "duration", type: ":integer", default: "5000", values: "ms"},
          %{name: "dismissible", type: ":boolean", default: "true", values: "true, false"}
        ]}
        title="toast"
      />
    </div>
    """
  end
end
