var MyQRCodeWidget = SuperWidget.extend({
    instanceId: null,

    init: function() {
        this.instanceId = this.id;
    },

    bindings: {
        local: {
            'generate-qr': ['click_generateQR'],
            'download-qr': ['click_downloadQR']
        }
    },

    generateQR: function() {
        var $widget = $(this.DOM);
        var $input = $widget.find('.js-link-input');
        var $renderArea = $widget.find('.js-qrcode-render');
        var $actions = $widget.find('.js-actions');
        var $empty = $widget.find('.js-empty-state');

        var link = ($input.val() || "").trim();

        if (link === "") {
            FLUIGC.toast({ title: 'Atenção:', message: 'Por favor, insira um conteúdo válido.', type: 'warning' });
            return;
        }

        var renderElement = $renderArea[0];
        renderElement.innerHTML = "";
        
        if (typeof QRCode !== "undefined") {
            new QRCode(renderElement, {
                text: link,
                width: 200,
                height: 200,
                colorDark: "#2c3e50",
                colorLight: "#ffffff",
                correctLevel: QRCode.CorrectLevel.H
            });

            $empty.hide();
            $renderArea.fadeIn();
            $actions.fadeIn();
        } else {
            FLUIGC.toast({ title: 'Erro:', message: 'O motor de geração (JS) não foi carregado.', type: 'danger' });
        }
    },

    downloadQR: function() {
        var canvas = $(this.DOM).find('.js-qrcode-render canvas')[0];
        if (canvas) {
            var image = canvas.toDataURL("image/png");
            var link = document.createElement('a');
            link.download = 'qrcode_fluig.png';
            link.href = image;
            link.click();
        }
    }
});