require "rails_floating_form/engine"

module RailsFloatingForm
  # Helper pour utiliser le form builder facilement
  def self.floating_form_with(model: nil, scope: nil, url: nil, format: nil, **options, &block)
    options[:builder] = RailsFloatingForm::FormBuilder

    # On délègue à form_with standard de Rails mais avec notre builder forcé
    ActionController::Base.helpers.form_with(model: model, scope: scope, url: url, format: format, **options, &block)
  end
end