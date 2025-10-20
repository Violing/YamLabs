<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="utf-8">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>{meta.title}</title>
  {meta.tags}
  {assets.meta}
  {assets.css}
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
</head>
<body class="{bodyClass}">
  <header class="v2ex-header">
    <div class="header-primary">
      <div class="container">
        <a class="brand" href="{config.relative_path}/">
          <span class="brand-name">V2EX</span>
          <span class="brand-sub">community</span>
        </a>
        <nav class="nav-primary" component="navigation/primary">
          <ul>
            <!-- BEGIN navigation -->
            <li class="{navigation.class}">
              <a href="{navigation.route}" data-navid="{navigation.navid}">{navigation.text}</a>
            </li>
            <!-- END navigation -->
          </ul>
        </nav>
        <div class="header-actions">
          <!-- IF !loggedIn -->
          <a class="action" href="{config.relative_path}/login">登录</a>
          <a class="btn btn-primary" href="{config.relative_path}/register">注册</a>
          <!-- ELSE -->
          <a class="action" href="{config.relative_path}/unread">未读提醒</a>
          <a class="action" href="{config.relative_path}/notifications">通知</a>
          <div class="user-menu" component="header/usericon" data-uid="{user.uid}">
            <!-- IMPORT partials/header/usericon.tpl -->
          </div>
          <!-- ENDIF !loggedIn -->
        </div>
      </div>
    </div>
    <div class="header-secondary">
      <div class="container">
        <form class="header-search" role="search" method="get" action="{config.relative_path}/search">
          <i class="fa fa-search" aria-hidden="true"></i>
          <input type="search" name="term" placeholder="搜索节点、主题或用户" value="">
        </form>
        <!-- IF navigation.secondary.length -->
        <nav class="nav-secondary" component="navigation/secondary">
          <ul>
            <!-- BEGIN navigation.secondary -->
            <li>
              <a href="{navigation.secondary.route}" data-navid="{navigation.secondary.navid}">{navigation.secondary.text}</a>
            </li>
            <!-- END navigation.secondary -->
          </ul>
        </nav>
        <!-- ENDIF navigation.secondary.length -->
      </div>
    </div>
  </header>
