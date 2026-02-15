defmodule MaquinaLvShowcaseWeb.Layouts do
  @moduledoc """
  This module holds layouts and related functionality
  used by your application.
  """
  use MaquinaLvShowcaseWeb, :html

  embed_templates "layouts/*"

  attr :flash, :map, required: true
  attr :current_scope, :map, default: nil
  slot :inner_block, required: true

  def app(assigns) do
    ~H"""
    <.sidebar_provider>
      <.sidebar collapsible={:icon}>
        <.sidebar_header>
          <div class="flex items-center gap-2 px-2">
            <span class="text-lg font-bold">Maquina LV</span>
          </div>
        </.sidebar_header>

        <.sidebar_content>
          <.sidebar_group title="Getting Started">
            <.sidebar_menu>
              <.sidebar_menu_item>
                <.sidebar_menu_button
                  title="Home"
                  url={~p"/"}
                  icon_name={:home}
                  active={assigns[:current_path] == "/"}
                />
              </.sidebar_menu_item>
            </.sidebar_menu>
          </.sidebar_group>

          <.sidebar_group title="Simple">
            <.sidebar_menu>
              <.sidebar_menu_item :for={item <- simple_components()}>
                <.sidebar_menu_button
                  title={item.name}
                  url={item.path}
                  active={assigns[:current_path] == item.path}
                />
              </.sidebar_menu_item>
            </.sidebar_menu>
          </.sidebar_group>

          <.sidebar_group title="Composite">
            <.sidebar_menu>
              <.sidebar_menu_item :for={item <- composite_components()}>
                <.sidebar_menu_button
                  title={item.name}
                  url={item.path}
                  active={assigns[:current_path] == item.path}
                />
              </.sidebar_menu_item>
            </.sidebar_menu>
          </.sidebar_group>

          <.sidebar_group title="Interactive">
            <.sidebar_menu>
              <.sidebar_menu_item :for={item <- interactive_components()}>
                <.sidebar_menu_button
                  title={item.name}
                  url={item.path}
                  active={assigns[:current_path] == item.path}
                />
              </.sidebar_menu_item>
            </.sidebar_menu>
          </.sidebar_group>
        </.sidebar_content>

        <.sidebar_footer>
          <div class="px-2 py-1 text-xs text-[var(--muted-foreground)]">
            v0.1.0
          </div>
        </.sidebar_footer>
      </.sidebar>

      <.sidebar_inset>
        <header class="flex h-12 items-center gap-2 border-b border-[var(--border)] px-4">
          <.sidebar_trigger />
          <.separator orientation={:vertical} class="h-4" />
          <.breadcrumbs>
            <.breadcrumbs_list>
              <.breadcrumbs_item>
                <.breadcrumbs_link href={~p"/"}>Home</.breadcrumbs_link>
              </.breadcrumbs_item>
            </.breadcrumbs_list>
          </.breadcrumbs>
        </header>
        <main class="flex-1 p-6">
          {@inner_content}
        </main>
        <.toaster position={:bottom_right}>
          <.flash_toasts flash={@flash} />
        </.toaster>
      </.sidebar_inset>
    </.sidebar_provider>
    """
  end
end
