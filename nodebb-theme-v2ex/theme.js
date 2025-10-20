'use strict';

const Theme = {};

Theme.init = async function (params) {
  const { router, middleware } = params;

  const renderAdmin = async (req, res) => {
    res.render('admin/themes/v2ex', {});
  };

  router.get('/admin/themes/v2ex', middleware.admin.buildHeader, renderAdmin);
  router.get('/api/admin/themes/v2ex', renderAdmin);
};

Theme.addAdminNavigation = async function (header) {
  header.plugins = header.plugins || [];
  header.plugins.push({
    route: '/plugins/nodebb-theme-v2ex',
    icon: 'fa-paint-brush',
    name: 'V2EX Theme'
  });
  return header;
};

module.exports = Theme;
