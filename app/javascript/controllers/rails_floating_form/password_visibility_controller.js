// app/javascript/controllers/password_visibility_controller.js
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
    static targets = ["input", "iconStart", "iconHidden"]

    toggle(e) {
        e.preventDefault()

        // Bascule le type d'input
        const input = this.inputTarget
        input.type = input.type === "password" ? "text" : "password"

        // Bascule les icônes
        this.iconStartTarget.classList.toggle("hidden")
        this.iconHiddenTarget.classList.toggle("hidden")
    }
}
