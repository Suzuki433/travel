// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"

import $ from "jquery"
window.$ = $
window.jQuery = $

// Turboのページ読み込みイベントに合わせて実行
document.addEventListener("turbo:load", () => {
  
  // 地域（地方）ボタンをクリックした時
  $(document).on('click', '.area_btn', function() {
    $('.area_overlay').show();
    $('.pref_area').show();
    var area = $(this).data('area');
    $('[data-list]').hide();
    $('[data-list="' + area + '"]').show();
  });

  // レイヤー（背景）をタップした時
  $(document).on('click', '.area_overlay', function() {
    prefReset();
  });

  // 都道府県をクリックした時
  $(document).on('click', '.pref_list [data-id]', function() {
    var id = $(this).data('id');
    if (id) {
      // Railsのルート（/tweets/matome/番号）に飛ばす
      window.location.href = '/tweets/matome/' + id;
      prefReset();
    }
  });

  // 表示リセット用の関数
  function prefReset() {
    $('[data-list]').hide();
    $('.pref_area').hide();
    $('.area_overlay').hide();
  }
});