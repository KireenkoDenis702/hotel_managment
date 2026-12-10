import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["room", "from", "to", "total"]
  connect() {
    // Native date inputs where available; jQuery UI fallback for older browsers.
    for (const input of [this.fromTarget, this.toTarget]) {
      if (input.type !== "date" && window.jQuery?.fn?.datepicker) {
        window.jQuery(input).datepicker({ dateFormat: "yy-mm-dd", onSelect: () => this.calculate() })
      }
    }
    this.calculate()
  }
  disconnect() {
    for (const input of [this.fromTarget, this.toTarget]) {
      if (window.jQuery?.fn?.datepicker && window.jQuery(input).hasClass("hasDatepicker")) window.jQuery(input).datepicker("destroy")
    }
  }
  calculate() {
    const price = Number(this.roomTarget.selectedOptions[0]?.dataset.price)
    const start = Date.parse(this.fromTarget.value)
    const finish = Date.parse(this.toTarget.value)
    const nights = (finish - start) / 86400000
    if (!Number.isFinite(price) || !Number.isFinite(nights) || nights <= 0 || !this.roomTarget.value) {
      this.totalTarget.textContent = "Выберите номер и корректные даты."
      return
    }
    this.totalTarget.textContent = `Ночей: ${nights}. Итого: ${new Intl.NumberFormat("ru-RU", {style: "currency", currency: "RUB"}).format(nights * price)}`
  }
}
