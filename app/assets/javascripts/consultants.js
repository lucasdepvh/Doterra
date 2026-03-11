// Place all the behaviors and hooks related to the matching controller here.
// All this logic will automatically be available in application.js.
document.addEventListener("turbolinks:load", function () {
//     $(document).ready(function () {
//         //cdn.jsdelivr.net/npm/alertifyjs@1.11.2/build/alertify.min.js
//         modal.setContent('<h1>Àpos o cadastro, a equipe ira entra em contato para dar continuidade.</h1><h5 class="text-center">O limite de consultores é 20 por diretor(a)</h5>');
//         modal.addFooterBtn('Fechar', 'btn btn-primary', function() {
//             modal.close();
//         });
//         modal.open();
//         $(".tingle-modal__close").css("display","none")
// });
});

var modal = new tingle.modal({
    footer: true,
    onOpen: function() {
    },
    onClose: function() {
    },
    beforeClose: function() {
        // here's goes some logic
        // e.g. save content before closing the modal
        return true; // close the modal
        return false; // nothing happens
    }
});

var agreed = false; //has to be global
$("something").dialog({
    buttons: {
        'Apply': function () {
            agreed = true;
            $(this).dialog("close");
        }
    },
    beforeClose: function () {
        return agreed;
    }
});