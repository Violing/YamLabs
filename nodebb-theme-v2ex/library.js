'use strict';

const controllers = require('./lib/controllers');

const Theme = {};

Theme.init = async function (params) {
  const { router, middleware } = params;

  router.get('/admin/plugins/nodebb-theme-v2ex', middleware.admin.buildHeader, controllers.renderAdminPage);
  router.get('/api/admin/plugins/nodebb-theme-v2ex', controllers.renderAdminPage);
};

module.exports = Theme;
