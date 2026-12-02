import { useLangStore } from './stores/lang';
import { useDataStore } from './stores/datas';
import { useMenuStore } from './stores/menus';
var audio

/* eslint-disable camelcase */
class API {

  audioVolume = 0.5;

  constructor() {
    window.addEventListener('message', (event) => {
      const eventType = event.data.event
      if (eventType == undefined) return this.post('messageReceived', { success: false })
      if (typeof this[eventType] === 'function') {
        this[eventType](event.data)
      } else {
        const menuStore = useMenuStore()
        if (typeof menuStore[eventType] === 'function') {
          menuStore[eventType](event.data)
        } else {
          console.log("Error : this event doesn't exist: " + event.data.event, event.data)
          console.log(event)
        }
      }
      this.post('messageReceived', { success: true })
    })
  }

  async log(...data) {
    if (import.meta.env.DEV)
      return console.log(...data)
    return
  }

  async post(method, data) {
    this.log(method, data)
    if (import.meta.env.PROD) {
      const ndata = data === undefined ? '{}' : JSON.stringify(data)
      const settings = {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        body: ndata
      };
      let fetchResponse
      try {
        fetchResponse = await fetch('https://' + GetParentResourceName() + '/' + method, settings);
      } catch (e) {
        // The callback never reached Lua: logged, else the click or the back is silently lost
        console.error(`[jo_menu] NUI callback "${method}" failed:`, e)
        return e;
      }
      try {
        const data = await fetchResponse.json();
        if (data.length == 0 || data === "ok") {
          return true
        }
        return JSON.parse(data);
      } catch (e) {
        this.log(e)
        return e;
      }
    }
    return ''
  }

  setCurrentIndex(data) {
    const menuStore = useMenuStore()
    menuStore.setCurrentIndex(data.menu, data.index - 1)
  }

  updateShow(data) {
    const datas = useDataStore()
    if (data.cancelAnimation) {
      datas.defineOpeningAnimation(false)
    }
    if (data.keepBackground !== undefined) {
      datas.defineKeepBackground(data.keepBackground)
    }
    datas.defineShow(data.show)
  }

  updateMenuPosition(data) {
    const datas = useDataStore()
    datas.definePosition(data.menuRight)
  }

  displayLoader(data) {
    const datas = useDataStore()
    datas.displayLoader(data.show)
  }

  updateLang(data) {
    const langStore = useLangStore()
    langStore.updateStrings(data.lang)
  }

  startAudio(data) {
    this.PlayAudio(data.sound)
  }

  sprintf = function (...strings) {
    var result = strings[0];
    for (var i = 1; i < strings.length; i++) {
      var regexp = new RegExp('%' + i, 'gi');
      result = result.replace(regexp, strings[i]);
    }
    return result;
  }

  updateVolume(data) {
    this.audioVolume = data.volume
  }

  updateKeyboardLayout(data) {
    const datas = useDataStore()
    datas.defineQwerty(data.layout != "azerty")
  }

  lastAudio = ""
  PlayAudio = function (name) {
    if (this.lastAudio == name) return
    this.lastAudio = name
    var url = `./assets/sounds/${name}.mp3`

    if (name == "button" && audio && !audio.paused && audio.src == url) {
      if (audio.currentTime < 0.015) return
    }
    audio = new Audio(url); // path to file
    audio.volume = this.audioVolume
    audio.play();
    setTimeout(() => {
      this.lastAudio = ""
    }, 50);
  }

  deepMerge = function (obj1, obj2) {
    // Loop through the properties of the merged object
    for (const key of Object.keys(obj2)) {
      if (obj2[key] == null || obj2[key] == undefined) continue
      // Check if the property is an object
      if (typeof obj1[key] !== typeof obj2[key]) {
        obj1[key] = obj2[key]
      }
      else if (key == "values") {
        obj1[key] = obj2[key]
      }
      else if (typeof obj2[key] === 'object' && obj2[key] !== null) {
        // If the property is an object, recursively merge the objects
        if (obj1[key] == null) {
          obj1[key] = obj2[key]
        } else {
          obj1[key] = this.deepMerge(obj1[key], obj2[key]);
        }
      } else {
        obj1[key] = obj2[key]
      }
    }
    return obj1;
  }

  deepDelete = function (target, pattern) {
    if (!pattern || typeof pattern !== 'object' || !target || typeof target !== 'object') return;
    for (const key in pattern) {
      if (target[key] === undefined)
        return console.log('key not found', key)
      if (pattern[key] === null) {
        continue
      } else if (pattern[key] === true) {
        // Suppression directe de la clé
        if (Array.isArray(target)) {
          target.splice(key, 1)
        } else {
          delete target[key];
        }
      } else if (typeof pattern[key] === 'object' && typeof target[key] === 'object') {
        this.deepDelete(target[key], pattern[key]);
      }
    }
  }

  logProxy = function (...v) {
    console.log(JSON.parse(JSON.stringify(v)))
  }

  isNUIImage = function (url) {
    if (!url || url == undefined) return false
    return url.includes('://')
  }

  // a length of the menu: a number in vh, or a CSS length
  cssLength = function (value) {
    return typeof value == "number" ? `${value}vh` : value
  }

  getImage = function (url) {
    if (!url || url == undefined) return ""
    if (this.isNUIImage(url))
      return url
    return `./assets/images/icons/${url}.png`
  }

  getPalette = function (palette) {
    const matches = {
      metaped_tint_generic: "metaped_tint_generic_clean",
      metaped_tint_generic_weathered: "metaped_tint_generic_clean",
      metaped_tint_generic_worn: "metaped_tint_generic_clean",
      metaped_tint_hat_clean: "metaped_tint_generic_clean",
      metaped_tint_hat_weathered: "metaped_tint_generic_clean",
      metaped_tint_hat_worn: "metaped_tint_generic_clean",
      metaped_tint_skirt_clean: "metaped_tint_generic_clean",
      metaped_tint_skirt_weathered: "metaped_tint_generic_clean",
      metaped_tint_skirt_worn: "metaped_tint_generic_clean",
      metaped_tint_combined_leather1: "metaped_tint_combined_leather",
      metaped_tint_combined_leather2: "metaped_tint_combined_leather",
      metaped_tint_combined_leather3: "metaped_tint_combined_leather",
      metaped_tint_combined_leather4: "metaped_tint_combined_leather",
      metaped_tint_combined_leather5: "metaped_tint_combined_leather",
      metaped_tint_combined_leather6: "metaped_tint_combined_leather",
      metaped_tint_horse_leather_001: "metaped_tint_horse_leather",
      metaped_tint_si_template: "metaped_tint_combined_leather",
      metaped_tint_hair1: "metaped_tint_hair",
      metaped_tint_hair2: "metaped_tint_hair",
      metaped_tint_hair_bed: "metaped_tint_hair",
      metaped_tint_mpadv_deuteranopia: "metaped_tint_mpadv",
      metaped_tint_mpadv_protanopia: "metaped_tint_mpadv",
      metaped_tint_mpadv_tritanopia: "metaped_tint_mpadv",
      ["no hash"]: "metaped_tint_generic_clean",
      ["unknown"]: "metaped_tint_generic_clean",
    }
    return matches[palette] || palette
  }
}

const instance = new API()

export default instance