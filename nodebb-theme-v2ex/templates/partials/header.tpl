<header class="v2ex-header">
  <div class="v2ex-header__inner">
    <a class="v2ex-header__logo" href="{config.relative_path}/">
      <span>{config.siteTitle}</span>
    </a>
    <nav class="v2ex-header__nav">
      <ul>
        <!-- BEGIN navigation -->
        <li class="<!-- IF navigation.selected -->active<!-- ENDIF navigation.selected -->">
          <a href="{config.relative_path}{navigation.route}">{navigation.text}</a>
        </li>
        <!-- END navigation -->
      </ul>
    </nav>
    <div class="v2ex-header__actions">
      <form class="hidden-xs" action="{config.relative_path}/search" method="get">
        <input class="form-control input-sm" type="text" name="term" placeholder="搜索话题">
      </form>
      <!-- IF loggedIn -->
      <a class="v2ex-header__avatar" href="{config.relative_path}/user/{user.userslug}">
        <!-- IF user.picture -->
        <img src="{user.picture}" alt="{user.username}">
        <!-- ELSE -->
        <span class="avatar avatar-placeholder">{user.username}</span>
        <!-- ENDIF user.picture -->
      </a>
      <!-- ELSE -->
      <a class="v2ex-header__button" href="{config.relative_path}/login">登录</a>
      <a class="v2ex-header__button v2ex-header__button--primary" href="{config.relative_path}/register">注册</a>
      <!-- ENDIF loggedIn -->
    </div>
  </div>
</header>
