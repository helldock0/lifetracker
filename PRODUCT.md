# Product

<!-- impeccable:product-schema 1 -->

## Platform

web

## Stack

delegated: plain HTML/CSS/JS in one static `index.html` plus a web manifest, no build step, so it loads instantly on phones and hosts free as static files. Data lives in Supabase Postgres, reached only through code-checked RPC functions (`supabase/schema.sql`). The user's stated priority for the stack question was "visually appealing", not a technology.

## Users

A group of 4–6 friends, each on their own iPhone or Android phone with the app added to the home screen. During the day they log what they are doing as they switch: walking out of the gym, starting to cook, sitting down to study, going out for fun. One of them is the admin: they manage the activity list and the list of people.

## Product Purpose

Show the group how much time each person puts into studies versus gym, cooking, fun and the rest. Success: switching activity takes one tap, and anyone can see at a glance who is doing what right now and how today's and this week's totals compare.

## Positioning

A shared, live group board, not a personal productivity timer. One tap switches your activity (the old one stops by itself) and the whole group sees it. It exists for two things at once: keeping each other accountable and friendly competition.

## Operating Context

- Phones only, many short visits a day: quick one-handed taps on the move (leaving the gym, in the kitchen), plus longer look-ins in the evening or at the end of the week to compare totals.
- Joining: enter a shared group code once, then pick your name. No passwords.
- Admin page behind a separate admin code.

## Capabilities and Constraints

- One running activity per person (enforced in the database). Tapping the running activity again stops it.
- Activities are admin-editable: name, emoji, hide. Starter list: Study, Gym, Cooking, Fun, Sleep, Other.
- People are admin-managed: add, rename, hide.
- Nothing is deleted, only hidden, so past totals never change.
- Totals for Today and This week (week starts Monday, phone's local time).
- Rankings are wanted (competition), alongside accountability.
- Open decisions: fixing a forgotten running timer, reminders/notifications, live push updates (currently refreshes by polling).

## Brand Commitments

- Working name "Lifetracker" (the project folder's name; not confirmed as final).
- Must feel visually appealing. Must not look like a spreadsheet of numbers.
- Game-like touches are allowed (the user did not rule them out), but switching speed and glanceability come first.

## Evidence on Hand

No real data yet. The friends' names are unknown until the admin adds them; never fabricate real names, totals or claims. Demonstration data in previews must be labeled as sample data.

## Product Principles

1. One tap to switch, readable in two seconds while walking.
2. "Who's doing what right now" is visible at a glance, before anything else.
3. Time becomes something you can see and compare, never a grid of numbers.
4. Competition that motivates: rankings are visible and fun, accountability is gentle.
