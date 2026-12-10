# FD-12 — Front Desk Active Queue Overview

## Metadata
Module: Front Desk. Status: READY_FOR_STITCH. Roles: Front Desk and supervisors with branch queue access. Entities: Appointment, QueueEntry, Doctor, Branch.

## Purpose
Give reception a cross-doctor view of active patient waiting status without allowing manual rank manipulation.

## Layout
Branch/date filters; doctor columns or filterable table; Emergency section visually separated; Routine section; statuses; waiting time; quick actions according to permission.

## Columns
Queue position per doctor, Emergency/Routine, patient display name and patient ID, appointment time, check-in time, doctor, branch, status, waiting duration. Avoid displaying diagnosis or sensitive clinical content.

## Actions
Open appointment; open patient profile (permission checked); check in; reassign doctor (permission, reason and audit); cancel/remove with reason (permission); refresh/reconnect.

## Ordering
Server supplies authoritative queue order. Emergency waiting entries first, FIFO by emergency queue-entry time; Routine entries below. This page may display multiple doctors but does not combine their queue rankings.

## States
No waiting patients; one or more doctor queues; stale connection; loading; branch not authorized; queue service unavailable; Emergency inserted; patient in consultation; no-show/cancelled.

## Acceptance
No cross-branch visibility without permission; no manual arbitrary sorting persisted; each doctor has independent rank; Emergency group FIFO; realtime reconnect loads fresh snapshot.
