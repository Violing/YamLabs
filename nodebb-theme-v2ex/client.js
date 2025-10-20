'use strict';

function applySkin() {
  document.body.classList.add('v2ex-theme');
}

$(document).ready(applySkin);
$(window).on('action:ajaxify.end', applySkin);
