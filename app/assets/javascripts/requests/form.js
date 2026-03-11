$(function () {
    $("#request_category_id").change(function () {
        id = $(this).val();
        url = $(this).data("url").replace("id", id);

        $.get(url)
            .done(function (products) {
                request_product_id = $("#request_product_id");

                request_product_id.empty();

                request_product_id.prop("disabled", false);

                request_product_id.append('<option></option>');

                products.forEach(function (product) {
                    request_product_id.append($('<option>', {
                        value: product.id,
                        text: product.name
                    }));
                });
            })
            .fail(function (jqXHR, textStatus, msg) {
                console.log(jqXHR, textStatus, msg);
            });
    });
});
