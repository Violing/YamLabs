<!DOCTYPE html>
<html lang="{config.userLang}" data-dir="{config.direction}">
<head>
  <!-- IMPORT partials/head.tpl -->
</head>
<body class="v2ex-skin {bodyClass}">
  <a class="skip-link" href="#content">跳转到内容</a>
  <!-- IMPORT partials/header.tpl -->
  <div class="v2ex-page<!-- IF !widgets.sidebar.length --> no-sidebar<!-- ENDIF !widgets.sidebar.length -->">
    <main id="content" class="v2ex-main">
      {body}
    </main>
    <!-- IF widgets.sidebar.length -->
    <aside class="v2ex-sidebar">
      <!-- BEGIN widgets.sidebar -->
      {widgets.sidebar.html}
      <!-- END widgets.sidebar -->
    </aside>
    <!-- ENDIF widgets.sidebar.length -->
  </div>
  <!-- IMPORT partials/footer.tpl -->
</body>
</html>
