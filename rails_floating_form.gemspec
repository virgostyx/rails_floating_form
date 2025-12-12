require_relative "lib/rails_floating_form/version"

Gem::Specification.new do |spec|
  spec.name        = "rails_floating_form"
  spec.version     = RailsFloatingForm::VERSION
  spec.authors     = [ "virgostyx" ]
  spec.email       = [ "virgostyx@gmail.com" ]
  spec.summary     = "Floating labels for Rails using Tailwind CSS and Stimulus."
  spec.description = "A ViewComponent library to create Bootstrap-like floating labels."

  spec.files = Dir.chdir(File.expand_path(__dir__)) do
    Dir["{app,config,db,lib}/**/*", "MIT-LICENSE", "Rakefile", "README.md"]
  end

  spec.add_dependency "rails", ">= 8.0.4"
  spec.add_dependency "view_component"
end
