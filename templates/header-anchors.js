/**
 * Adds subtle section anchor links to h2-h4 headings on chapter pages.
 */
document.addEventListener('DOMContentLoaded', function () {
  const headings = document.querySelectorAll('#content h2, #content h3, #content h4');

  headings.forEach(function (heading) {
    if (!heading.id) return;

    const anchor = document.createElement('a');
    anchor.classList.add('header-anchor');
    anchor.href = '#' + heading.id;
    anchor.textContent = '#';
    anchor.title = 'Copy link to this section';
    anchor.setAttribute('aria-label', 'Copy link to section: ' + heading.textContent);

    anchor.addEventListener('click', function (e) {
      e.preventDefault();
      const url = window.location.href.split('#')[0] + '#' + heading.id;
      window.history.replaceState(null, '', '#' + heading.id);

      navigator.clipboard.writeText(url).then(function () {
        anchor.textContent = 'copied';
        anchor.classList.add('copied');
        setTimeout(function () {
          anchor.textContent = '#';
          anchor.classList.remove('copied');
        }, 1600);
      }).catch(function () {});
    });

    heading.appendChild(anchor);
  });
});
