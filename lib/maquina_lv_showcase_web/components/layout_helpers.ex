defmodule MaquinaLvShowcaseWeb.Components.LayoutHelpers do
  def simple_components do
    [
      %{name: "Badge", path: "/components/badge"},
      %{name: "Dropdown", path: "/components/dropdown"},
      %{name: "Header", path: "/components/header"},
      %{name: "Icon", path: "/components/icon"},
      %{name: "Separator", path: "/components/separator"}
    ]
  end

  def composite_components do
    [
      %{name: "Alert", path: "/components/alert"},
      %{name: "Breadcrumbs", path: "/components/breadcrumbs"},
      %{name: "Card", path: "/components/card"},
      %{name: "Empty", path: "/components/empty"},
      %{name: "Form", path: "/components/form"},
      %{name: "Pagination", path: "/components/pagination"},
      %{name: "Stats", path: "/components/stats"},
      %{name: "Table", path: "/components/table"}
    ]
  end

  def interactive_components do
    [
      %{name: "Calendar", path: "/components/calendar"},
      %{name: "Combobox", path: "/components/combobox"},
      %{name: "DatePicker", path: "/components/date-picker"},
      %{name: "DropdownMenu", path: "/components/dropdown-menu"},
      %{name: "MenuButton", path: "/components/menu-button"},
      %{name: "Sidebar", path: "/components/sidebar"},
      %{name: "Toast", path: "/components/toast"},
      %{name: "ToggleGroup", path: "/components/toggle-group"}
    ]
  end

  def all_components do
    simple_components() ++ composite_components() ++ interactive_components()
  end
end
