SELECT COUNT(*) FROM ly_refe; --- 276.090
--SELECT COUNT(*) FROM ly_refe_temp; --- 276.090

--create table ly_refe_temp as select distinct objectid from ly_refe;
--where objectid = 1048813;
--	
select * from ly_refe
where objectid  IN (1048811 , 1048812 , 1048813 ,1048814);

-- update
SELECT * FROM LY_REFE
--where refe_fchact > (current_date - 1);
WHERE OBJECTID IN (1048811);

--delete from ly_refe;

----------------------------------------------------------------------------------------------------------
-- LY_PARC
----------------------------------------------------------------------------------------------------------
SELECT COUNT(*) FROM ly_parc; --- 262.099

select * from ly_parc
where objectid IN (260769,261323,262491);
--delete from ly_parc;

----------------------------------------------------------------------------------------------------------
-- LY_TEMP
----------------------------------------------------------------------------------------------------------
SELECT COUNT(*) FROM LY_TEMP; --- 276.545 

select * from ly_temp
where objectid = 61082;
--delete from LY_TEMP;

----------------------------------------------------------------------------------------------------------
-- LY_DELETE
----------------------------------------------------------------------------------------------------------

select * from ly_detele;
----------------------------------------------------------------------------------------------------------
-- ETL_EJECUCION
----------------------------------------------------------------------------------------------------------
select MAX(fecha) from etl_ejecucion
where tabla = 'ly_refe'
and estado = true;

select now();

INSERT INTO public.etl_ejecucion
(id, fecha, tabla, estado)
VALUES(nextval('etl_ejecucion_id_seq'::regclass), now(), 'ly_refe', true);

delete from etl_ejecucion;





SELECT 
	'{ attr: "' 
	|| LOWER(SUBSTR(REPLACE(INITCAP(co.column_name), '_',''),1,1))
	|| SUBSTR(REPLACE(INITCAP(co.column_name), '_',''),2) ||'",'
	||' title: "',
	CASE
     	WHEN (select pg_catalog.col_description(oid,co.ordinal_position::int) from pg_catalog.pg_class c where c.relname=co.table_name limit 1) isnull THEN replace(initcap(co.column_name),'_', '')     	
     	ELSE (select pg_catalog.col_description(oid,co.ordinal_position::int) from pg_catalog.pg_class c where c.relname=co.table_name limit 1)
    end, 	
	'",',
	CASE DATA_TYPE
	    WHEN 'boolean' then
	       'type: boolean}'              
	    WHEN 'integer' then
	      'type: number }'              
	    WHEN 'timestamp without time zone' then
	      'type: date }'	    	      	    
	end
FROM information_schema.columns as co 
WHERE (lower (co.TABLE_NAME) = 'etl_ejecucion');
