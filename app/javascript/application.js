import "@hotwired/turbo-rails"
import * as ActiveStorage from "@rails/activestorage"
ActiveStorage.start()

import { Application } from "@hotwired/stimulus"
const Stimulus = Application.start()
window.Stimulus = Stimulus

import { eagerLoadControllersFrom } from "@hotwired/stimulus-loading"
eagerLoadControllersFrom("controllers", Stimulus)
