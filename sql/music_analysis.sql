/*
PROJECT: The Influence of Background Music on Students' Concentration and Academic Productivity

PURPOSE:
To analyse students' responses about their use of background music
while studying and how they perceive its relationship with
concentration, task completion, productivity, and information recall.

DATABASE: music_survey_db
TABLE: music_responses

DATA NOTE:
The dataset contains 56 rows, but only 52 have valid submission timestamps.
The 52 valid responses will be used for the main analysis.
*/

-- 1. DATASET OVERVIEW
SELECT
    COUNT(*) AS total_rows,
    COUNT(submission_time) AS valid_responses,
    COUNT(*) - COUNT(submission_time) AS excluded_rows
FROM music_responses;

-- 2. CHECK FOR DUPLICATE TIMESTAMPS

SELECT
    submission_time,
    COUNT(*) AS occurrences
FROM music_responses
WHERE submission_time IS NOT NULL
GROUP BY submission_time
HAVING COUNT(*) > 1;

-- 3. RESPONDENTS BY ACADEMIC LEVEL

SELECT
    academic_level,
    COUNT(*) AS total_respondents,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM music_responses
         WHERE submission_time IS NOT NULL), 2
    ) AS percentage
FROM music_responses
WHERE submission_time IS NOT NULL
GROUP BY academic_level
ORDER BY total_respondents DESC;

-- 4. MOST PREFERRED MUSIC GENRES

SELECT
    music_genre,
    COUNT(*) AS total_respondents
FROM music_responses
WHERE submission_time IS NOT NULL
GROUP BY music_genre
ORDER BY total_respondents DESC;

-- 5. EFFECT OF BACKGROUND MUSIC ON CONCENTRATION

SELECT
    concentration_effect,
    COUNT(*) AS total_respondents,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM music_responses
         WHERE submission_time IS NOT NULL), 2
    ) AS percentage
FROM music_responses
WHERE submission_time IS NOT NULL
GROUP BY concentration_effect
ORDER BY total_respondents DESC;

 -- 6. MUSIC AND TASK COMPLETION

SELECT
    easier_task_completion,
    COUNT(*) AS total_respondents,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM music_responses
         WHERE submission_time IS NOT NULL), 2
    ) AS percentage
FROM music_responses
WHERE submission_time IS NOT NULL
GROUP BY easier_task_completion
ORDER BY total_respondents DESC;

 -- 7. STUDENTS' PRODUCTIVITY WHEN STUDYING WITH MUSIC
SELECT
    productivity_description,
    COUNT(*) AS total_respondents,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM music_responses
         WHERE submission_time IS NOT NULL), 2
    ) AS percentage
FROM music_responses
WHERE submission_time IS NOT NULL
GROUP BY productivity_description
ORDER BY total_respondents DESC;

-- 8. MUSIC AND INFORMATION RECALL
SELECT
    better_information_recall,
    COUNT(*) AS total_respondents,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM music_responses
         WHERE submission_time IS NOT NULL), 2
    ) AS percentage
FROM music_responses
WHERE submission_time IS NOT NULL
GROUP BY better_information_recall
ORDER BY total_respondents DESC;

-- 9. LISTENING FREQUENCY VS CONCENTRATION
SELECT
    listening_frequency,
    concentration_effect,
    COUNT(*) AS total_respondents
FROM music_responses
WHERE submission_time IS NOT NULL
GROUP BY
    listening_frequency,
    concentration_effect
ORDER BY
    listening_frequency,
    total_respondents DESC;

 -- 10. MUSIC DISTRACTION BY ACADEMIC LEVEL
SELECT
    academic_level,
    music_distraction,
    COUNT(*) AS total_respondents
FROM music_responses
WHERE submission_time IS NOT NULL
GROUP BY
    academic_level,
    music_distraction
ORDER BY
    academic_level,
    total_respondents DESC;
 
-- 11. LISTENING VOLUME VS CONCENTRATION
SELECT
    listening_volume,
    concentration_effect,
    COUNT(*) AS total_respondents
FROM music_responses
WHERE submission_time IS NOT NULL
GROUP BY
    listening_volume,
    concentration_effect
ORDER BY
    listening_volume,
    total_respondents DESC;

-- 12. RECOMMENDATION OF MUSIC WHILE STUDYING
SELECT
    recommended_music_studying,
    COUNT(*) AS total_respondents,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM music_responses
         WHERE submission_time IS NOT NULL), 2
    ) AS percentage
FROM music_responses
WHERE submission_time IS NOT NULL
GROUP BY recommended_music_studying
ORDER BY total_respondents DESC;

-- 13. MUSIC GENRE VS PRODUCTIVITY
SELECT
    music_genre,
    productivity_description,
    COUNT(*) AS total_respondents
FROM music_responses
WHERE submission_time IS NOT NULL
GROUP BY
    music_genre,
    productivity_description
ORDER BY
    music_genre,
    total_respondents DESC;

-- 14. CREATE A SUMMARY VIEW
CREATE OR REPLACE VIEW music_study_summary AS
SELECT
    academic_level,
    listening_frequency,
    concentration_effect,
    productivity_description,
    COUNT(*) AS total_respondents
FROM music_responses
WHERE submission_time IS NOT NULL
GROUP BY
    academic_level,
    listening_frequency,
    concentration_effect,
    productivity_description;

-- 15. VIEW THE SUMMARY
SELECT *
FROM music_study_summary
ORDER BY total_respondents DESC;

 -- 16. EXPORT CLEAN DATASET
SELECT *
FROM music_responses
WHERE submission_time IS NOT NULL
ORDER BY submission_time;