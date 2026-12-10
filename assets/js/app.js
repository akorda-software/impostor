// Include phoenix_html to handle method=PUT/DELETE in forms and buttons.
import "phoenix_html"
// Establish Phoenix Socket and LiveView configuration.
import {Socket} from "phoenix"
import {LiveSocket} from "phoenix_live_view"
import {hooks as colocatedHooks} from "phoenix-colocated/impostor"
import topbar from "../vendor/topbar"
import {Canvas} from "./canvas"

// ── Identity: no login. A random id lives in the browser (localStorage) and
// identifies the player across reloads. `?pid=xyz` in the URL overrides it for
// this tab only, handy to test several players in one browser.
const uid = () => (crypto.randomUUID ? crypto.randomUUID() : String(Math.random()).slice(2) + Date.now())

const memStore = new Map()
const storeGet = (storage, key) => {
  try { return storage.getItem(key) } catch (_e) { return memStore.get(key) || null }
}
const storeSet = (storage, key, val) => {
  memStore.set(key, val)
  try { storage.setItem(key, val) } catch (_e) {}
}

const urlPid = new URLSearchParams(location.search).get("pid")
if (urlPid) storeSet(sessionStorage, "impostor:pid", urlPid.slice(0, 40))

const playerId = () => {
  const forced = storeGet(sessionStorage, "impostor:pid")
  if (forced) return forced
  let id = storeGet(localStorage, "impostor:pid")
  if (!id) {
    id = uid()
    storeSet(localStorage, "impostor:pid", id)
  }
  return id
}

const Hooks = {
  Canvas,

  // Copies (or natively shares) the room link.
  Share: {
    mounted() {
      this.el.addEventListener("click", async () => {
        const url = this.el.dataset.url
        const text = this.el.dataset.text || ""
        const absolute = new URL(url, location.origin).toString()
        try {
          if (this.el.dataset.native === "true" && navigator.share) {
            await navigator.share({title: "Impostor", text, url: absolute})
            return
          }
          await navigator.clipboard.writeText(absolute)
        } catch (err) {
          if (err && err.name === "AbortError") return
          const ta = document.createElement("textarea")
          ta.value = absolute
          document.body.appendChild(ta)
          ta.select()
          try { document.execCommand("copy") } catch (_e2) {}
          ta.remove()
        }
        this.pushEvent("copied", {})
      })
    }
  },

  // Keeps the screen awake while a game is running.
  WakeLock: {
    mounted() {
      this.lock = null
      this.request = async () => {
        try {
          if ("wakeLock" in navigator && document.visibilityState === "visible") {
            this.lock = await navigator.wakeLock.request("screen")
          }
        } catch (_e) {}
      }
      this.onVisible = () => this.request()
      document.addEventListener("visibilitychange", this.onVisible)
      this.request()
    },
    destroyed() {
      document.removeEventListener("visibilitychange", this.onVisible)
      if (this.lock) this.lock.release().catch(() => {})
    }
  },

  // Focuses and selects the content of an input when it appears.
  Focus: {
    mounted() { this.el.focus(); this.el.select && this.el.select() }
  },

  // Closes a <details> dropdown when clicking elsewhere or picking an item.
  Dropdown: {
    mounted() {
      this.onDoc = (e) => {
        if (!this.el.contains(e.target) || e.target.closest("button")) {
          this.el.removeAttribute("open")
        }
      }
      document.addEventListener("click", this.onDoc)
    },
    destroyed() { document.removeEventListener("click", this.onDoc) }
  },

  // Fires the shake animation when the server asks for it.
  Shake: {
    mounted() {
      this.handleEvent("shake", ({id}) => {
        if (id !== this.el.id) return
        this.el.classList.remove("animate-shake")
        void this.el.offsetWidth
        this.el.classList.add("animate-shake")
        const target = this.el.tagName === "FORM" ? this.el.querySelector("input") : this.el
        if (target && target.focus) target.focus()
      })
    }
  }
}

const csrfToken = document.querySelector("meta[name='csrf-token']").getAttribute("content")
const liveSocket = new LiveSocket("/live", Socket, {
  longPollFallbackMs: 2500,
  params: () => ({
    _csrf_token: csrfToken,
    pid: playerId(),
    name: storeGet(localStorage, "impostor:name") || ""
  }),
  hooks: {...colocatedHooks, ...Hooks},
})

// Server -> browser helpers
window.addEventListener("phx:set-locale", (e) => {
  const locale = e.detail.locale
  document.cookie = `locale=${locale}; path=/; max-age=31536000; samesite=lax`
  document.documentElement.lang = locale
})

window.addEventListener("phx:store", (e) => {
  Object.entries(e.detail).forEach(([k, v]) => {
    storeSet(localStorage, `impostor:${k}`, v)
    if (k === "pid" && storeGet(sessionStorage, "impostor:pid")) {
      storeSet(sessionStorage, "impostor:pid", v)
    }
  })
})

window.addEventListener("phx:vibrate", (e) => {
  if (navigator.vibrate) navigator.vibrate(e.detail.pattern || [120])
})

// Show progress bar on live navigation and form submits
topbar.config({barColors: {0: "#ff4f8b"}, shadowColor: "rgba(0, 0, 0, .3)"})
window.addEventListener("phx:page-loading-start", _info => topbar.show(300))
window.addEventListener("phx:page-loading-stop", _info => topbar.hide())

// connect if there are any LiveViews on the page
liveSocket.connect()

// expose liveSocket on window for web console debug logs and latency simulation:
window.liveSocket = liveSocket

if (process.env.NODE_ENV === "development") {
  window.addEventListener("phx:live_reload:attached", ({detail: reloader}) => {
    reloader.enableServerLogs()
    window.liveReloader = reloader
  })
}
