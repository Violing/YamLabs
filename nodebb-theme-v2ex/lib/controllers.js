'use strict';

const controllers = {};

controllers.renderAdminPage = async function (req, res) {
  res.render('admin/plugins/nodebb-theme-v2ex', {
    title: 'V2EX Theme',
  });
};

module.exports = controllers;
