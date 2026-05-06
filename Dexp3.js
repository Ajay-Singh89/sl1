use collegeDB;

/* 2️⃣ CREATE COLLECTION */
db.createCollection("students");

/* ============================================================
   🔸 3️⃣ INSERT DOCUMENTS (CREATE Operation)
   ============================================================ */

/* ➤ Insert ONE document */
db.students.insertOne({
    _id: 1,
    name: "Riya",
    age: 20,
    department: "CS",
    marks: 85,
    city: "Mumbai"
});

/* ➤ Insert MANY documents */
db.students.insertMany([
    { _id: 2, name: "Arjun", age: 21, department: "IT", marks: 75, city: "Pune" },
    { _id: 3, name: "Meena", age: 22, department: "CS", marks: 92, city: "Delhi" },
    { _id: 4, name: "Kiran", age: 23, department: "Mech", marks: 65, city: "Chennai" },
    { _id: 5, name: "Rohit", age: 20, department: "IT", marks: 80, city: "Pune" }
]);

/* ============================================================
   🔸 4️⃣ READ DOCUMENTS (READ Operation)
   ============================================================ */

/* ➤ Display all records */
db.students.find();

/* ➤ Display specific fields */
db.students.find({}, { name: 1, department: 1, _id: 0 });

/* ➤ Apply conditions */
db.students.find({ department: "CS" });

/* ➤ Comparison operators: $gt, $lt, $gte, $lte */
db.students.find({ marks: { $gt: 80 } });       // greater than 80
db.students.find({ age: { $lte: 21 } });        // less than or equal to 21

/* ➤ Logical operators: $and, $or, $not, $nor */
db.students.find({ $and: [ { department: "IT" }, { marks: { $gt: 70 } } ] });
db.students.find({ $or: [ { city: "Pune" }, { city: "Mumbai" } ] });
db.students.find({ marks: { $not: { $lt: 70 } } });
db.students.find({ $nor: [ { department: "CS" }, { department: "IT" } ] });

/* ➤ Sorting results */
db.students.find().sort({ marks: -1 });  // descending order

/* ➤ Limit results */
db.students.find().limit(3);

/* ============================================================
   🔸 5️⃣ UPDATE DOCUMENTS (UPDATE Operation)
   ============================================================ */

/* ➤ Update one record */
db.students.updateOne(
    { name: "Arjun" },
    { $set: { marks: 82, city: "Hyderabad" } }
);

/* ➤ Update many records */
db.students.updateMany(
    { department: "IT" },
    { $inc: { marks: 3 } }    // increase marks by 3
);

/* ➤ Replace an entire document */
db.students.replaceOne(
    { _id: 4 },
    { _id: 4, name: "Kiran", age: 23, department: "Mechanical", marks: 70, city: "Chennai" }
);

/* ============================================================
   🔸 6️⃣ SAVE METHOD (INSERT or UPDATE)
   ============================================================ */

/* ➤ save() inserts a new document or updates if _id exists */
db.students.save({
    _id: 6,
    name: "Priya",
    age: 21,
    department: "Civil",
    marks: 77,
    city: "Bangalore"
});

/* Update using save() (will replace entire document for _id=2) */
db.students.save({
    _id: 2,
    name: "Arjun",
    age: 22,
    department: "IT",
    marks: 85,
    city: "Pune"
});

/* ============================================================
   🔸 7️⃣ DELETE DOCUMENTS (DELETE Operation)
   ============================================================ */

/* ➤ Delete one record */
db.students.deleteOne({ name: "Riya" });

/* ➤ Delete many records */
db.students.deleteMany({ marks: { $lt: 70 } });

/* ➤ Drop entire collection */
db.students.drop();

/* ============================================================
   🔸 8️⃣ ADDITIONAL QUERIES (Optional)
   ============================================================ */

/* ➤ Count documents */
db.students.countDocuments();

/* ➤ Distinct departments */
db.students.distinct("department");

/* ➤ Aggregation example: average marks by department */
db.students.aggregate([
    { $group: { _id: "$department", avgMarks: { $avg: "$marks" } } }
]);