# Week 1 Assignment: Maplewood Tool Library

## What this reinforces

This assignment practices every Week 1 topic:

- custom objects and Schema Builder;
- field types, picklists, formulas, relationships, and roll-up summaries;
- profiles, permission sets, OWDs, roles, and sharing rules;
- record types, Lightning record pages, Dynamic Forms, actions, list views, and Lightning apps.

## Scenario

The Maplewood Tool Library is a nonprofit that lends tools to neighborhood members, much like a book library. Volunteers staff the front desk and use Salesforce to:

- check tools out to members;
- track when tools are due back;
- see which tools are available.

Members' personal information should be visible only to people who need it.

## Objective

When you're done, your Developer Edition org has:

- a small, working tool-lending data model, with sample data;
- a volunteer user who can do front-desk work but can't see more than they should;
- a Lightning app that makes checking out a tool quick.

## Requirements

### Data model

Build three custom objects:

- **Member:** first name, last name, email, and a membership status picklist with the values Active and Inactive.
- **Tool:**
  - Tool name.
  - Barcode: unique, and marked as an external ID.
  - Category picklist with the values Woodworking, Gardening, and Automotive.
  - Tool Type picklist that depends on Category. Give each category at least two tool types.
  - Replacement Value (currency).
  - Condition picklist with the values Good, Fair, and Needs Repair.
- **Loan:**
  - An auto-number name.
  - Checkout Date, Due Date, and Returned Date.
  - Status picklist with the values Checked Out and Returned.
  - A relationship to a Tool and a relationship to a Member.

Add these calculated fields:

- **On Tool:**
  - **Total Loans:** how many times the tool has ever been borrowed.
  - **Active Loans:** how many of the tool's loans have the status Checked Out.
  - **Available:** a checkbox that's checked only when the tool has no active loans.
- **On Loan:** **Days Overdue**, a number calculated as follows.
  - If the loan hasn't been returned and today is past the due date, it's the number of days since the due date.
  - If the loan was returned late, it's the number of days between the due date and the returned date.
  - Otherwise, it's 0.

**Design decision.** The library director has asked for two things that conflict:

1. An **Active Loans** count on each **Member** record, like the one on Tool.
2. **Loan history must be kept even if a member's record is deleted.**

You can't fully meet both with Week 1 tools. Choose your relationship types, build them, and write **3–5 sentences** in your submission that cover three things:

- which request you prioritized;
- why the other request can't also be met with the relationship you chose;
- what you would tell the director.

### Record types and page

- Tool has two record types: **Power Tool** and **Hand Tool**.
- Power Tools have two extra fields: **Power Source** (a picklist with the values Corded and Battery) and **Requires Safety Briefing** (a checkbox).
- Build a Lightning record page for Tool that uses **Dynamic Forms**. The two Power Tool fields appear only on Power Tool records, never on Hand Tool records.

### Security

- Create one user, **Library Volunteer**. Give it a **minimum-access profile** and assign all object access through a **permission set**.
  - The volunteer can **create, read, and edit** Members, Tools, and Loans, but can't **delete** any of them.
  - The volunteer can see **Replacement Value** but can't edit it.
- Create a role hierarchy with **Library Director** at the top and **Volunteer** below it. Assign the volunteer user to the Volunteer role.
- Set the organization-wide defaults:
  - **Member:** Private.
  - **Tool:** Public Read Only.
  - **Loan:** whatever your relationship choice requires or allows. Be ready to explain it.
- Add a sharing rule that lets volunteers **read and edit Active members only**. Inactive members owned by someone else stay hidden from the volunteer.

### User interface

- Add an **object-specific action** on Tool named **Check Out**. It creates a Loan for that tool, with these values filled in automatically:
  - Checkout Date set to today;
  - Status set to Checked Out;
  - Due Date set to 7 days from today.

  The volunteer must be able to **save** a loan from this action on a tool they don't own.
- Create two list views:
  - **Available Tools:** tools that have no active loans.
  - **Overdue Loans:** loans with more than 0 days overdue.
- Create a Lightning app, **Tool Library**, with tabs for Members, Tools, and Loans. Make it available to the volunteer.

### Sample data

Create at least:

- **3 Members:** at least one Inactive, and **owned by your admin user, not the volunteer**;
- **4 Tools:** 2 Power Tools and 2 Hand Tools;
- **5 Loans:** at least one returned on time, one returned late, one checked out and overdue, and one checked out and not yet due.

Back-date Checkout Dates and Due Dates as needed to create these situations.

## Deliverable

Submit **one PDF or DOCX file** on Canvas. Each screenshot is labeled with the number and title below, in this order:

1. **Schema Builder:** all three objects and their relationships.
2. **Tool fields:** the Fields & Relationships list for Tool, showing field types.
3. **Loan fields:** the Fields & Relationships list for Loan, showing field types.
4. **Dependent picklist:** the field dependency matrix for Category → Tool Type.
5. **Design decision:** your 3–5 sentence write-up (text, not a screenshot).
6. **Power Tool record:** a Power Tool record page showing Power Source, Requires Safety Briefing, Total Loans, Active Loans, and Available.
7. **Hand Tool record:** a Hand Tool record page, with the Power Tool fields absent.
8. **Permission set:** the volunteer permission set's object settings for Member, Tool, and Loan, plus Replacement Value field access.
9. **Volunteer user:** the user detail page, showing the profile, role, and permission set assignment.
10. **Sharing settings:** the organization-wide defaults for all three objects and your sharing rule.
11. **Logged in as the volunteer:** the Members tab "All" list view, showing Active members only.
12. **Logged in as the volunteer:** the Check Out action open on a Tool, with the default values filled in, and then the saved Loan record.
13. **Available Tools list view.**
14. **Overdue Loans list view**, showing Days Overdue for each loan.
15. **Tool Library app:** the app open in the app launcher view or navigation bar, showing its tabs.

## Time expectation

About **2–3 hours**.
