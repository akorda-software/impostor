// Collaborative drawing canvas.
//
// Coordinates are normalised to a 1000x1000 logical space, so every phone
// renders the same picture regardless of its screen. The server is the source
// of truth for committed strokes (`canvas:strokes`): strokes only propagate to
// other players once finished and valid (length >= minLen). All state comes
// through events because the element uses phx-update="ignore".

const SIZE = 1000
const STROKE_W = 12
const DEFAULT_MIN_LEN = 140

export const Canvas = {
  mounted() {
    this.canvas = this.el.querySelector("canvas")
    this.ctx = this.canvas.getContext("2d")
    this.strokes = new Map() // n -> stroke
    this.can = false
    this.color = "#ff4f8b"
    this.minLen = DEFAULT_MIN_LEN
    this.current = null
    this.currentLen = 0
    this.down = false

    this.meter = document.createElement("div")
    this.meter.className = "stroke-meter"
    this.meter.dataset.active = "false"
    this.meter.dataset.ok = "false"
    this.meterFill = document.createElement("span")
    this.meter.appendChild(this.meterFill)
    this.el.appendChild(this.meter)

    this.fit()
    this.ro = new ResizeObserver(() => this.fit())
    this.ro.observe(this.el)

    this.handleEvent("canvas:state", (s) => this.setState(s))
    this.handleEvent("canvas:strokes", ({strokes, reset}) => this.addStrokes(strokes, reset))
    this.handleEvent("canvas:clear", () => {
      this.strokes.clear()
      this.redraw()
    })

    this.bindPointer()

    this.pushEvent("canvas_ready", {}, (reply) => {
      if (reply.state) this.setState(reply.state)
      this.addStrokes(reply.strokes || [], true)
    })
  },

  destroyed() {
    if (this.ro) this.ro.disconnect()
  },

  setState({can, color, min_len}) {
    this.can = !!can
    if (color) this.color = color
    if (typeof min_len === "number") this.minLen = min_len
    this.el.dataset.can = this.can ? "true" : "false"
    this.el.style.setProperty("--turn", this.color)
    if (!this.down) {
      this.current = null
      this.currentLen = 0
      this.updateMeter(false)
      this.redraw()
    }
  },

  updateMeter(active) {
    if (!this.meter) return
    if (!active) {
      this.meter.dataset.active = "false"
      this.meter.dataset.ok = "false"
      this.meterFill.style.width = "0%"
      return
    }
    const pct = Math.min(100, Math.round((this.currentLen / this.minLen) * 100))
    this.meter.dataset.active = "true"
    this.meter.dataset.ok = this.currentLen >= this.minLen ? "true" : "false"
    this.meterFill.style.width = `${pct}%`
  },

  shake() {
    this.el.classList.remove("animate-shake")
    void this.el.offsetWidth
    this.el.classList.add("animate-shake")
  },

  fit() {
    const rect = this.el.getBoundingClientRect()
    const dpr = window.devicePixelRatio || 1
    this.w = rect.width
    this.canvas.width = Math.round(rect.width * dpr)
    this.canvas.height = Math.round(rect.height * dpr)
    this.ctx.setTransform(dpr, 0, 0, dpr, 0, 0)
    this.redraw()
  },

  px(v) { return (v * this.w) / SIZE },

  addStrokes(list, reset) {
    if (reset) {
      this.strokes.clear()
    }
    if (!this.down) this.current = null
    list.forEach((s) => {
      this.strokes.set(s.n, s)
    })
    this.redraw()
  },

  redraw() {
    this.ctx.clearRect(0, 0, this.w, this.w)
    ;[...this.strokes.keys()].sort((a, b) => a - b).forEach((n) => this.drawStroke(this.strokes.get(n)))
    if (this.current) this.drawStroke(this.current)
  },

  drawStroke({color, w, pts}) {
    if (!pts || pts.length === 0) return
    const ctx = this.ctx
    ctx.strokeStyle = color
    ctx.fillStyle = color
    ctx.lineWidth = this.px(w || STROKE_W)
    ctx.lineCap = "round"
    ctx.lineJoin = "round"

    if (pts.length === 1) {
      ctx.beginPath()
      ctx.arc(this.px(pts[0][0]), this.px(pts[0][1]), ctx.lineWidth / 2, 0, Math.PI * 2)
      ctx.fill()
      return
    }

    ctx.beginPath()
    ctx.moveTo(this.px(pts[0][0]), this.px(pts[0][1]))
    for (let i = 1; i < pts.length - 1; i++) {
      const mx = (pts[i][0] + pts[i + 1][0]) / 2
      const my = (pts[i][1] + pts[i + 1][1]) / 2
      ctx.quadraticCurveTo(this.px(pts[i][0]), this.px(pts[i][1]), this.px(mx), this.px(my))
    }
    const last = pts[pts.length - 1]
    ctx.lineTo(this.px(last[0]), this.px(last[1]))
    ctx.stroke()
  },

  point(e) {
    const rect = this.canvas.getBoundingClientRect()
    const x = Math.max(0, Math.min(SIZE, ((e.clientX - rect.left) / rect.width) * SIZE))
    const y = Math.max(0, Math.min(SIZE, ((e.clientY - rect.top) / rect.height) * SIZE))
    return [Math.round(x), Math.round(y)]
  },

  bindPointer() {
    const c = this.canvas

    c.addEventListener("pointerdown", (e) => {
      if (!this.can) return
      e.preventDefault()
      c.setPointerCapture(e.pointerId)
      this.down = true
      this.currentLen = 0
      this.current = {color: this.color, w: STROKE_W, pts: [this.point(e)]}
      this.updateMeter(true)
      this.redraw()
    })

    c.addEventListener("pointermove", (e) => {
      if (!this.down || !this.current) return
      e.preventDefault()
      const events = e.getCoalescedEvents ? e.getCoalescedEvents() : [e]
      for (const ev of events.length ? events : [e]) {
        const p = this.point(ev)
        const last = this.current.pts[this.current.pts.length - 1]
        const dist = Math.hypot(p[0] - last[0], p[1] - last[1])
        if (dist < 3) continue
        if (this.current.pts.length >= 690) break
        this.currentLen += dist
        this.current.pts.push(p)
      }
      this.updateMeter(true)
      this.redraw()
    })

    const end = (e) => {
      if (!this.down || !this.current) return
      e.preventDefault()
      this.down = false
      const stroke = this.current
      const len = this.currentLen
      this.updateMeter(false)

      if (len < this.minLen) {
        this.current = null
        this.currentLen = 0
        this.redraw()
        this.shake()
        this.pushEvent("stroke_too_short", {})
        return
      }

      // Keep it on screen until the server confirms; lock input meanwhile.
      this.can = false
      this.el.dataset.can = "false"
      this.pushEvent("stroke", {pts: stroke.pts, w: stroke.w})
    }

    c.addEventListener("pointerup", end)
    c.addEventListener("pointercancel", end)
    c.addEventListener("contextmenu", (e) => e.preventDefault())
  }
}
