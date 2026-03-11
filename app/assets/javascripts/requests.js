// Place all the behaviors and hooks related to the matching controller here.
// All this logic will automatically be available in application.js.
document.addEventListener("turbolinks:load", function () {
    $(document).ready(function () {
        $('.form-group').on('input', '.prc', function () {
            var totalSum = 0;
            var quant = $('.quanti').val();
            $('.form-group .prc').each(function () {
                var inputVal = $(this).val();
                if ($.isNumeric(inputVal)) {
                    totalSum += parseFloat(inputVal);
                }
            });
            $('#result').text(totalSum * quant);
        });
    });
});

