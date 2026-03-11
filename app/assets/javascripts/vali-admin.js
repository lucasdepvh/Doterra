$(document).on("turbolinks:load", function () {
  (function () {
      "use strict";

      var treeviewMenu = $('.app-menu');

      // Toggle Sidebar
      $('[data-toggle="sidebar"]').click(function(event) {
          event.preventDefault();
          $('.app').toggleClass('sidenav-toggled');
      });

      // Activate sidebar treeview toggle
      $("[data-toggle='treeview']").click(function(event) {
          event.preventDefault();
          if(!$(this).parent().hasClass('is-expanded')) {
              setTimeout(treeviewMenu.find("[data-toggle='treeview']").parent().removeClass('is-expanded'), 3000);
          } else {
              setTimeout($(this).parent().addClass('is-expanded'), 3000);
          }
      });

      // Set initial active toggle
      $("[data-toggle='treeview.'].is-expanded").parent().toggleClass('is-expanded');

      //Activate bootstrip tooltips
      $("[data-toggle='tooltip']").tooltip();

  })();
});
