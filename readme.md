Hospital Patient Registration Simulation Using PL/SQL Collections, Records & GOTO
Objective

Build a PL/SQL program that simulates how a hospital registers patients arriving during a single day.

Requirements

Use a RECORD to define a patient structure

Use a collection to store a list of patients

Use GOTO to bypass invalid entries

Insert valid patients into a permanent table

Generate output logs indicating which patients were processed

Business Rules

Patient age must be greater than 0

Patient name cannot be NULL

Condition can only be:

NORMAL

EMERGENCY

Invalid entries must be skipped (using GOTO)

Emergency patients must be counted

Expected Output

A report of all successfully inserted patients

A message showing how many emergency cases arrived

A log showing which patients were skipped

docs/concepts_explained.md (Full Content)

This document explains:

 RECORDS

A PL/SQL RECORD groups different data types into a single logical unit.

 COLLECTIONS

Used to store multiple RECORDs. In this project, an associative array holds the daily patient list.

 GOTO STATEMENT

Allows control to jump to a specific label.
Used sparingly, only for skipping invalid patients.
