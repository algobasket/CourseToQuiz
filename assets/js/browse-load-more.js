(function () {
  var ROWS_PER_PAGE = 6;

  function columnCount() {
    if (window.matchMedia('(min-width: 1200px)').matches) {
      return 3;
    }
    if (window.matchMedia('(min-width: 576px)').matches) {
      return 2;
    }
    return 1;
  }

  function initGrid(grid) {
    var wrap = grid.parentElement.querySelector('.browse-loadmore-wrap');
    var button = wrap ? wrap.querySelector('.browse-loadmore-btn') : null;
    var items = Array.prototype.slice.call(grid.querySelectorAll('.browse-loadmore-item'));
    var visibleRows = ROWS_PER_PAGE;

    if (!items.length || !wrap || !button) {
      return;
    }

    function apply() {
      var limit = visibleRows * columnCount();
      items.forEach(function (item, index) {
        item.classList.toggle('browse-loadmore-item--hidden', index >= limit);
      });
      wrap.hidden = limit >= items.length;
    }

    button.addEventListener('click', function () {
      visibleRows += ROWS_PER_PAGE;
      apply();
    });

    window.addEventListener('resize', apply);
    apply();
  }

  document.querySelectorAll('.browse-card-grid').forEach(initGrid);
})();
