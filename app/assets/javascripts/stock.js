// Place all the behaviors and hooks related to the matching controller here.
// All this logic will automatically be available in application.js.
document.addEventListener("turbolinks:load", function () {
    $(document).ready(function () {

        $("#inserir").click(function () {
            save_quantities_stock()
        });

    });
});

function save_quantities_stock() {
    var quantities = $("#quantities").val();
    var product_id = $("#product_id").text();

    $.ajax({
        method: "POST",
        url: '/insert/stock',
        data: {quantities: quantities, product_id: product_id}
    })
        .done(function (msg) {
            window.location.reload()
        });
}

function showmodal(product_id) {
    $("#put_stock").modal().show()
    $("#product_id").text(product_id);
}