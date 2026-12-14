// Shared state of the mailbox. Only app.ux imports this: every page is bundled
// on its own, so pages reach this one copy through this.$app.$def.store.
// It talks to Zinarix Watch on the phone over the
// interconnect and keeps the last copy so the list opens instantly.
import interconnect from '@system.interconnect'
import storage from '@system.storage'
import vibrator from '@system.vibrator'

const KEY = 'box'
const DEFAULT_REPLIES = ['Ok', 'Ahorita te escribo', 'Voy en camino', 'Gracias']

const state = {
  items: [],
  replies: DEFAULT_REPLIES.slice(),
  connected: false,
  loading: false,
  missingApp: false,
  sent: {}, // id -> 'sending' | 'ok' | 'fail'
  done: {}, // id -> { i: index, s: 'sending' | 'ok' | 'fail' } for the phone's own buttons
  pendingOpen: null,
  // status: 'idle' | 'wait' | 'ok' | 'fail'
  chat: { id: 0, q: '', a: '', status: 'idle', fresh: true }
}

// The phone waits up to two minutes for the computer.
const ASK_TIMEOUT = 150000
let askTimer = null
let answerParts = []

function endAsk(status, text) {
  if (askTimer) clearTimeout(askTimer)
  askTimer = null
  state.chat.status = status
  state.chat.a = text
  emit()
}

let conn = null
let parts = null
const listeners = []

function emit() {
  for (const fn of listeners.slice()) {
    try {
      fn(state)
    } catch (e) {}
  }
}

function save() {
  storage.set({ key: KEY, value: JSON.stringify({ items: state.items, replies: state.replies }) })
}

function load() {
  storage.get({
    key: KEY,
    success(v) {
      if (!v) return
      try {
        const saved = JSON.parse(v)
        if (Array.isArray(saved.items) && state.items.length === 0) state.items = saved.items
        if (Array.isArray(saved.replies) && saved.replies.length) state.replies = saved.replies
        emit()
      } catch (e) {}
    }
  })
}

// The phone sends a JSON string; depending on firmware it can arrive as the
// string, as an object, or wrapped once more in {data: ...}.
function unwrap(raw) {
  let v = raw
  for (let i = 0; i < 4; i++) {
    if (typeof v === 'string') {
      try {
        v = JSON.parse(v)
      } catch (e) {
        return null
      }
    } else if (v && typeof v === 'object' && v.t === undefined && v.data !== undefined) {
      v = v.data
    } else {
      break
    }
  }
  return v && typeof v === 'object' ? v : null
}

function upsert(item) {
  state.items = [item].concat(state.items.filter((i) => i.id !== item.id)).slice(0, 30)
}

function handle(m) {
  if (m.q && m.q.length) state.replies = m.q
  if (m.t === 'box') {
    if (m.p === 0 || !parts) parts = []
    parts[m.p] = m.m || []
    let complete = true
    for (let p = 0; p < m.n; p++) if (!parts[p]) complete = false
    if (complete) {
      state.items = [].concat.apply([], parts)
      parts = null
      state.loading = false
      save()
    }
  } else if (m.t === 'open' && m.m) {
    upsert(m.m)
    state.pendingOpen = m.m.id
    save()
    vibrator.vibrate({ mode: 'short' })
  } else if (m.t === 'ans') {
    if (m.id !== state.chat.id || state.chat.status !== 'wait') return
    answerParts[m.p] = m.x || ''
    for (let p = 0; p < m.n; p++) if (answerParts[p] === undefined) return
    vibrator.vibrate({ mode: 'short' })
    endAsk(m.ok ? 'ok' : 'fail', answerParts.slice(0, m.n).join(''))
    return
  } else if (m.t === 'done') {
    state.done[m.id] = { i: m.i, s: m.ok ? 'ok' : 'fail' }
  } else if (m.t === 'sent') {
    state.sent[m.id] = m.ok ? 'ok' : 'fail'
    if (m.ok) state.items = state.items.map((i) => (i.id === m.id ? Object.assign({}, i, { d: 1 }) : i))
    save()
  }
  emit()
}

// The channel opens once the phone says it is there, which can take a moment
// after the app starts: a failed send is tried again before giving up.
function send(data, onFail, tries) {
  const left = tries === undefined ? 3 : tries
  if (!conn) {
    if (onFail) onFail(0)
    return
  }
  conn.send({
    data: data,
    success() {},
    fail(info, code) {
      if (left > 0) setTimeout(() => send(data, onFail, left - 1), 1500)
      else if (onFail) onFail(code || (info && info.code) || 0)
    }
  })
}

export default {
  state,
  start() {
    if (conn) return
    load()
    conn = interconnect.instance()
    conn.onopen = () => {
      state.connected = true
      state.missingApp = false
      emit()
      this.sync()
    }
    conn.onclose = () => {
      state.connected = false
      emit()
    }
    conn.onerror = (e) => {
      state.connected = false
      state.loading = false
      if (e && e.code === 1001) state.missingApp = true
      emit()
    }
    conn.onmessage = (e) => {
      const m = unwrap(e && e.data !== undefined ? e.data : e)
      if (m) handle(m)
    }
    conn.getReadyState({
      success(r) {
        state.connected = r && r.status === 1
        emit()
      }
    })
  },
  stop() {
    conn = null
  },
  listen(fn) {
    listeners.push(fn)
    fn(state)
    return () => {
      const i = listeners.indexOf(fn)
      if (i >= 0) listeners.splice(i, 1)
    }
  },
  find(id) {
    return state.items.filter((i) => i.id === id)[0] || null
  },
  takePendingOpen() {
    const id = state.pendingOpen
    state.pendingOpen = null
    return id
  },
  sync() {
    state.loading = true
    emit()
    send({ t: 'sync' }, () => {
      state.loading = false
      emit()
    })
  },
  reply(id, text) {
    const t = (text || '').trim()
    if (!t) return
    state.sent[id] = 'sending'
    emit()
    send({ t: 'reply', id: id, x: t }, () => {
      state.sent[id] = 'fail'
      emit()
    })
  },
  // Presses one of the notification's own buttons on the phone.
  act(id, index) {
    state.done[id] = { i: index, s: 'sending' }
    emit()
    send({ t: 'act', id: id, i: index }, () => {
      state.done[id] = { i: index, s: 'fail' }
      emit()
    })
  },
  // A question for Claude: it goes to the phone, and from there to the computer.
  ask(text) {
    const q = (text || '').trim()
    if (!q || state.chat.status === 'wait') return
    const id = (Date.now() % 1000000000) + 1
    const fresh = state.chat.fresh
    state.chat = { id: id, q: q, a: '', status: 'wait', fresh: false }
    answerParts = []
    emit()
    const failed = (code) => 'Sin conexión con el teléfono. Abre Zinarix Watch ahí.' + (code ? ' (' + code + ')' : '')
    askTimer = setTimeout(() => endAsk('fail', 'No llegó respuesta. Intenta otra vez.'), ASK_TIMEOUT)
    send({ t: 'ask', id: id, x: q, new: fresh ? 1 : 0 }, (code) => {
      if (state.chat.id === id && state.chat.status === 'wait') endAsk('fail', failed(code))
    })
  },
  newChat() {
    if (askTimer) clearTimeout(askTimer)
    askTimer = null
    state.chat = { id: 0, q: '', a: '', status: 'idle', fresh: true }
    emit()
  },
  remove(id) {
    state.items = state.items.filter((i) => i.id !== id)
    save()
    emit()
    send({ t: 'del', id: id })
  }
}
