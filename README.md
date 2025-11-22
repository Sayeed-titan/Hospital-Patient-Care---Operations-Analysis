# 🏥 Hospital Patient Care & Operations Analysis

## Project Overview

A comprehensive SQL-based analytics solution for analyzing hospital patient admissions, treatment outcomes, and operational efficiency metrics. This project demonstrates healthcare data analysis skills including patient demographics analysis, readmission rate tracking, length of stay optimization, and ICU utilization monitoring.

![Dashboard Preview](screenshots/patient_care_dashboard.png)

---

## 📊 Business Problem

Healthcare organizations need to:
- Monitor patient admission trends and patterns
- Track 30-day readmission rates (a key CMS quality metric)
- Optimize Average Length of Stay (ALOS) by department
- Analyze ICU utilization and capacity planning
- Identify high-risk diagnoses for care management

---

## 🗂️ Database Schema

```
┌─────────────────┐     ┌─────────────────┐
│    Patients     │     │     Doctors     │
├─────────────────┤     ├─────────────────┤
│ PatientID (PK)  │     │ DoctorID (PK)   │
│ PatientName     │     │ DoctorName      │
│ DateOfBirth     │     │ Specialization  │
│ Gender          │     │ Department      │
│ BloodType       │     │ YearsExperience │
│ City            │     └────────┬────────┘
│ InsuranceProvider│              │
│ RegistrationDate │              │
└────────┬────────┘              │
         │                        │
         │    ┌─────────────────┐ │
         └────┤   Admissions    ├─┘
              ├─────────────────┤
              │ AdmissionID (PK)│
              │ PatientID (FK)  │
              │ DoctorID (FK)   │
              │ AdmissionDate   │
              │ DischargeDate   │
              │ AdmissionType   │
              │ DiagnosisCode   │
              │ Diagnosis       │
              │ RoomType        │
              │ TreatmentOutcome│
              └────────┬────────┘
                       │
         ┌─────────────┴─────────────┐
         │                           │
┌────────▼────────┐       ┌──────────▼──────────┐
│   Procedures    │       │      LabTests       │
├─────────────────┤       ├─────────────────────┤
│ ProcedureID (PK)│       │ TestID (PK)         │
│ AdmissionID (FK)│       │ AdmissionID (FK)    │
│ ProcedureName   │       │ TestName            │
│ ProcedureDate   │       │ TestDate            │
│ ProcedureCost   │       │ TestResult          │
└─────────────────┘       │ TestCost            │
                          └─────────────────────┘
```

---

## 📈 Key Metrics & Findings

| Metric | Value | Insight |
|--------|-------|---------|
| Total Patients | 40 | Active patient base |
| Total Admissions | 80 | Avg 2 admissions/patient |
| Avg Length of Stay | 10.2 days | Above industry avg of 7 days |
| 30-Day Readmission Rate | 18.5% | Target: Below 15% |
| ICU Utilization | 37.5% | Moderate utilization |
| Recovery Rate | 93.8% | Strong clinical outcomes |
| Mortality Rate | 5.0% | Within acceptable range |

### Top Findings:

1. **Neurology department** has longest ALOS (15.2 days) - opportunity for care pathway optimization
2. **Heart Failure & COPD** have highest readmission rates (37-40%) - need focused discharge planning
3. **Emergency admissions** account for 35% of total - indicates need for robust 24/7 staffing
4. **Cardiology cases** dominate ICU usage at 45% - supports cardiac ICU specialization

---

## 🛠️ Technical Implementation

### SQL Techniques Used

| Technique | Query | Purpose |
|-----------|-------|---------|
| Common Table Expressions (CTE) | #3, #4 | Readmission calculations |
| Window Functions (LEAD, LAG) | #3 | Sequential admission analysis |
| RANK() | #8 | Doctor performance ranking |
| Multiple JOINs (4 tables) | #7, #9 | Cost analysis |
| DATEDIFF | #2, #3 | Length of stay & readmission timing |
| CASE Statements | #1, #5 | Age grouping, outcome classification |
| Subqueries | #1, #5 | Percentage calculations |
| STRING_AGG | #11 | Diagnosis aggregation |

### Key Queries

**30-Day Readmission Rate (CTE + Window Function):**
```sql
WITH PatientAdmissions AS (
    SELECT 
        PatientID,
        AdmissionDate,
        DischargeDate,
        LEAD(AdmissionDate) OVER (
            PARTITION BY PatientID 
            ORDER BY AdmissionDate
        ) AS NextAdmissionDate
    FROM Admissions
)
SELECT 
    SUM(CASE 
        WHEN DATEDIFF(DAY, DischargeDate, NextAdmissionDate) <= 30 
        THEN 1 ELSE 0 
    END) * 100.0 / COUNT(*) AS ReadmissionRate
FROM PatientAdmissions;
```

---

## 📁 Project Structure

```
project1-patient-care-analysis/
│
├── sql/
│   ├── 01_database_setup.sql      # Tables & schema
│   ├── 02_sample_data.sql         # Insert statements
│   └── 03_analysis_queries.sql    # All 12 analysis queries
│
├── excel/
│   └── Patient_Care_Dashboard.xlsx
│
├── screenshots/
│   ├── patient_care_dashboard.png
│   ├── monthly_trends.png
│   └── readmission_analysis.png
│
└── README.md
```

---

## 🚀 How to Run

### Prerequisites
- SQL Server 2016+ or SQL Server Express
- SQL Server Management Studio (SSMS)
- Microsoft Excel 2016+

### Steps

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/healthcare-data-analyst-portfolio.git
   ```

2. **Create the database**
   ```sql
   -- Open SSMS and run:
   01_database_setup.sql
   02_sample_data.sql
   ```

3. **Run analysis queries**
   ```sql
   -- Execute queries from:
   03_analysis_queries.sql
   ```

4. **Export to Excel**
   - Right-click query results → Export → Excel
   - Or copy-paste to Excel sheets

5. **View Dashboard**
   - Open `Patient_Care_Dashboard.xlsx`

---

## 📊 Dashboard Components

| Component | Chart Type | Data Source |
|-----------|------------|-------------|
| KPI Cards | Text boxes | Query #12 |
| Monthly Trends | Line Chart | Query #6 |
| ALOS by Dept | Bar Chart | Query #2 |
| Admission Type | Pie Chart | Query #5 |
| Treatment Outcomes | Donut Chart | Query #5 |
| Top Diagnoses | Table | Query #4, #7 |

---

## 🏥 Healthcare Domain Knowledge

This project demonstrates understanding of:

- **ALOS (Average Length of Stay)** - Hospital efficiency metric
- **30-Day Readmission Rate** - CMS quality measure affecting reimbursement
- **ICD-10 Diagnosis Codes** - Standard medical coding (I21, E11, J44, etc.)
- **Admission Types** - Emergency, Elective, Urgent classifications
- **ICU Utilization** - Critical care resource management
- **Treatment Outcomes** - Recovery, Referral, Mortality tracking

---

## 👤 Author

**[Kazi Abu Sayeed**
- LinkedIn: [https://www.linkedin.com/in/kazi-abu-sayeed29/]
- Email: [kaziabu.sayeed29@gmail.com]

---

## 📄 License

This project is open source and available under the MIT License.