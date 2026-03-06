<div id="MyQRCodeWidget_${instanceId}" class="super-widget wcm-widget-class" data-params="MyQRCodeWidget.instance()">
    
    <style>
        /* Aplicando seu Estilo Moderno */
        .modern-setup-container {
            background: #ffffff;
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
            border: 1px solid #eee;
            overflow: hidden;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 15px auto;
            max-width: 500px;
        }

        .modern-header {
            background: linear-gradient(90deg, #2c3e50 0%, #34495e 100%);
            padding: 20px 25px;
            display: flex;
            align-items: center;
            color: white;
        }

        .icon-box {
            background: rgba(255, 255, 255, 0.15);
            width: 45px;
            height: 45px;
            border-radius: 10px;
            display: flex;
            justify-content: center;
            align-items: center;
            margin-right: 15px;
        }

        .title-box h2 {
            margin: 0;
            font-size: 16px;
            font-weight: 600;
            letter-spacing: 0.5px;
        }

        .modern-body {
            padding: 25px;
        }

        .input-wrapper label {
            display: block;
            font-size: 11px;
            text-transform: uppercase;
            font-weight: 700;
            color: #94a3b8;
            margin-bottom: 8px;
            letter-spacing: 1px;
        }

        .input-container {
            display: flex;
            align-items: center;
            background: #f8fafc;
            border: 2px solid #e2e8f0;
            border-radius: 8px;
            padding: 0 15px;
            transition: all 0.3s ease;
        }

        .input-container:focus-within {
            border-color: #3498db;
            background: #fff;
            box-shadow: 0 0 0 4px rgba(52, 152, 219, 0.1);
        }

        .input-container input {
            border: none !important;
            background: transparent !important;
            box-shadow: none !important;
            height: 45px;
            width: 100%;
            color: #1e293b;
            font-size: 14px;
            outline: none;
        }

        .btn-modern-action {
            width: 100%;
            height: 48px;
            margin-top: 20px;
            background: #e74c3c;
            color: white;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 10px;
            transition: all 0.3s ease;
            cursor: pointer;
        }

        .btn-modern-action:hover {
            background: #c0392b;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(231, 76, 60, 0.4);
        }

        /* Area de Renderização */
        .qr-display-zone {
            margin-top: 25px;
            padding: 20px;
            background: #fcfcfc;
            border-radius: 10px;
            border: 1px dashed #cbd5e1;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        .btn-download {
            background: #27ae60 !important;
            margin-top: 15px;
        }
        .btn-download:hover {
            background: #219150 !important;
            box-shadow: 0 5px 15px rgba(39, 174, 96, 0.4);
        }
    </style>

    <div class="modern-setup-container">
        <div class="modern-header">
            <div class="icon-box">
                <i class="fluigicon fluigicon-qrcode icon-md"></i>
            </div>
            <div class="title-box">
                <h2>Gerador Inteligente</h2>
                <p>Crie códigos QR instantaneamente</p>
            </div>
        </div>

        <div class="modern-body">
            <div class="input-wrapper">
                <label>URL ou Conteúdo do Código</label>
                <div class="input-container">
                    <i class="fluigicon fluigicon-cloud-link icon-sm"></i>
                    <input type="text" class="js-link-input" placeholder="https://exemplo.com.br">
                </div>
            </div>

            <button class="btn-modern-action" data-generate-qr>
                <i class="fluigicon fluigicon-play icon-sm"></i> Gerar QR Code
            </button>

            <div class="qr-display-zone">
                <div class="js-qrcode-render" style="display: none; background: #fff; padding: 10px; border-radius: 5px;"></div>
                
                <div class="js-empty-state" style="color: #94a3b8; font-size: 13px; text-align: center;">
                    <p>A visualização aparecerá aqui</p>
                </div>

                <div class="js-actions" style="display: none; width: 100%;">
                    <button class="btn-modern-action btn-download" data-download-qr>
                        <i class="fluigicon fluigicon-download icon-sm"></i> Baixar Arquivo PNG
                    </button>
                </div>
            </div>
        </div>
    </div>

    <script type="text/javascript" src="https://cdnjs.cloudflare.com/ajax/libs/qrcodejs/1.0.0/qrcode.min.js"></script>
</div>