module RailsFloatingForm
  class Engine < ::Rails::Engine
    isolate_namespace RailsFloatingForm

    # Permet à ViewComponent de trouver les templates dans le gem
    config.view_component.preview_paths << self.root.join("test/components/previews")
  end
end