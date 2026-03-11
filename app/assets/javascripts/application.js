//= require rails-ujs
//= require activestorage
//= require autocomplete_zipcode
//= require turbolinks

function setupMaskMoney() {
    $('.money').each(function() {
        $(this).maskMoney({prefix:'R$ ', thousands:'.', decimal:',', allowZero: true});

        if(/\d\.\d$/.test($(this).val())) {
            $(this).val($(this).val().concat("0"));
        }

        if ($(this).val() != "") {
            $(this).maskMoney('mask');
        }
    });
}


document.addEventListener("turbolinks:load", function () {
    $(document).ready(function () {

        $('.select2').each(function() {
            $(this).select2({placeholder: $(this).attr('placeholder')});
        });

        $('.collapse').collapse();

        var treeviewMenu = $('.app-menu');

        // Toggle Sidebar
        $('.datetime').datepicker({
            format: 'dd/mm/yyyy',
            language: 'pt-BR',
            todayHighlight: true,
            autoclose: true,
            showOptions: { direction: "down" }
          });



        // Activate sidebar treeview toggle
        $("[data-toggle='treeview']").click(function (event) {
            event.preventDefault();
            if (!$(this).parent().hasClass('is-expanded')) {
                treeviewMenu.find("[data-toggle='treeview']").parent().removeClass('is-expanded');
            }
            $(this).parent().toggleClass('is-expanded');
        });
        // Set initial active toggle
        $("[data-toggle='treeview.'].is-expanded").parent().toggleClass('is-expanded');

        //Activate bootstrip tooltips
        $("[data-toggle='tooltip']").tooltip();
        $(document).ready(function () {
            $('.date').mask('00/00/0000');
            $('.time').mask('00:00:00');
            $('.date_time').mask('00/00/0000 00:00:00');
            $('.cep').mask('00000-000');
            $('.phone').mask('0000-0000');
            $('.phone_with_ddd').mask('(00) 00000-0000');
            $('.phone_us').mask('(000) 000-0000');
            $('.mixed').mask('AAA 000-S0S');
            $('.cpf').mask('000.000.000-00', {
                reverse: true
            });
            $('.cnpj').mask('00.000.000/0000-00', {
                reverse: true
            });

            setupMaskMoney();





            $('.collapse').collapse();
            $('.dropdown').on('show.bs.dropdown', function (e) {
                $(this).find('.dropdown-menu').first().stop(true, true).slideDown(300);
            });
            $('.dropdown').on('hide.bs.dropdown', function (e) {
                $(this).find('.dropdown-menu').first().stop(true, true).slideUp(300);
            });
            $("#menu-toggle").click(function (e) {
                e.preventDefault();
                var elem = document.getElementById("sidebar-wrapper");
                left = window.getComputedStyle(elem, null).getPropertyValue("left");
                if (left == "200px") {
                    document.getElementsByClassName("sidebar-toggle")[0].style.left = "-200px";
                } else if (left == "-200px") {
                    document.getElementsByClassName("sidebar-toggle")[0].style.left = "200px";
                }
            });
        });
    });
});
