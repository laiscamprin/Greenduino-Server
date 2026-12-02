const mysql = require('mysql2'); 
require('dotenv').config(); 

const pool = mysql.createPool({
    
    host: process.env.DB_HOST,
    user: process.env.DB_USER,
    password: process.env.DB_PASSWORD,
    database: process.env.DB_NAME,
    port: process.env.DB_PORT,
    ssl: {
        rejectUnauthorized: false 
    },
    waitForConnections: true, 
    connectionLimit: 10,    
    queueLimit: 0,
    enableKeepAlive: true,        
    keepAliveInitialDelay: 10000,
    connectTimeout: 10000 
    
});

pool.on('connection', function (connection) {
    connection.query("SET time_zone = '-03:00'");
});

module.exports = function() {
  return pool;
};