module RailsFloatingForm
  module ApplicationHelper
    class ApplicationFormBuilder < ActionView::Helpers::FormBuilder
      # Cette méthode délègue le rendu au ViewComponent
      def floating_field(method, options = {})
        # On extrait le 'type' des options ou on met text_field par défaut
        type = options.delete(:type) || :text_field

        # On rend le composant
        # Note: 'template' est disponible dans le builder pour appeler 'render'
        @template.render(FloatingFieldComponent.new(
          form: self,
          method: method,
          type: type,
          **options
        ))
      end
    end
  end
end
