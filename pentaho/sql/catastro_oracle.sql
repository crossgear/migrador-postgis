----------------------------------------------------------------
-- LY_REFE
----------------------------------------------------------------
SELECT COUNT(*) FROM SDE_USER.LY_REFE
WHERE REFE_FCHING IS NOT null; --- 1.196.039	

SELECT * FROM SDE_USER.LY_REFE
WHERE OBJECTID IN (1048811 , 1048812 , 1048813 ,1048814); -- fecha actualizacion
--WHERE OBJECTID IN (1048817,1048818);-- fecha ingreso
--WHERE REFE_FCHACT > (SYSDATE - 1 );

SELECT * FROM SDE_USER.LY_REFE
WHERE REFE_FCHING IS NOT NULL;
AND REFE_FCHING BETWEEN to_date('2017-11-01 17:22:41' , 'YYYY-MM-DD HH24:MI:SS') AND SYSTIMESTAMP;--, 'yyyy-mm-dd hh:mm:ss');

----------------------------------------------------------------
-- LY_PARC
----------------------------------------------------------------
SELECT COUNT(*) FROM SDE_USER.LY_PARC; --- 279.602
SELECT * FROM SDE_USER.LY_PARC
WHERE OBJECTID IN (260769,261323,262491);

----------------------------------------------------------------
-- LY_TEMP
----------------------------------------------------------------
SELECT COUNT(*) FROM SDE_USER.LY_TEMP; --- 340.269 

----------------------------------------------------------------
-- LY_DELETE
----------------------------------------------------------------
SELECT OBJECTID FROM SDE_USER.LY_DELETE
where table_name = 'LY_REFE'
and ESTADO = 'T'
and FECHA BETWEEN (SELECT TO_DATE(to_char(MAX(FECHA),'yyyy-mm-dd'),'yyyy-mm-dd') FROM SDE_USER.LY_DELETE
					where table_name = 'LY_REFE' and ESTADO = 'T') 
				AND TO_DATE(to_char(sysdate,'yyyy-mm-dd'),'yyyy-mm-dd');


SELECT SYSDATE  FROM dual;
SELECT to_char(sysdate,'yyyy-mm-dd')
FROM dual;

SELECT SYSTIMESTAMP FROM dual; --2017-10-31 15:00:20