# frozen_string_literal: true

module RailsFloatingForm
  class FormBuilder < ActionView::Helpers::FormBuilder
    def floating_field(method, options = {})
      type = options.delete(:type) || :text_field
      # Note l'appel au composant namespacé
      @template.render(RailsFloatingForm::FieldComponent.new(
        form: self,
        method: method,
        type: type,
        **options
      ))
    end
  end
end