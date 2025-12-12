# app/components/floating_field_component.rb
class FloatingFieldComponent < ViewComponent::Base
  def initialize(form:, method:, label: nil, type: :text_field, password_toggle: false, **options)
    @form = form
    @method = method
    @label = label || method.to_s.humanize
    @type = type
    @password_toggle = password_toggle # Nouvelle option
    @options = options
  end

  private

  def input_classes
    # Note le "pr-10" ajouté si password_toggle est true (padding right pour l'icône)
    padding_right = @password_toggle ? "pr-10" : "px-2.5"

    base_classes = "block #{padding_right} pb-2.5 pt-4 w-full text-sm bg-transparent rounded-lg border-1 appearance-none focus:outline-none focus:ring-0 peer"

    if has_error?
      "#{base_classes} border-red-500 text-red-900 placeholder-red-700 focus:border-red-500"
    else
      "#{base_classes} border-gray-300 text-gray-900 focus:border-blue-600"
    end
  end

  def label_classes
    base_classes = "absolute text-sm duration-300 transform -translate-y-4 scale-75 top-2 z-10 origin-[0] bg-white px-2 peer-focus:px-2 peer-placeholder-shown:scale-100 peer-placeholder-shown:-translate-y-1/2 peer-placeholder-shown:top-1/2 peer-focus:top-2 peer-focus:scale-75 peer-focus:-translate-y-4 left-1"

    if has_error?
      "#{base_classes} text-red-600 peer-focus:text-red-600"
    else
      "#{base_classes} text-gray-500 peer-focus:text-blue-600"
    end
  end

  def has_error?
    @form.object.respond_to?(:errors) && @form.object.errors[@method].present?
  end

  def error_message
    @form.object.errors[@method].first
  end
end
