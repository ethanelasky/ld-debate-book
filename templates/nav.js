class NavigationDropdown extends HTMLElement {
  constructor() {
    super();

    const initialExpanded = this.getAttribute('expanded') === 'true';
    const currentPath = window.location.pathname;

    const sections = [
      {
        title: 'Foundations',
        items: [
          { href: '/c/00-preface.html', label: 'Preface & Introduction' },
          { href: '/c/01-ground-rules.html', label: '1. The Ground Rules' }
        ]
      },
      {
        title: 'Part I: Form',
        items: [
          { href: '/c/02-delivery.html', label: '2. Charisma & Sound' },
          { href: '/c/03-organization.html', label: '3. Organization' }
        ]
      },
      {
        title: 'Part II: Argumentation',
        items: [
          { href: '/c/04-arguments.html', label: '4. Arguments' },
          { href: '/c/05-disadvantage.html', label: '5. The Disadvantage' },
          { href: '/c/06-affirmative.html', label: '6. Affirming' },
          { href: '/c/07-counterplan.html', label: '7. The Counterplan' },
          { href: '/c/08-topicality-and-theory.html', label: '8. Topicality & Theory' },
          { href: '/c/09-kritik.html', label: '9. The Kritik' }
        ]
      },
      {
        title: 'Part III: Research & Resolution',
        items: [
          { href: '/c/10-research.html', label: '10. Research' },
          { href: '/c/11-argument-resolution.html', label: '11. Argument Resolution' }
        ]
      },
      {
        title: 'Part IV: Strategy & Mastery',
        items: [
          { href: '/c/12-games-of-debate.html', label: '12. The Three Games of Debate' },
          { href: '/c/13-strategy.html', label: '13. Strategy' },
          { href: '/c/14-mastery.html', label: '14. Conclusion, Goals & Intuition' }
        ]
      },
      {
        title: 'Reference',
        items: [
          { href: '/c/15-glossary.html', label: 'Glossary' }
        ]
      }
    ];

    const sectionsHtml = sections.map(section => {
      const itemsHtml = section.items.map(item => {
        const isActive = currentPath === item.href || currentPath.endsWith(item.href);
        return `<li><a href="${item.href}"${isActive ? ' class="active" aria-current="page"' : ''}>${item.label}</a></li>`;
      }).join('');

      return `
        <div class="nav-section">
          <h3>${section.title}</h3>
          <ul>${itemsHtml}</ul>
        </div>
      `;
    }).join('');

    this.innerHTML = `
      <div>
        <button class="dropdown-button" type="button" aria-expanded="${initialExpanded}">
          <span><strong>Navigation</strong></span>
          <svg class="chevron" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true">
            <path d="M19 9l-7 7-7-7" stroke-linecap="round" stroke-linejoin="round"/>
          </svg>
        </button>
        <div class="dropdown-content${initialExpanded ? ' open' : ''}">
          <nav class="chapter-nav" aria-label="Book chapters">
            ${sectionsHtml}
          </nav>
          <div class="nav-footer-bar">
            <a href="/">Home</a>
            <a href="/book.pdf">PDF</a>
            <a href="/book.epub">EPUB</a>
            <a href="https://github.com/ethanelasky/ld-debate-book" target="_blank" rel="noopener">GitHub</a>
          </div>
        </div>
      </div>
    `;

    const button = this.querySelector('.dropdown-button');
    const content = this.querySelector('.dropdown-content');

    button.addEventListener('click', () => {
      const isExpanded = button.getAttribute('aria-expanded') === 'true';
      button.setAttribute('aria-expanded', String(!isExpanded));
      content.classList.toggle('open');
    });

    this.addEventListener('keydown', (event) => {
      if (event.key === 'Escape' && button.getAttribute('aria-expanded') === 'true') {
        button.setAttribute('aria-expanded', 'false');
        content.classList.remove('open');
        button.focus();
      }
    });
  }

  static get observedAttributes() {
    return ['expanded'];
  }

  attributeChangedCallback(name, oldValue, newValue) {
    if (name === 'expanded') {
      const button = this.querySelector('.dropdown-button');
      const content = this.querySelector('.dropdown-content');
      const isExpanded = newValue === 'true';

      if (button && content) {
        button.setAttribute('aria-expanded', String(isExpanded));
        content.classList.toggle('open', isExpanded);
      }
    }
  }
}

if (!customElements.get('navigation-dropdown')) {
  customElements.define('navigation-dropdown', NavigationDropdown);
}
