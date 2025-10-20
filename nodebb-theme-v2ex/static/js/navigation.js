'use strict';

(function () {
  const body = document.body;
  const header = document.querySelector('.v2ex-header');
  if (!header) {
    return;
  }

  const mobileToggle = document.createElement('button');
  mobileToggle.type = 'button';
  mobileToggle.className = 'nav-mobile-toggle';
  mobileToggle.innerHTML = '<span></span><span></span><span></span>';

  const primaryNav = header.querySelector('.nav-primary ul');
  if (primaryNav) {
    header.querySelector('.header-primary .container').insertBefore(mobileToggle, primaryNav);

    mobileToggle.addEventListener('click', () => {
      body.classList.toggle('nav-open');
    });
  }
})();
