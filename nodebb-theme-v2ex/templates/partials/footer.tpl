<footer class="v2ex-footer">
  <div class="v2ex-footer__inner">
    <div class="v2ex-footer__links">
      <a href="{config.relative_path}/about">关于</a>
      <a href="{config.relative_path}/tos">使用条款</a>
      <a href="{config.relative_path}/privacy">隐私</a>
      <a href="{config.relative_path}/contact">联系</a>
      <a href="https://www.v2ex.com" rel="noopener" target="_blank">V2EX</a>
    </div>
    <div>
      <span>&copy; {config.siteTitle} · Powered by NodeBB</span>
    </div>
  </div>
</footer>
<script src="{config.relative_path}/assets/client.js?{config.cache-buster}"></script>
<!-- BEGIN scripts -->
<script src="{scripts.src}?{config.cache-buster}"></script>
<!-- END scripts -->
<!-- IF useCustomJS -->
<script>{customJS}</script>
<!-- ENDIF useCustomJS -->
