Select 
    job_location AS location,
    COUNT(*) AS job_postings
    FROM {{ ref('job_postings') }}
    group by  job_location
    order by job_postings desc
    LIMIT 10