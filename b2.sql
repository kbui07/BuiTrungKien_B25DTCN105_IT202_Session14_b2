-- Việc để một bệnh nhân lơ lửng không có giường như trên đang vi phạm tính chất Atomicity

drop procedure if exists transferbed;

delimiter //

create procedure transferbed(
    in p_patient_id int,
    in p_new_bed_id int
)
begin
    declare exit handler for sqlexception
    begin
        rollback;
    end;

    start transaction;
    update beds
    set patient_id = null
    where patient_id = p_patient_id;
    update beds
    set patient_id = p_patient_id
    where bed_id = p_new_bed_id;
    commit;
end //
delimiter ;