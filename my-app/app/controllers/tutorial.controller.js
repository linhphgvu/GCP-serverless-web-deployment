import db from "../models/index.js";

const Tutorial = db.tutorials;
const Op = db.Op;

// Create and Save a new Tutorial
export const create = async (req, res) => {
  try {
    if (!req.body.title) {
      return res.status(400).send({ message: "Content can not be empty!" });
    }

    const tutorial = await Tutorial.create({
      title: req.body.title,
      description: req.body.description,
      published: !!req.body.published
    });

    res.send(tutorial);
  } catch (err) {
    res.status(500).send({ message: err.message || "Error creating Tutorial." });
  }
};

// Retrieve all Tutorials (optional title filter)
export const findAll = async (req, res) => {
  try {
    const title = req.query.title;
    const condition = title ? { title: { [Op.like]: `%${title}%` } } : undefined;
    const data = await Tutorial.findAll({ where: condition });
    res.send(data);
  } catch (err) {
    res.status(500).send({ message: err.message || "Error retrieving tutorials." });
  }
};

// Find one by id
export const findOne = async (req, res) => {
  try {
    const data = await Tutorial.findByPk(req.params.id);
    if (!data) return res.status(404).send({ message: `Cannot find Tutorial with id=${req.params.id}.` });
    res.send(data);
  } catch (err) {
    res.status(500).send({ message: "Error retrieving Tutorial with id=" + req.params.id });
  }
};

// Update by id
export const update = async (req, res) => {
  try {
    const [count] = await Tutorial.update(req.body, { where: { id: req.params.id } });
    if (count === 1) {
      res.send({ message: "Tutorial was updated successfully." });
    } else {
      res.status(404).send({ message: `Cannot update Tutorial with id=${req.params.id}.` });
    }
  } catch (err) {
    res.status(500).send({ message: "Error updating Tutorial with id=" + req.params.id });
  }
};

// Delete one by id
export const deleteOne = async (req, res) => {
  try {
    const count = await Tutorial.destroy({ where: { id: req.params.id } });
    if (count === 1) {
      res.send({ message: "Tutorial was deleted successfully!" });
    } else {
      res.status(404).send({ message: `Cannot delete Tutorial with id=${req.params.id}.` });
    }
  } catch (err) {
    res.status(500).send({ message: "Could not delete Tutorial with id=" + req.params.id });
  }
};

// Delete all
export const deleteAll = async (_req, res) => {
  try {
    const nums = await Tutorial.destroy({ where: {}, truncate: false });
    res.send({ message: `${nums} Tutorials were deleted successfully!` });
  } catch (err) {
    res.status(500).send({ message: err.message || "Error removing all tutorials." });
  }
};

// Find all published
export const findAllPublished = async (_req, res) => {
  try {
    const data = await Tutorial.findAll({ where: { published: true } });
    res.send(data);
  } catch (err) {
    res.status(500).send({ message: err.message || "Error retrieving published tutorials." });
  }
};
