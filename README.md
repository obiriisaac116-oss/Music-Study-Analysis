**The Influence of Background Music on Students' Concentration and Academic Productivity**  
  
**1. Project Overview**  
  
This project explores how students use background music while studying and how they perceive its relationship with concentration, academic task completion, productivity, and information recall.  
  
The analysis is based on responses collected through a student questionnaire. PostgreSQL and SQL were used to organise, clean, and analyse the survey data.  
  
**2. Project Objectives**  
  
- Identify how frequently students listen to music while studying.  
- Determine the most preferred music genres for studying.  
- Examine students' reported concentration when listening to background music.  
- Investigate the relationship between music listening habits and academic task completion.  
- Explore students' perceptions of productivity and information recall.  
- Identify whether students recommend listening to music while studying.  
  
**3. Dataset Description**  
  
The dataset was collected through a questionnaire about students' background music habits.  
  
- Original records: 56  
- Valid responses: 52  
- Records excluded from the main analysis: 4 (missing submission timestamps)  
- Data format: CSV  
  
The dataset contains information about:  
  
- Age range  
- Academic level  
- Music listening habits  
- Listening frequency  
- Preferred music genre  
- Listening volume  
- Concentration effects  
- Academic task completion  
- Music distraction  
- Productivity  
- Information recall  
- Recommendations  
  
**4. Tools and Technologies**  
  
- PostgreSQL – Database management and SQL analysis  
- DBeaver – Database interface and query execution  
- SQL – Data exploration, cleaning, aggregation, and analysis  
- CSV – Data storage and export  
  
**5. Data Cleaning**  
  
The following checks and actions were performed:  
  
- Checked the total number of records.  
- Identified records with missing submission timestamps.  
- Counted valid responses.  
- Checked for duplicate timestamps.  
- Excluded the four records without valid timestamps from the main analysis.  
- Exported the 52 valid responses into a separate clean CSV file.  
  
The original dataset was preserved.  
  
**6. SQL Analysis**  
  
The analysis included:  
  
1. Dataset overview.  
2. Duplicate timestamp checks.  
3. Respondents by academic level.  
4. Most preferred music genres.  
5. Music and concentration.  
6. Music and task completion.  
7. Music and productivity.  
8. Music and information recall.  
9. Listening frequency versus concentration.  
10. Music distraction by academic level.  
11. Listening volume versus concentration.  
12. Students' recommendations.  
13. Music genre versus productivity.  
14. Creation and testing of a summary view.  
  
**7. Project Files**  
  
Music-Study-Analysis/  
│  
├── README.md  
│  
├── sql/  
│ └── music\_analysis.sql  
│  
├── data/  
│ ├── music\_survey\_responses.csv  
│ └── clean\_music\_responses.csv  
│  
└── documentation/  
  
**8. Research Limitation**  
  
The results represent students' self-reported experiences and perceptions. They do not establish that background music directly causes improvements or reductions in academic performance.  
  
The analysis is based on 52 valid responses and may not represent all students.  
  
**9. Conclusion**  
  
This project demonstrates the use of PostgreSQL and SQL to organise, clean, and analyse survey data. It provides an opportunity to explore students' reported experiences with background music and academic activities.  
  
**10. Author**  
  
Data Analytics Portfolio Project
