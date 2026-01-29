# Hospital Database System (Oracle APEX & Data Modeler)

Αυτό το project αφορά τον ολοκληρωμένο σχεδιασμό και την υλοποίηση μιας βάσης δεδομένων για τη διαχείριση νοσοκομειακού συστήματος.

## 🏗️ Σχεδιασμός & Μοντελοποίηση
Ο σχεδιασμός έγινε στο **Oracle Data Modeler** και περιλαμβάνει:

### Logical Model (ERD)
Απεικόνιση των οντοτήτων (Ασθενείς, Γιατροί, Πτέρυγες, Ραντεβού) και των μεταξύ τους συσχετίσεων.
![Logical Diagram](./Diagrams/Logical.png)

### Relational Model
Η μετατροπή του λογικού σχεδίου σε πίνακες με Primary και Foreign Keys.
![Relational Diagram](./Diagrams/Relational_1.png)

---

## 💾 Υλοποίηση SQL (Oracle APEX)
Οι εντολές DDL και DML εκτελέστηκαν στο περιβάλλον του **Oracle APEX**.

* **Φάκελος `/SQL`:** Περιέχει τα scripts για τη δημιουργία των πινάκων (Tables), των περιορισμών (Constraints) και την εισαγωγή δεδομένων (Inserts).
* **Φάκελος `/Diagrams`:** Περιέχει τα εξαχθέντα διαγράμματα σε μορφή εικόνας.

---

## 🛠️ Τεχνολογίες & Εργαλεία
* **Oracle SQL Developer Data Modeler:** Για τον οπτικό σχεδιασμό.
* **Oracle APEX (SQL Workshop):** Για την υλοποίηση και το testing των SQL queries.
* **Git:** Για τη διαχείριση εκδόσεων.