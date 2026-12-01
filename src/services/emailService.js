const nodemailer = require('nodemailer');
const ejs = require('ejs');
const path = require('path');

async function enviarBoasVindas(email, nome) {
    const { SMTP_USER, SMTP_PASS } = process.env;
    if (!SMTP_USER || !SMTP_PASS) {
        console.warn('E-mail de boas-vindas pendente de configuração SMTP.');
        return;
    }
    const transporter = nodemailer.createTransport({
        host: 'contato.greenduino@gmail.com',
        port: 587,
        secure: false,
        requireTLS: true,
        auth: { user: SMTP_USER, pass: SMTP_PASS }
    });
    const template = path.join(__dirname, '../views/emails/boas-vindas.ejs');
    const mensagem = 'Sua conta está pronta. Entre no Greenduino, cadastre sua planta e informe o token da estufa. No painel, você poderá acompanhar a umidade, a temperatura e o uso da bomba.';
    await transporter.sendMail({
        from: { name: 'Greenduino', address: SMTP_USER },
        to: { address: email },
        subject: 'Boas-vindas ao Greenduino!',
        text: `Olá, ${nome}!\n\n${mensagem}\n\nEquipe Greenduino`,
        html: await ejs.renderFile(template, { nome, mensagem }),
        attachments: [{
            filename: 'boas-vindas.jpg',
            path: path.join(__dirname, '../views/emails/boas-vindas.jpg'),
            cid: 'boas-vindas@greenduino',
            contentDisposition: 'inline'
        }]
    });
}

module.exports = { enviarBoasVindas };
