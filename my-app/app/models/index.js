// app/models/index.js
import dbConfig from "../config/db.config.js";
import { Sequelize, DataTypes, Op } from "sequelize";
import TutorialModel from "./tutorial.model.js";

// Initialize Sequelize once
const sequelize = new Sequelize(dbConfig.DB, dbConfig.USER, dbConfig.PASSWORD, {
  host: dbConfig.HOST,
  dialect: dbConfig.dialect,
  port: dbConfig.PORT,
  pool: dbConfig.pool,
  logging: false,
});

// Build the db object
const db = {};
db.Sequelize = Sequelize;
db.Op = Op;
db.sequelize = sequelize;

// Register models
db.tutorials = TutorialModel(sequelize, DataTypes);

export default db;

