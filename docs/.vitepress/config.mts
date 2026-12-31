import { defineConfig } from 'vitepress'
import type MarkdownIt from 'markdown-it'

const description = 'Documentation for the Dresser GameMaker library. Setup instructions, usage examples and full API coverage.'

export default defineConfig({
  base: '/Dresser/',
  cleanUrls: true,
  lastUpdated: true,

  title: 'Dresser',
  description: 'Dresser Documentation',
  head: [
    // Embeds
    ['meta', { property: 'og:title', content: 'Dresser Documentation' }],
    ['meta', { property: 'og:description', content: description }],
    ['meta', { property: 'og:type', content: 'website' }],
    ['meta', { property: 'og:url', content: 'https://glebtsereteli.github.io/Dresser/' }],
    ['meta', { name: 'twitter:card', content: 'summary' }],
    ['meta', { name: 'twitter:title', content: 'Dresser Documentation' }],
    ['meta', { name: 'twitter:description', content: description }],
  ],

  themeConfig: {
    search: {
      provider: 'local'
    },

    nav: [
      {
        text: 'Guide',
        items: [
          { text: 'What is Dresser?', link: '/home/whatIsIt' },
          { text: 'Getting Started', link: '/home/gettingStarted' },
          { text: 'Concepts', link: '/home/concepts' },
          { text: 'FAQ', link: '/home/faq' },
        ]
      },
      {
        text: 'API',
        activeMatch: '^/api/',
        items: [
          { text: 'Overview', link: '/api/overview' },
          { text: 'Setup', link: '/api/setup' },
          { text: 'Dresser', link: '/api/dresser' },
          { text: 'Dresser4/8Dir', link: '/api/dresserDir' },
          { text: 'Direction Macros', link: '/api/macros' },
          { text: 'Config', link: '/api/config' },
        ]
      },
    ],

    outline: [2, 3],
    sidebar: [
      {
        text: '🏡 Home',
        items: [
          { text: 'What is Dresser?', link: '/home/whatIsIt' },
          { text: 'Getting Started', link: '/home/gettingStarted' },
          { text: 'Concepts', link: '/home/concepts' },
          { text: 'FAQ', link: '/home/faq' },
        ]
      },
      {
        text: '💻 API',
        link: '/api/overview',
        items: [
          { text: 'Setup', link: '/api/setup' },
          { text: 'Dresser', link: '/api/dresser' },
          { text: 'Dresser4/8Dir', link: '/api/dresserDir' },
          { text: 'Direction Macros', link: '/api/macros' },
          { text: 'Config', link: '/api/config' },
        ]
      },
    ],

    socialLinks: [
      { icon: 'github', link: 'https://github.com/glebtsereteli/Dresser' },
      // {
      //   icon: {
      //     svg: `<svg xmlns="http://www.w3.org/2000/svg" height="235.452" width="261.728" viewBox="0 0 245.37069 220.73612"><path d="M31.99 1.365C21.287 7.72.2 31.945 0 38.298v10.516C0 62.144 12.46 73.86 23.773 73.86c13.584 0 24.902-11.258 24.903-24.62 0 13.362 10.93 24.62 24.515 24.62 13.586 0 24.165-11.258 24.165-24.62 0 13.362 11.622 24.62 25.207 24.62h.246c13.586 0 25.208-11.258 25.208-24.62 0 13.362 10.58 24.62 24.164 24.62 13.585 0 24.515-11.258 24.515-24.62 0 13.362 11.32 24.62 24.903 24.62 11.313 0 23.773-11.714 23.773-25.046V38.298c-.2-6.354-21.287-30.58-31.988-36.933C180.118.197 157.056-.005 122.685 0c-34.37.003-81.228.54-90.697 1.365zm65.194 66.217a28.025 28.025 0 0 1-4.78 6.155c-5.128 5.014-12.157 8.122-19.906 8.122a28.482 28.482 0 0 1-19.948-8.126c-1.858-1.82-3.27-3.766-4.563-6.032l-.006.004c-1.292 2.27-3.092 4.215-4.954 6.037a28.5 28.5 0 0 1-19.948 8.12c-.934 0-1.906-.258-2.692-.528-1.092 11.372-1.553 22.24-1.716 30.164l-.002.045c-.02 4.024-.04 7.333-.06 11.93.21 23.86-2.363 77.334 10.52 90.473 19.964 4.655 56.7 6.775 93.555 6.788h.006c36.854-.013 73.59-2.133 93.554-6.788 12.883-13.14 10.31-66.614 10.52-90.474-.022-4.596-.04-7.905-.06-11.93l-.003-.045c-.162-7.926-.623-18.793-1.715-30.165-.786.27-1.757.528-2.692.528a28.5 28.5 0 0 1-19.948-8.12c-1.862-1.822-3.662-3.766-4.955-6.037l-.006-.004c-1.294 2.266-2.705 4.213-4.563 6.032a28.48 28.48 0 0 1-19.947 8.125c-7.748 0-14.778-3.11-19.906-8.123a28.025 28.025 0 0 1-4.78-6.155 27.99 27.99 0 0 1-4.736 6.155 28.49 28.49 0 0 1-19.95 8.124c-.27 0-.54-.012-.81-.02h-.007c-.27.008-.54.02-.813.02a28.49 28.49 0 0 1-19.95-8.123 27.992 27.992 0 0 1-4.736-6.155zm-20.486 26.49l-.002.01h.015c8.113.017 15.32 0 24.25 9.746 7.028-.737 14.372-1.105 21.722-1.094h.006c7.35-.01 14.694.357 21.723 1.094 8.93-9.747 16.137-9.73 24.25-9.746h.014l-.002-.01c3.833 0 19.166 0 29.85 30.007L210 165.244c8.504 30.624-2.723 31.373-16.727 31.4-20.768-.773-32.267-15.855-32.267-30.935-11.496 1.884-24.907 2.826-38.318 2.827h-.006c-13.412 0-26.823-.943-38.318-2.827 0 15.08-11.5 30.162-32.267 30.935-14.004-.027-25.23-.775-16.726-31.4L46.85 124.08c10.684-30.007 26.017-30.007 29.85-30.007zm45.985 23.582v.006c-.02.02-21.863 20.08-25.79 27.215l14.304-.573v12.474c0 .584 5.74.346 11.486.08h.006c5.744.266 11.485.504 11.485-.08v-12.474l14.304.573c-3.928-7.135-25.79-27.215-25.79-27.215v-.006l-.003.002z" fill="currentColor"/></svg>`,
      //   },
      //   link: 'https://glebtsereteli.itch.io/',
      // },
      { icon: 'discord', link: 'https://discord.gg/gamemakerkitchen' },
      { icon: 'twitter', link: 'https://x.com/glebtsereteli' },
      { icon: 'bluesky', link: 'https://bsky.app/profile/glebtsereteli.bsky.social' },
    ],

    footer: {
      message: 'Released under the <a href="https://github.com/glebtsereteli/Dresser/blob/main/LICENSE">MIT License</a>. Built with <a href="https://vitepress.dev/">VitePress</a>.',
      copyright: 'Copyright © 2026 <a href="https://github.com/glebtsereteli">Gleb Tsereteli</a>'
    },

    lastUpdated: {
      text: 'Last modified on',
      formatOptions: {
        dateStyle: 'long',
        timeStyle: 'short'
      }
    },
  },

  markdown: {
    languageAlias: { gml: 'js' },
    config: (md: MarkdownIt) => {
      const shortcuts: Record<string, string> = {
        // GameMaker types
        'Real': 'https://manual.gamemaker.io/lts/en/GameMaker_Language/GML_Overview/Data_Types.htm',
        'String': 'https://manual.gamemaker.io/lts/en/GameMaker_Language/GML_Reference/Strings/Strings.htm',
        'Strings': 'https://manual.gamemaker.io/lts/en/GameMaker_Language/GML_Reference/Strings/Strings.htm',
        'Array': 'https://manual.gamemaker.io/lts/en/GameMaker_Language/GML_Overview/Arrays.htm',
        'Struct': 'https://manual.gamemaker.io/lts/en/GameMaker_Language/GML_Overview/Structs.htm',
        'Function': 'https://manual.gamemaker.io/lts/en/GameMaker_Language/GML_Overview/Script_Functions.htm',
        'Undefined': 'https://manual.gamemaker.io/lts/en/GameMaker_Language/GML_Overview/Data_Types.htm',
        'Asset.GMSprite': 'https://manual.gamemaker.io/lts/en/GameMaker_Language/GML_Reference/Asset_Management/Sprites/Sprites.htm',

        // Home
        'Getting Started': '/home/gettingStarted',
        'Installation': '/home/gettingStarted#installation',
        'FAQ': '/home/faq',
        'New Issue': 'https://github.com/glebtsereteli/Dresser/issues/new',

        // Concepts
        'Concepts': '/home/concepts',
        'Entity': '/home/concepts#entity',
        'Entities': '/home/concepts#entity',
        'State': '/home/concepts#state',
        'States': '/home/concepts#state',
        'Direction': '/home/concepts#direction',
        'Directions': '/home/concepts#direction',

        // Setup
        'API Overview': '/api/overview',
        'Setup': '/api/setup',
        'DresserSetFormat()': '/api/setup#dressersetformat',
        'DresserSetFormatDir()': '/api/setup#dressersetformatdir',
        'DresserSet4DirNames()': '/api/setup#dresserset4dirnames',
        'DresserSet8DirNames()': '/api/setup#dresserset8dirnames',
        'DresserSetFallback()': '/api/setup#dressersetfallback',

        // Classes
        'Dresser': '/api/dresser',
        'Dresser4Dir': '/api/dresserDir#constructors',
        'Dresser8Dir': '/api/dresserDir#constructors',
        '.GetFromAngle()': '/api/dresserDir#getfromangle',

        // Macros
        'Direction Macros': '/api/macros',
        'Config': '/api/config',
        'DRESSER_LOG_ENABLED': '/api/config#dresser-log-enabled',
        'DRESSER_MISSING_LOG': '/api/config#dresser-missing-log',
        'DRESSER_MISSING_POPUP': '/api/config#dresser-missing-popup',
      }

      md.inline.ruler.before('link', 'shortcuts', (state, silent) => {
        for (const key in shortcuts) {
          const tokenText = `:${key}:`
          if (state.src.startsWith(tokenText, state.pos)) {
            if (!silent) {
              const token = state.push('link_open', 'a', 1)
              token.attrs = [['href', shortcuts[key]]]
              state.push('text', '', 0).content = key
              state.push('link_close', 'a', -1)
            }
            state.pos += tokenText.length
            return true
          }
        }
        return false
      })

      md.core.ruler.push("emoji_lines", (state) => {
        const classes = {
          "ℹ️": "info-line",
          "⚠️": "warning-line",
        };
        const tokens = state.tokens;
        for (let i = 1; i < tokens.length; i++) {
          const paragraph = tokens[i - 1];
          if (paragraph.type !== "paragraph_open") {
            continue;
          }

          const emoji = Object.keys(classes).find((key) => tokens[i].content.startsWith(key));
          if (!emoji) {
            continue;
          }

          const item = tokens[i - 2];
          const target = item?.type === "list_item_open" ? item : paragraph;
          target.attrJoin("class", classes[emoji]);
        }
      });
    }
  },
})
