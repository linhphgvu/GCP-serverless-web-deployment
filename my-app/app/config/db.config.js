const isSocket = process.env.DB_HOST?.startsWith("/cloudsql/");
export default {
  HOST: process.env.DB_HOST || "localhost",
  USER: process.env.DB_USER || "postgres",
  PASSWORD: process.env.DB_PASSWORD || "Passw0rd",
  DB: process.env.DB_NAME || "testdb",
  dialect: "postgres",
  PORT: Number(process.env.DB_PORT || 5432),
  pool: { max: 5, min: 0, acquire: 30000, idle: 10000 },
  dialectOptions: isSocket ? { socketPath: process.env.DB_HOST } : {},
};
