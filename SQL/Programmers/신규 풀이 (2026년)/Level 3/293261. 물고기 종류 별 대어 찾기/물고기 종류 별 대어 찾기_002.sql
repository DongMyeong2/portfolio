WITH CTE AS (
    SELECT
        ID,
        FISH_TYPE,
        LENGTH,
        ROW_NUMBER() OVER (PARTITION BY FISH_TYPE ORDER BY LENGTH DESC) AS RANK_NUMBER
    FROM FISH_INFO
)

SELECT
    C.ID,
    N.FISH_NAME,
    C.LENGTH
FROM CTE AS C LEFT JOIN FISH_NAME_INFO AS N ON C.FISH_TYPE = N.FISH_TYPE
WHERE RANK_NUMBER = 1
ORDER BY C.ID

# RANK -> 순위 매기는데 동점자 있으면 다음 순위 건너뜀 ex) 1등, 2등, 2등, 4등
# DENSE_RANK -> 순위 매기는데 동점자 있어도 다음 순위 건너뛰지 않음 ex) 1등, 2등, 2등, 3등
# ROW_NUMBER -> 순서대로 순위 임의 배정 ex) 1등, 2등, 3등, 4등
# NTILE(n) -> 숫자 n에 따라 백분위로 자르기